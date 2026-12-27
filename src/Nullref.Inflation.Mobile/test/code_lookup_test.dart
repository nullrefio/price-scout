import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nullref_inflation/features/code_lookup/cache/code_bridge.dart';
import 'package:nullref_inflation/features/code_lookup/fetch/retail_page_fetcher.dart';
import 'package:nullref_inflation/features/code_lookup/parsers/page_result.dart';
import 'package:nullref_inflation/features/code_lookup/parsers/target_parser.dart';
import 'package:nullref_inflation/features/code_lookup/parsers/walmart_parser.dart';
import 'package:nullref_inflation/features/code_lookup/rules/code_rules.dart';
import 'package:nullref_inflation/features/code_lookup/service/code_lookup_service.dart';
import 'package:nullref_inflation/models/store.dart';

import 'support/fakes.dart';

const String _item = '575532287';
const String _scope = 'chain:US:WALMART';
const String _dpci = '261021278';
const String _targetScope = 'chain:US:TARGET';

/// The two keys the parser looks for, as a page carries them.
String _page({String id = _item, String upc = '078742352206'}) =>
    '<script>{"canonicalUrl":"/ip/Some-Item/$id","upc":"$upc"}</script>';

/// A search page as target.com answers a crawler's agent: the listing's
/// identifier is the DPCI as printed beside the TCIN, and the item's page
/// follows within the same product, as the real page's fields do.
String _search({String dpci = '261-02-1278', String tcin = '77586380'}) =>
    '<script>{"@type":"ItemList","itemListElement":[{"item":{"identifier":{"value":"$dpci-$tcin"},"brand":{"name":"Good & Gather"},"name":"Ground Cinnamon","offers":{"url":"https://www.target.com/p/ground-cinnamon/-/A-$tcin"},"sku":"$tcin"}}]}</script>';

/// An item page as it carries its UPC and the TCIN it is for, however the
/// agent was introduced.
String _itemPage({
  String barcode = '085239056790',
  String gtin13 = '0085239056790',
  String tcin = '77586380',
}) =>
    '<script>{"primary_barcode":"$barcode","gtin13":"$gtin13","tcin":"$tcin"}</script>';

class _Pages implements RetailPageFetcher {
  _Pages(this.html);

  _Pages.byUrl(this.byUrl);

  String? html;
  String? Function(String url)? byUrl;
  final List<String> asked = [];
  final List<String?> agents = [];

  @override
  Future<String?> fetch(String url, {String? userAgent}) async {
    asked.add(url);
    agents.add(userAgent);
    return byUrl != null ? byUrl!(url) : html;
  }
}

