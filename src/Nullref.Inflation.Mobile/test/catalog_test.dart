import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:nullref_inflation/models/product.dart';
import 'package:nullref_inflation/models/store.dart';
import 'package:nullref_inflation/services/catalog_sync.dart';
import 'package:nullref_inflation/services/product_lookup.dart';

import 'support/fakes.dart';

const StoreRef selver = StoreRef(
  storeId: 'store-1',
  name: 'Selver',
  city: 'Tallinn',
  countryCode: 'EE',
  shelfCodeScope: 'chain:EE:SELVER',
);

void main() {
  late FakeServer server;
  late MemoryCatalog catalog;
  late DateTime now;

  setUp(() {
    catalog = MemoryCatalog();
    now = DateTime.utc(2026, 12, 14, 12);
  });

  group('CatalogSync', () {
    /// Product pages a, b, c; a shelf-code route with one page.
    Future<http.Response> pagedServer(http.Request r) async {
      final after = r.url.queryParameters['after'];
      if (r.url.path.endsWith('/catalog/product')) {
        return switch (after) {
          null => jsonResponse({
            'items': [margarineJson],
            'cursor': 'a',
            'hasMore': true,
          }),
          'a' => jsonResponse({
            'items': [eggsJson],
            'cursor': 'b',
            'hasMore': true,
          }),
          _ => jsonResponse({
            'items': <Object>[],
            'cursor': after,
            'hasMore': false,
          }),
        };
      }
      return jsonResponse({
        'items': [
          {
            'code': '0000050457403',
            'scopeKey': 'chain:EE:SELVER',
            'gtin': '08715700017006',
            'productId': 'p-mustard',
          },
        ],
        'cursor': 's1',
        'hasMore': false,
      });
    }

    CatalogSync newSync() => CatalogSync(
      api: server.api,
      catalog: catalog,
      clock: () => now,
      pageSize: 2,
    );

    test('pages each route to the end and keeps the cursors', () async {
      server = FakeServer(pagedServer);
      final sync = newSync();
      expect(await sync.sync(), isTrue);

      expect(catalog.products.keys, {'06438207011873', '04740489001544'});
      expect(catalog.productCursorValue, 'b');
      expect(catalog.shelfCodeCursorValue, 's1');
      expect(sync.lastSyncedAt, now);
      expect(catalog.lastSync, now);
      final productCalls = server.requests
          .where((r) => r.url.path.endsWith('/catalog/product'))
          .map((r) => r.url.queryParameters)
          .toList();
      expect(productCalls, [
        {'limit': '2'},
        {'after': 'a', 'limit': '2'},
        {'after': 'b', 'limit': '2'},
      ]);

      // The next sync starts from the stored cursors.
      server.requests.clear();
      await sync.sync();
      expect(server.requests.first.url.queryParameters, {
        'after': 'b',
        'limit': '2',
      });
      expect(server.requests.last.url.queryParameters['after'], 's1');
    });

    test('a failure keeps the pages already saved and says why', () async {
      server = FakeServer((r) async {
        if (r.url.queryParameters['after'] == 'a') {
          return jsonResponse({'title': 'Broken'}, 500);
        }
        return pagedServer(r);
      });
      final sync = newSync();
      expect(await sync.sync(), isFalse);
      expect(catalog.productCursorValue, 'a');
      expect(catalog.products, hasLength(1));
      expect(sync.lastError, 'Broken');
      expect(sync.lastSyncedAt, isNull);
    });

    test('a server that never moves its cursor does not loop', () async {
      server = FakeServer(
        (r) async =>
            jsonResponse({'items': <Object>[], 'cursor': 'x', 'hasMore': true}),
      );
      catalog.productCursorValue = 'x';
      catalog.shelfCodeCursorValue = 'x';
      catalog.codeBridgeCursorValue = 'x';
      expect(await newSync().sync(), isTrue);
      expect(server.requests, hasLength(3));
    });

    test(
      'on return, syncs only when the last sync is over 6 hours old',
      () async {
        server = FakeServer(pagedServer);
        catalog.lastSync = now.subtract(const Duration(hours: 5));
        final sync = newSync();
        await sync.syncIfStale();
        expect(server.requests, isEmpty);

        now = now.add(const Duration(hours: 2));
        await sync.syncIfStale();
        expect(server.requests, isNotEmpty);
      },
    );

    test('two calls at once make one sync', () async {
      server = FakeServer(pagedServer);
      final sync = newSync();
      final first = sync.sync();
      expect(sync.syncing, isTrue);
      final second = sync.sync();
      await Future.wait([first, second]);
      expect(
        server.requests.where((r) => r.url.path.endsWith('/catalog/product')),
        hasLength(3),
      );
      expect(sync.syncing, isFalse);
    });
  });

  group('ProductLookup', () {
    ProductLookup newLookup() =>
        ProductLookup(catalog: catalog, api: server.api);

    test('a GTIN on the phone needs no network', () async {
      server = FakeServer((r) async => lookupResponse())..offline = true;
      catalog.add(Product.fromJson(margarineJson));
      final result = await newLookup().lookUp('6438207011873', store: selver);
      expect(result.outcome, LookupOutcome.found);
      expect(result.product!.productId, 'p-margarine');
      expect(result.fromServer, isFalse);
      expect(server.attempted, isEmpty);
    });

    test('a shelf code is found only in its store scope', () async {
      server = FakeServer((r) async => lookupResponse())..offline = true;
      catalog
        ..add(Product.fromJson(mustardJson))
        ..shelfCodes[('chain:EE:SELVER', '00000050457403')] = const ShelfCode(
          code: '00000050457403',
          scopeKey: 'chain:EE:SELVER',
          gtin: '08715700017006',
          productId: 'p-mustard',
        );
      final lookup = newLookup();
      final found = await lookup.lookUp('0000050457403', store: selver);
      expect(found.product!.productId, 'p-mustard');
      expect(server.attempted, isEmpty);

      const elsewhere = StoreRef(
        storeId: 'store-2',
        name: 'Rimi',
        city: 'Tallinn',
        countryCode: 'EE',
        shelfCodeScope: 'chain:EE:RIMI',
      );
      final missed = await lookup.lookUp('0000050457403', store: elsewhere);
      expect(missed.outcome, LookupOutcome.unavailable);
    });

    test('a miss asks the server with the store and keeps the hit', () async {
      server = FakeServer((r) async => lookupResponse(mustardJson));
      final lookup = newLookup();
      final result = await lookup.lookUp('0000050457403', store: selver);
      expect(result.fromServer, isTrue);
      final request = server.requests.single;
      expect(request.url.path, '/api/v1/product/lookup/00000050457403');
      expect(request.url.queryParameters, {'storeId': 'store-1'});

      // Kept, with the shelf code that led to it.
      server.offline = true;
      server.attempted.clear();
      final again = await lookup.lookUp('0000050457403', store: selver);
      expect(again.product!.productId, 'p-mustard');
      expect(again.fromServer, isFalse);
      expect(
        (await catalog.productByGtin('8715700017006'))!.productId,
        'p-mustard',
      );
      expect(server.attempted, isEmpty);
    });

    test('a product found by its own GTIN adds no shelf code', () async {
      server = FakeServer((r) async => lookupResponse(margarineJson));
      await newLookup().lookUp('6438207011873', store: selver);
      expect(catalog.products, hasLength(1));
      expect(catalog.shelfCodes, isEmpty);
    });

    test('inError is unknown; no network is unavailable', () async {
      server = FakeServer((r) async => lookupResponse());
      expect(
        (await newLookup().lookUp('4740489001544')).outcome,
        LookupOutcome.unknown,
      );
      server.offline = true;
      expect(
        (await newLookup().lookUp('4740489001544')).outcome,
        LookupOutcome.unavailable,
      );
    });

    test('an error status is unavailable, not unknown', () async {
      server = FakeServer((r) async => jsonResponse({}, 404));
      expect(
        (await newLookup().lookUp('4740489001544')).outcome,
        LookupOutcome.unavailable,
      );
    });
  });
}
