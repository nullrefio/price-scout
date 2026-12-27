import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nullref_inflation/models/product.dart';
import 'package:nullref_inflation/services/api_client.dart';
import 'package:nullref_inflation/services/identity_store.dart';
import 'package:nullref_inflation/services/inflation_api.dart';
import 'package:nullref_inflation/features/code_lookup/cache/code_bridge.dart';
import 'package:nullref_inflation/services/product_catalog.dart';
import 'package:nullref_inflation/utils/gtin.dart';

class MemorySecureStore implements SecureStore {
  final Map<String, String> values = {};
  int writes = 0;

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    writes++;
    values[key] = value;
  }
}

http.Response jsonResponse(Object body, [int status = 200]) => http.Response(
  jsonEncode(body),
  status,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

/// The `GET product/lookup` reply: [product], or nothing found when null.
http.Response lookupResponse([Map<String, dynamic>? product]) => jsonResponse(
  product == null
      ? {
          'inError': true,
          'errorMessage': 'No product has this barcode or shelf code.',
          'item': null,
        }
      : {'inError': false, 'errorMessage': null, 'item': product},
);

/// A server that signs any device in and hands every other request to
/// [handler]. Tokens are `token1`, `token2` and so on.
class FakeServer {
  FakeServer(this.handler);

  Future<http.Response> Function(http.Request request) handler;
  final List<http.Request> requests = [];

  /// Every request tried, including those that failed for want of a network.
  final List<Uri> attempted = [];
  final MemorySecureStore secureStore = MemorySecureStore();
  int signIns = 0;
  bool offline = false;

  /// What `app/compatibility` answers; kept out of [requests].
  Map<String, dynamic> compatibility = {'minLevel': 1, 'serverLevel': 1};
  int checks = 0;

  late final ApiClient client = ApiClient(
    apiRoot: 'http://fake.test/api/v1',
    identities: IdentityStore(secureStore),
    httpClient: MockClient((request) async {
      attempted.add(request.url);
      if (offline) throw http.ClientException('offline');
      if (request.url.path.endsWith('/auth/device')) {
        signIns++;
        return jsonResponse({
          'token': 'token$signIns',
          'contributorId': 'c1',
          'expiresAt': '2027-01-01T00:00:00',
        }, 201);
      }
      if (request.url.path.endsWith('/app/compatibility')) {
        checks++;
        return jsonResponse(compatibility);
      }
      requests.add(request);
      return handler(request);
    }),
  );

  late final InflationApi api = InflationApi(client);
}

/// The value of a text field in a multipart body.
String? formField(http.Request request, String name) => RegExp(
  'name="$name"\r\n(?:[^\r\n]+\r\n)*\r\n([^\r\n]*)\r\n',
).firstMatch(latin1.decode(request.bodyBytes))?.group(1);

Map<String, dynamic> captureJson({
  String captureId = 'cap-1',
  String status = 'NeedsReview',
}) => {
  'captureId': captureId,
  'clientCaptureId': 'client-1',
  'status': status,
  'storeId': 'store-1',
  'storeName': 'Selver',
  'observedAt': '2026-12-14T11:05:00',
  'scannedBarcode': '4740489001544',
  'price': 2.6,
  'currencyCode': 'EUR',
  'priceType': 'Regular',
  'name': null,
  'brand': null,
  'quantity': 6,
  'unit': 'Piece',
  'unitPriceLabel': 0.43,
  'reviewReasons': ['A new product needs a name.'],
  'productId': null,
};

const Map<String, dynamic> storeJson = {
  'storeId': 'store-1',
  'name': 'Selver',
  'chain': 'Selver',
  'city': 'Tallinn',
  'state': 'Harju',
  'region': null,
  'countryCode': 'EE',
  'distanceMetres': 12.4,
  'shelfCodeScope': 'chain:EE:SELVER',
};

/// The catalog in memory, for tests that do not exercise SQLite.
class MemoryCatalog implements ProductCatalog {
  final Map<String, Product> products = {};
  final Map<(String, String), ShelfCode> shelfCodes = {};
  String? productCursorValue;
  String? shelfCodeCursorValue;
  DateTime? lastSync;
  final Map<(String, String), CodeBridge> codeBridges = {};
  String? codeBridgeCursorValue;

  @override
  Future<CodeBridge?> codeBridge(String scopeKey, String code) async =>
      codeBridges[(scopeKey, code)];

  @override
  Future<void> saveCodeBridge(CodeBridge bridge) async =>
      codeBridges[(bridge.scopeKey, bridge.code)] = bridge;

  @override
  Future<List<CodeBridge>> pendingCodeBridges() async => [
    for (final bridge in codeBridges.values)
      if (bridge.pending != null) bridge,
  ];

  @override
  Future<void> saveCodeBridgePage(
    List<CodeBridge> bridges,
    String? cursor,
  ) async {
    bridges.forEach(saveCodeBridge);
    codeBridgeCursorValue = cursor;
  }

  @override
  Future<String?> codeBridgeCursor() async => codeBridgeCursorValue;
  final List<String?> savedProductCursors = [];

  void add(Product product) =>
      products[normalizeGtin(product.gtin) ?? product.gtin] = product;

  @override
  Future<Product?> productByGtin(String gtin) async =>
      products[normalizeGtin(gtin)];

  @override
  Future<Product?> productById(String productId) async =>
      products.values.where((p) => p.productId == productId).firstOrNull;

  @override
  Future<List<ShelfCode>> shelfCodesOf(String productId) async => [
    for (final code in shelfCodes.values)
      if (code.productId == productId) code,
  ];

  @override
  Future<Product?> productByShelfCode(String scopeKey, String code) async {
    final link = shelfCodes[(scopeKey, shelfCodeKey(code))];
    return link == null ? null : products[normalizeGtin(link.gtin)];
  }

  @override
  Future<void> saveProductPage(List<Product> page, String? cursor) async {
    page.forEach(add);
    productCursorValue = cursor;
    savedProductCursors.add(cursor);
  }

  @override
  Future<void> saveShelfCodePage(List<ShelfCode> codes, String? cursor) async {
    for (final c in codes) {
      shelfCodes[(c.scopeKey, shelfCodeKey(c.code))] = c;
    }
    shelfCodeCursorValue = cursor;
  }

  @override
  Future<void> remember(Product product, {ShelfCode? shelfCode}) async {
    add(product);
    if (shelfCode != null) {
      shelfCodes[(shelfCode.scopeKey, shelfCodeKey(shelfCode.code))] =
          shelfCode;
    }
  }

  @override
  Future<String?> productCursor() async => productCursorValue;

  @override
  Future<String?> shelfCodeCursor() async => shelfCodeCursorValue;

  @override
  Future<DateTime?> lastSyncedAt() async => lastSync;

  @override
  Future<void> setLastSyncedAt(DateTime utc) async => lastSync = utc;

  @override
  Future<int> productCount() async => products.length;
}

/// The three sample products, as the catalog routes send them.
const Map<String, dynamic> margarineJson = {
  'productId': 'p-margarine',
  'gtin': '06438207011873',
  'name': 'VÄHEND.RASVASISALD. MARGARIIN',
  'nameEn': 'Reduced-fat margarine',
  'brand': 'Voimix',
  'quantity': 400,
  'unit': 'Gram',
  'grade': null,
};

const Map<String, dynamic> eggsJson = {
  'productId': 'p-eggs',
  'gtin': '04740489001544',
  'name': 'VABAPIDAMISE KANAMUNAD',
  'nameEn': 'Free-range chicken eggs',
  'brand': 'Linnu Talu',
  'quantity': 6,
  'unit': 'Piece',
  'grade': 'M',
};

/// The mustard's package GTIN is made up: the samples only show its shelf tag,
/// whose code `0000050457403` is the chain's own.
const Map<String, dynamic> mustardJson = {
  'productId': 'p-mustard',
  'gtin': '08715700017006',
  'name': 'SINEP MAHEDAMIATSELINE',
  'nameEn': 'Mild mustard',
  'brand': 'Heinz',
  'quantity': 240,
  'unit': 'Gram',
  'grade': null,
};

/// A `trends/overview` answer with round figures.
Map<String, Object?> trendsJson() {
  Map<String, Object?> product(
    String id,
    String name, [
    String unit = 'Kilogram',
  ]) => {'productId': id, 'name': name, 'brand': 'Meadow Lane', 'unit': unit};
  List<Map<String, Object?>> points(double step) => [
    for (var i = 0; i < 24; i++)
      {
        'month':
            '${2025 + i ~/ 12}-${(i % 12 + 1).toString().padLeft(2, '0')}-01',
        'value': 100 + i * step,
      },
  ];
  return {
    'inError': false,
    'item': {
      'countryCode': 'US',
      'currencyCode': 'USD',
      'countries': ['US', 'EE'],
      'priceCount': 204041,
      'productCount': 400,
      'storeCount': 300,
      'index': [
        {
          'category': 'all',
          'changePercent': 3.7,
          'monthsCompared': 12,
          'points': points(0.3),
        },
        {
          'category': 'bakery',
          'changePercent': 5.6,
          'monthsCompared': 12,
          'points': points(0.5),
        },
        {
          'category': 'household',
          'changePercent': 2.6,
          'monthsCompared': 12,
          'points': points(0.2),
        },
      ],
      'risers': [
        {...product('p1', 'Grape Jelly'), 'changePercent': 34.5},
      ],
      'fallers': [
        {...product('p2', 'Tuna in Water'), 'changePercent': -15.2},
      ],
      'shrunkCount': 6,
      'shrunk': [
        for (var i = 0; i < 6; i++)
          {
            ...product('s$i', 'Crackers $i'),
            'oldSize': 0.5,
            'newSize': 0.45,
            'oldPrice': 3.0,
            'newPrice': 3.0,
            'unitPriceChangePercent': 11.1,
            'storeCount': 8,
          },
      ],
      'chains': [
        {'chain': 'ALDI', 'differencePercent': -11.7},
        {'chain': 'Whole Foods Market', 'differencePercent': 21.4},
      ],
      'sales': [
        {'category': 'snacks', 'percent': 8.1},
      ],
    },
  };
}