void main() {
  test('item numbers are nine digits standing alone', () {
    expect(
      walmartItemNumbers([
        '575532287 D79',
        '1871362830',
        '03-6283',
        '575532287',
        '0212-0002-0006',
      ]),
      [_item],
    );
  });

  test('DPCIs are three, two and four digits with separators', () {
    expect(
      targetDpcis([
        '261-02-1278',
        '810043723',
        '026-04-1137',
        '261-02-127',
        '123456789',
      ]),
      [_dpci, '026041137'],
    );
  });

  test('a page gives its UPC only for the item that was asked for', () {
    final found = parseWalmartPage(_page(), _item) as PageFound;
    expect(found.gtin, '00078742352206');
    expect(found.url, 'https://www.walmart.com/ip/Some-Item/$_item');
    expect(parseWalmartPage(_page(id: '10448311'), _item), isA<PageMissing>());
    expect(
      parseWalmartPage(_page(upc: '078742352200'), _item),
      isA<PageMissing>(),
    );
    expect(
      parseWalmartPage('<title>Robot or human?</title>', _item),
      isA<PageUnreadable>(),
    );
  });

  test('a search names the item only for the DPCI that was asked for', () {
    final found = parseTargetSearch(_search(), _dpci) as PageFound;
    expect(found.gtin, '77586380');
    expect(found.url, 'https://www.target.com/p/ground-cinnamon/-/A-77586380');
    // An old DPCI answers with whatever is nearest: its identifier is not the
    // one asked for, so nothing is named.
    expect(
      parseTargetSearch(_search(dpci: '245-00-1231'), _dpci),
      isA<PageMissing>(),
    );
    expect(
      parseTargetSearch('<p>no listing here</p>', _dpci),
      isA<PageMissing>(),
    );
  });

  test('an item page gives its UPC, and is the one that was asked for', () {
    final found =
        parseTargetItem(
              _itemPage(),
              _dpci,
              '77586380',
              'https://www.target.com/p/ground-cinnamon/-/A-77586380',
            )
            as PageFound;
    expect(found.gtin, '00085239056790');
    expect(found.url, '261-02-1278-77586380');
    // A page without a UPC, or for another item, says nothing.
    expect(
      parseTargetItem(
        '<script>{"tcin":"77586380"}</script>',
        _dpci,
        '77586380',
        'https://www.target.com/p/ground-cinnamon/-/A-77586380',
      ),
      isA<PageMissing>(),
    );
    expect(
      parseTargetItem(
        _itemPage(tcin: '11111111'),
        _dpci,
        '77586380',
        'https://www.target.com/p/ground-cinnamon/-/A-77586380',
      ),
      isA<PageUnreadable>(),
    );
  });

  test('the fetcher leaves a shop that refused it alone', () async {
    var calls = 0;
    var now = DateTime.utc(2026, 12, 17);
    final fetcher = HttpRetailPageFetcher(
      client: MockClient((request) async {
        calls++;
        expect(request.headers['User-Agent'], startsWith('PriceScout ('));
        return http.Response('<title>Robot or human?</title>', 200);
      }),
      clock: () => now,
      minInterval: Duration.zero,
    );

    expect(await fetcher.fetch(walmartItemUrl(_item)), isNull);
    expect(await fetcher.fetch(walmartItemUrl(_item)), isNull);
    expect(calls, 1);
    now = now.add(const Duration(hours: 2));
    await fetcher.fetch(walmartItemUrl(_item));
    expect(calls, 2);
  });

  group('lookup', () {
    late FakeServer server;
    late MemoryCatalog cache;

    setUp(() {
      server = FakeServer((_) async => http.Response('', 404));
      cache = MemoryCatalog();
    });

    CodeLookupService service(_Pages pages) => CodeLookupService(
      api: server.api,
      cache: cache,
      fetcher: pages,
      readText: (_) async => [_item],
      retryAfter: const [],
    );

    test('a code already known is not fetched', () async {
      cache.codeBridges[(_scope, _item)] = CodeBridge(
        scopeKey: _scope,
        code: _item,
        gtin: '00078742352206',
        fetchedAt: DateTime.utc(2026, 1, 1),
      );
      final pages = _Pages(_page());

      await service(pages).lookUpCode(_scope, _item, 's1', 'c1');

      expect(pages.asked, isEmpty);
    });

    test('a page that could not be had leaves nothing behind', () async {
      final pages = _Pages(null);

      await service(pages).lookUpCode(_scope, _item, 's1', 'c1');

      expect(cache.codeBridges, isEmpty);
    });

    test('what is read is kept, and waits until the server has it', () async {
      final pages = _Pages(_page());

      // This server has no such route yet: 404.
      await service(pages).lookUpCode(_scope, _item, 's1', 'c1');
      await service(pages).lookUpCode(_scope, _item, 's1', 'c1');

      expect(pages.asked, hasLength(1));
      final row = cache.codeBridges[(_scope, _item)]!;
      expect(row.gtin, '00078742352206');
      expect(row.pending, containsPair('clientCaptureId', 'c1'));
    });

    test(
      'a Target DPCI is read through two pages, as a crawler is answered',
      () async {
        final pages = _Pages.byUrl(
          (url) => url.contains('/s?searchTerm=') ? _search() : _itemPage(),
        );

        await service(pages).lookUpCode(_targetScope, _dpci, 's1', 'c1');

        expect(pages.asked, [
          targetSearchUrl(_dpci),
          targetItemUrl('77586380'),
        ]);
        // The search is rendered for a crawler's agent; the item's page is the
        // phone's own.
        expect(pages.agents, [HttpRetailPageFetcher.targetUserAgent, null]);
        final row = cache.codeBridges[(_targetScope, _dpci)]!;
        expect(row.gtin, '00085239056790');
        expect(row.pending, containsPair('evidence', '261-02-1278-77586380'));
      },
    );

    test('a failed read of the photo is swallowed', () async {
      final pages = _Pages(_page());
      final lookup = CodeLookupService(
        api: server.api,
        cache: cache,
        fetcher: pages,
        readText: (_) => throw const FileSystemException('gone'),
      );

      await lookup.lookUp(
        photo: File('nowhere.jpg'),
        store: const StoreRef(
          storeId: 's1',
          name: 'Walmart',
          city: 'Austin',
          countryCode: 'US',
          codeLookupScope: _scope,
        ),
        clientCaptureId: 'c1',
      );

      expect(pages.asked, isEmpty);
    });
  });
}
