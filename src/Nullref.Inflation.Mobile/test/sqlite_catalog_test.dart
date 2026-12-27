import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/features/code_lookup/cache/code_bridge.dart';
import 'package:nullref_inflation/models/constants.dart';
import 'package:nullref_inflation/models/product.dart';
import 'package:nullref_inflation/services/product_catalog.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'support/fakes.dart';

/// The SQLite catalog on the desktop's SQLite, through `sqflite_common_ffi`.
void main() {
  late SqliteProductCatalog catalog;

  setUpAll(sqfliteFfiInit);

  setUp(() {
    catalog = SqliteProductCatalog(
      inMemoryDatabasePath,
      factory: databaseFactoryFfiNoIsolate,
    );
  });

  tearDown(() => catalog.close());

  test('keeps shop codes, and which of them the server has not had', () async {
    await catalog.saveCodeBridge(
      CodeBridge(
        scopeKey: 'chain:US:WALMART',
        code: '575532287',
        fetchedAt: DateTime.utc(2026, 12, 17),
        pending: const {'code': '575532287'},
      ),
    );
    expect(await catalog.pendingCodeBridges(), hasLength(1));

    await catalog.saveCodeBridgePage([
      CodeBridge(
        scopeKey: 'chain:US:WALMART',
        code: '575532287',
        gtin: '00078742352206',
        fetchedAt: DateTime.utc(2026, 12, 17),
      ),
    ], 'c1');

    final row = await catalog.codeBridge('chain:US:WALMART', '575532287');
    expect(row!.gtin, '00078742352206');
    expect(await catalog.pendingCodeBridges(), isEmpty);
    expect(await catalog.codeBridgeCursor(), 'c1');
  });

  test('starts empty, with no cursors and no sync time', () async {
    expect(await catalog.productCount(), 0);
    expect(await catalog.productCursor(), isNull);
    expect(await catalog.shelfCodeCursor(), isNull);
    expect(await catalog.lastSyncedAt(), isNull);
  });

  test('keeps products by 14-digit GTIN with their fields', () async {
    await catalog.saveProductPage([
      Product.fromJson(margarineJson),
      Product.fromJson(eggsJson),
    ], 'c1');
    expect(await catalog.productCount(), 2);
    expect(await catalog.productCursor(), 'c1');

    final eggs = (await catalog.productByGtin('4740489001544'))!;
    expect(eggs.productId, 'p-eggs');
    expect(eggs.quantity, 6);
    expect(eggs.unit, UnitType.piece);
    expect(eggs.grade, 'M');
    expect(eggs.nameEn, 'Free-range chicken eggs');
    expect(await catalog.productByGtin('12345'), isNull);
  });

  test('a later page replaces a changed product', () async {
    await catalog.saveProductPage([Product.fromJson(margarineJson)], 'c1');
    await catalog.saveProductPage([
      Product.fromJson({...margarineJson, 'quantity': 380}),
    ], 'c2');
    expect(await catalog.productCount(), 1);
    expect((await catalog.productByGtin('6438207011873'))!.quantity, 380);
    expect(await catalog.productCursor(), 'c2');
  });

  test('finds a shelf code in its scope only', () async {
    await catalog.saveProductPage([Product.fromJson(mustardJson)], 'c1');
    await catalog.saveShelfCodePage([
      ShelfCode.fromJson(const {
        'code': '0000050457403',
        'scopeKey': 'chain:EE:SELVER',
        'gtin': '08715700017006',
        'productId': 'p-mustard',
      }),
    ], 's1');
    expect(
      (await catalog.productByShelfCode(
        'chain:EE:SELVER',
        '50457403',
      ))?.productId,
      'p-mustard',
    );
    expect(
      await catalog.productByShelfCode('chain:EE:RIMI', '0000050457403'),
      isNull,
    );
    expect(await catalog.shelfCodeCursor(), 's1');
  });

  test('remembers a lookup hit and the sync time', () async {
    await catalog.remember(
      Product.fromJson(mustardJson),
      shelfCode: const ShelfCode(
        code: '0000050457403',
        scopeKey: 'store:store-9',
        gtin: '08715700017006',
        productId: 'p-mustard',
      ),
    );
    expect(
      await catalog.productByShelfCode('store:store-9', '0000050457403'),
      isNotNull,
    );
    final at = DateTime.utc(2026, 12, 14, 12, 30);
    await catalog.setLastSyncedAt(at);
    expect(await catalog.lastSyncedAt(), at);
  });
}
