import 'dart:io';

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../features/code_lookup/cache/code_bridge.dart';
import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import '../models/paged.dart';
import '../models/price_change.dart';
import '../models/price_summary.dart';
import '../models/price_trend.dart';
import '../models/trends_overview.dart';
import '../models/product.dart';
import '../models/profile.dart';
import '../models/scan_session.dart';
import '../models/queued_capture.dart';
import '../models/store.dart';
import '../models/support_message.dart';
import '../utils/formatters.dart';
import 'api_client.dart';

/// The server's answer about which builds it can serve.
typedef Compatibility = ({
  int minLevel,
  int? recommendedLevel,
  String? message,
  String? downloadUrl,
});

/// The routes of the API contract.
class InflationApi {
  InflationApi(this._client);

  static const int pageSize = 20;

  /// The most the server gives in one page.
  static const int maxPageSize = 100;

  final ApiClient _client;

  set onUpdateRequired(void Function() listener) =>
      _client.onUpdateRequired = listener;

  set onUnreachable(void Function()? told) => _client.onUnreachable = told;

  /// The page the app is installed from, on the same server.
  String get downloadPage =>
      Uri.parse(_client.apiRoot).resolve('/app/').toString();

  Future<Compatibility> compatibility() async {
    final json =
        await _client.getPublic('app/compatibility') as Map<String, dynamic>;
    return (
      minLevel: json['minLevel'] as int,
      recommendedLevel: json['recommendedLevel'] as int?,
      message: json['message'] as String?,
      downloadUrl: json['downloadUrl'] as String?,
    );
  }

  /// A POST so the position stays out of request logs.
  /// The stores within [radiusMetres], nearest first, narrowed to those whose
  /// name contains [search].
  Future<List<Store>> nearbyStores(
    double latitude,
    double longitude, {
    int? radiusMetres,
    String? search,
    bool mostScannedFirst = false,
    bool anywhere = false,
  }) async {
    final json =
        await _client.post('store/nearby', {
              // With [anywhere] the server ignores position and radius and
              // reads [search] as "name, city, state or country, country".
              if (anywhere) 'anywhere': true,
              'latitude': latitude,
              'longitude': longitude,
              'radiusMetres': ?radiusMetres,
              if (search != null && search.isNotEmpty) 'search': search,
              if (mostScannedFirst) 'mostScannedFirst': true,
            })
            as Map<String, dynamic>;
    return (json['items'] as List)
        .map((e) => Store.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Which build of the server is answering.
  Future<String> serverBuild() async {
    final json = await _client.get('version') as Map<String, dynamic>;
    return json['build'] as String;
  }

  Future<Store> createStore(StoreDraft draft) async => Store.fromJson(
    await _client.post('store', draft.toJson()) as Map<String, dynamic>,
  );

  /// Sends a queued capture whose store already exists on the server. Returns
  /// only the capture id: any 2xx carrying one means the server has it, and a
  /// stricter read could keep a stored capture in the queue for ever.
  Future<String> uploadCapture(QueuedCapture capture, File? photo) async {
    final json = await _client.postMultipart(
      'capture',
      {
        'clientCaptureId': capture.clientCaptureId,
        'storeId': capture.store.storeId!,
        'observedAt': formatApiDate(capture.observedAt),
        'utcOffsetMinutes': '${capture.utcOffsetMinutes}',
        ...capture.fields.toFormFields(),
      },
      file: photo == null
          ? null
          : () => http.MultipartFile.fromPath(
              'photo',
              photo.path,
              contentType: MediaType('image', 'jpeg'),
            ),
    );
    if (json is! Map<String, dynamic> || json['captureId'] == null) {
      throw ApiException(0, l10n.netUnexpectedReply);
    }
    return json['captureId'].toString();
  }

  Map<String, String> _page(int pageNumber, [int size = pageSize]) => {
    'pageNumber': '$pageNumber',
    'pageSize': '$size',
  };

  Future<Paged<Capture>> captures({
    int pageNumber = 1,
    CaptureStatus? status,
    int size = pageSize,
  }) async {
    final json =
        await _client.get(
              'capture',
              query: {..._page(pageNumber, size), 'status': ?status?.wire},
            )
            as Map<String, dynamic>;
    return Paged.fromJson(
      json,
      Capture.fromJson,
      pageNumber: pageNumber,
      pageSize: size,
    );
  }

  /// Every capture with [status], newest first, however many pages that takes.
  /// With [whileAny], stops after the first page that has none of those.
  Future<List<Capture>> allCaptures(
    CaptureStatus status, {
    bool Function(Capture)? whileAny,
  }) async {
    final all = <Capture>[];
    for (var page = 1; ; page++) {
      final read = await captures(
        pageNumber: page,
        status: status,
        size: maxPageSize,
      );
      all.addAll(read.items);
      if (!read.hasMore ||
          read.items.isEmpty ||
          whileAny != null && !read.items.any(whileAny)) {
        return all;
      }
    }
  }

  Future<Capture> capture(String captureId) async => Capture.fromJson(
    await _client.get('capture/$captureId') as Map<String, dynamic>,
  );

  /// Discards a capture the server is holding and has not recorded.
  Future<void> deleteCapture(String captureId) async {
    await _client.delete('capture/$captureId');
  }

  Future<Capture> updateCapture(String captureId, CaptureFields fields) async =>
      Capture.fromJson(
        await _client.put('capture/$captureId', fields.toUpdateJson())
            as Map<String, dynamic>,
      );

  Future<Paged<ScanSession>> scanSessions({int pageNumber = 1}) async {
    final json =
        await _client.get('scan-session', query: _page(pageNumber))
            as Map<String, dynamic>;
    return Paged.fromJson(
      json,
      ScanSession.fromJson,
      pageNumber: pageNumber,
      pageSize: pageSize,
    );
  }

  Future<Paged<Product>> products({int pageNumber = 1, String? search}) async {
    final json =
        await _client.get(
              'product',
              query: {
                ..._page(pageNumber),
                if (search != null && search.isNotEmpty) 'search': search,
              },
            )
            as Map<String, dynamic>;
    return Paged.fromJson(
      json,
      Product.fromJson,
      pageNumber: pageNumber,
      pageSize: pageSize,
    );
  }

  /// Null when the server has no product with this barcode: the reply is then
  /// `inError` with no `item`. With [storeId], a code that is not a GTIN is
  /// also looked up as a shelf code of that store.
  Future<Product?> lookupProduct(String code, {String? storeId}) async {
    final result =
        await _client.get(
              'product/lookup/$code',
              query: storeId == null ? null : {'storeId': storeId},
            )
            as Map<String, dynamic>;
    final item = result['item'];
    if (result['inError'] == true || item == null) return null;
    return Product.fromJson(item as Map<String, dynamic>);
  }

  Map<String, String> _catalogQuery(String? after, int limit) => {
    'after': ?after,
    'limit': '$limit',
  };

  Future<CatalogPage<Product>> catalogProducts({
    String? after,
    int limit = 1000,
  }) async => CatalogPage.fromJson(
    await _client.get('catalog/product', query: _catalogQuery(after, limit))
        as Map<String, dynamic>,
    Product.fromJson,
  );

  Future<CatalogPage<CodeBridge>> catalogCodeBridges({
    String? after,
    int limit = 1000,
  }) async => CatalogPage.fromJson(
    await _client.get('catalog/code-bridge', query: _catalogQuery(after, limit))
        as Map<String, dynamic>,
    CodeBridge.fromJson,
  );

  /// The UPC this phone read on the shop's page. Returns what the server holds.
  Future<CodeBridge> reportCodeBridge(Map<String, dynamic> body) async =>
      CodeBridge.fromJson(
        await _client.post('capture/code-bridge', body) as Map<String, dynamic>,
      );

  Future<CatalogPage<ShelfCode>> catalogShelfCodes({
    String? after,
    int limit = 1000,
  }) async => CatalogPage.fromJson(
    await _client.get('catalog/shelf-code', query: _catalogQuery(after, limit))
        as Map<String, dynamic>,
    ShelfCode.fromJson,
  );

  Future<Profile> profile() async =>
      Profile.fromJson(await _client.get('profile') as Map<String, dynamic>);

  /// The conversation with the administrator, oldest first.
  Future<SupportMessages> messages() async => SupportMessages.fromJson(
    await _client.get('message') as Map<String, dynamic>,
  );

  Future<SupportMessage> sendMessage(String body) async =>
      SupportMessage.fromJson(
        await _client.post('message', {'body': body}) as Map<String, dynamic>,
      );

  /// Tells the server the person has read the replies.
  Future<void> markMessagesRead() async {
    await _client.post('message/read', const <String, dynamic>{});
  }

  Future<PriceChanges> priceChanges() async => PriceChanges.fromJson(
    await _client.get('profile/price-change') as Map<String, dynamic>,
  );

  /// Everyone's prices added up; without a country, the one with the most.
  Future<TrendsOverview> trendsOverview({String? countryCode}) async {
    final query = countryCode == null ? '' : '?countryCode=$countryCode';
    final json =
        await _client.get('trends/overview$query') as Map<String, dynamic>;
    return TrendsOverview.fromJson(json['item'] as Map<String, dynamic>);
  }

  /// Debug builds (the ones with the Local/Production toggle) change the ID as
  /// often as they like. Tests set this to try the release path.
  static bool unlimitedIdChange = kDebugMode;

  /// Takes a new ID, which is a new account: the old one and its scans stay on
  /// the server, out of reach. The server refuses with a 429
  /// (`id_change_limited`) while this account is under a day old; debug builds
  /// do not ask.
  Future<void> changeIdentity() async {
    if (!unlimitedIdChange) {
      await _client.post('profile/change-id', <String, dynamic>{});
    }
    await _client.startAgain();
  }

  /// Removes everything the server holds for this install.
  Future<void> deleteAccount() async {
    await _client.delete('profile');
    await _client.startAgain();
  }

  Future<List<PriceSummary>> priceSummary(String productId) async {
    final json =
        await _client.get('product/$productId/price-summary')
            as Map<String, dynamic>;
    return (json['items'] as List)
        .map((e) => PriceSummary.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Monthly medians, for one country and area when given.
  Future<List<PriceTrendPoint>> priceTrend(
    String productId, {
    String? countryCode,
    String? area,
  }) async {
    final json =
        await _client.get(
              'product/$productId/price-trend',
              query: {'countryCode': ?countryCode, 'area': ?area},
            )
            as Map<String, dynamic>;
    return (json['items'] as List)
        .map((e) => PriceTrendPoint.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
