import 'dart:async';
import 'dart:convert';

import 'package:sqflite/sqflite.dart';

import '../features/code_lookup/cache/code_bridge.dart';
import '../models/constants.dart';
import '../models/product.dart';
import '../utils/gtin.dart';

/// The key a shelf code is kept under: the 14-digit GTIN when the code has a
/// valid GTIN form, otherwise its digits as scanned.
String shelfCodeKey(String code) =>
    validGtin(code) ?? code.replaceAll(RegExp(r'[^0-9]'), '');

/// The phone's copy of the server's products and shelf codes, so a scan needs
/// no network. Behind an interface so tests can use memory instead of SQLite.
abstract class ProductCatalog {
  /// [gtin] in any GTIN form; it is matched as 14 digits.
  Future<Product?> productByGtin(String gtin);

  Future<Product?> productById(String productId);

  /// Every shelf code that stands for the product, in any scope.
  Future<List<ShelfCode>> shelfCodesOf(String productId);

  /// The product a shelf code stands for in [scopeKey].
  Future<Product?> productByShelfCode(String scopeKey, String code);

  /// Saves a page of `GET catalog/product` and the cursor after it together.
  Future<void> saveProductPage(List<Product> products, String? cursor);

  /// Saves a page of `GET catalog/shelf-code` and the cursor after it together.
  Future<void> saveShelfCodePage(List<ShelfCode> codes, String? cursor);

  /// Keeps a product the server found by lookup, and the shelf code that led
  /// to it when that was not its GTIN.
  Future<void> remember(Product product, {ShelfCode? shelfCode});

  Future<String?> productCursor();
  Future<String?> shelfCodeCursor();

  /// What is known of a shop code, or null.
  Future<CodeBridge?> codeBridge(String scopeKey, String code);

  Future<void> saveCodeBridge(CodeBridge bridge);

  /// Those the server has not had.
  Future<List<CodeBridge>> pendingCodeBridges();

  /// Saves a page of `GET catalog/code-bridge` and the cursor after it.
  Future<void> saveCodeBridgePage(List<CodeBridge> bridges, String? cursor);

  Future<String?> codeBridgeCursor();

  Future<DateTime?> lastSyncedAt();
  Future<void> setLastSyncedAt(DateTime utc);

  Future<int> productCount();
}

/// The catalog in a SQLite file.
class SqliteProductCatalog implements ProductCatalog {
  SqliteProductCatalog(this.path, {DatabaseFactory? factory})
    : _factory = factory ?? databaseFactory;

  final String path;
  final DatabaseFactory _factory;
  Future<Database>? _db;

  static const String _productRoute = 'catalog/product';
  static const String _shelfCodeRoute = 'catalog/shelf-code';
  static const String _lastSync = 'lastSync';
  static const String _codeBridgeRoute = 'catalog/code-bridge';

  Future<Database> get _database => _db ??= _factory.openDatabase(
    path,
    options: OpenDatabaseOptions(
      version: 2,
      onCreate: (db, version) async {
        await _create(db, version);
        await _createCodeBridge(db);
      },
      onUpgrade: (db, from, to) => _createCodeBridge(db),
    ),
  );

  static Future<void> _create(Database db, int version) async {
    final batch = db.batch()
      ..execute('''
        CREATE TABLE product (
          gtin TEXT PRIMARY KEY,
          product_id TEXT NOT NULL,
          name TEXT NOT NULL,
          name_en TEXT,
          brand TEXT,
          quantity TEXT,
          unit TEXT,
          grade TEXT
        )''')
      ..execute('''
        CREATE TABLE shelf_code (
          scope_key TEXT NOT NULL,
          code TEXT NOT NULL,
          gtin TEXT NOT NULL,
          product_id TEXT NOT NULL,
          PRIMARY KEY (scope_key, code)
        )''')
      ..execute('''
        CREATE TABLE sync_state (
          name TEXT PRIMARY KEY,
          value TEXT
        )''');
    await batch.commit(noResult: true);
  }

  static Future<void> _createCodeBridge(Database db) => db.execute('''
        CREATE TABLE code_bridge (
          scope_key TEXT NOT NULL,
          code TEXT NOT NULL,
          gtin TEXT,
          fetched_at TEXT NOT NULL,
          pending TEXT,
          PRIMARY KEY (scope_key, code)
        )''');

  static Map<String, Object?> _codeBridgeRow(CodeBridge b) => {
    'scope_key': b.scopeKey,
    'code': b.code,
    'gtin': b.gtin,
    'fetched_at': b.fetchedAt.toUtc().toIso8601String(),
    'pending': b.pending == null ? null : jsonEncode(b.pending),
  };

  static CodeBridge _bridge(Map<String, Object?> row) => CodeBridge(
    scopeKey: row['scope_key']! as String,
    code: row['code']! as String,
    gtin: row['gtin'] as String?,
    fetchedAt: DateTime.parse(row['fetched_at']! as String).toUtc(),
    pending: row['pending'] == null
        ? null
        : jsonDecode(row['pending']! as String) as Map<String, dynamic>,
  );

  @override
  Future<CodeBridge?> codeBridge(String scopeKey, String code) async {
    final rows = await (await _database).query(
      'code_bridge',
      where: 'scope_key = ? AND code = ?',
      whereArgs: [scopeKey, code],
    );
    return rows.isEmpty ? null : _bridge(rows.first);
  }

  @override
  Future<void> saveCodeBridge(CodeBridge bridge) async {
    await (await _database).insert(
      'code_bridge',
      _codeBridgeRow(bridge),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<CodeBridge>> pendingCodeBridges() async => [
    for (final row in await (await _database).query(
      'code_bridge',
      where: 'pending IS NOT NULL',
    ))
      _bridge(row),
  ];

  @override
  Future<void> saveCodeBridgePage(List<CodeBridge> bridges, String? cursor) =>
      _savePage(
        'code_bridge',
        bridges.map(_codeBridgeRow).toList(),
        _codeBridgeRoute,
        cursor,
      );

  @override
  Future<String?> codeBridgeCursor() => _state(_codeBridgeRoute);

  Future<void> close() async {
    final db = _db;
    _db = null;
    if (db != null) await (await db).close();
  }

  static String _gtinKey(String gtin) => normalizeGtin(gtin) ?? gtin;

  static Map<String, Object?> _productRow(Product p) => {
    'gtin': _gtinKey(p.gtin),
    'product_id': p.productId,
    'name': p.name,
    'name_en': p.nameEn,
    'brand': p.brand,
    // Text, so a size comes back exactly as the server sent it.
    'quantity': p.quantity?.toString(),
    'unit': p.unit.wire,
    'grade': p.grade,
  };

  static Product _product(Map<String, Object?> row) => Product(
    productId: row['product_id']! as String,
    gtin: row['gtin']! as String,
    name: row['name']! as String,
    nameEn: row['name_en'] as String?,
    brand: row['brand'] as String?,
    quantity: row['quantity'] == null
        ? null
        : num.tryParse(row['quantity']! as String),
    unit: UnitType.fromWire(row['unit'] as String?),
    grade: row['grade'] as String?,
  );

  static Map<String, Object?> _shelfCodeRow(ShelfCode c) => {
    'scope_key': c.scopeKey,
    'code': shelfCodeKey(c.code),
    'gtin': _gtinKey(c.gtin),
    'product_id': c.productId,
  };

  @override
  Future<Product?> productByGtin(String gtin) async {
    final key = normalizeGtin(gtin);
    if (key == null) return null;
    final rows = await (await _database).query(
      'product',
      where: 'gtin = ?',
      whereArgs: [key],
    );
    return rows.isEmpty ? null : _product(rows.first);
  }

  @override
  Future<Product?> productById(String productId) async {
    final rows = await (await _database).query(
      'product',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    return rows.isEmpty ? null : _product(rows.first);
  }

  @override
  Future<List<ShelfCode>> shelfCodesOf(String productId) async => [
    for (final row in await (await _database).query(
      'shelf_code',
      where: 'product_id = ?',
      whereArgs: [productId],
      orderBy: 'scope_key, code',
    ))
      ShelfCode(
        code: row['code']! as String,
        scopeKey: row['scope_key']! as String,
        gtin: row['gtin']! as String,
        productId: row['product_id']! as String,
      ),
  ];

  @override
  Future<Product?> productByShelfCode(String scopeKey, String code) async {
    final rows = await (await _database).rawQuery(
      'SELECT p.* FROM shelf_code s JOIN product p ON p.gtin = s.gtin '
      'WHERE s.scope_key = ? AND s.code = ?',
      [scopeKey, shelfCodeKey(code)],
    );
    return rows.isEmpty ? null : _product(rows.first);
  }

  Future<void> _savePage(
    String table,
    List<Map<String, Object?>> rows,
    String route,
    String? cursor,
  ) async {
    await (await _database).transaction((txn) async {
      final batch = txn.batch();
      for (final row in rows) {
        batch.insert(table, row, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      batch.insert('sync_state', {
        'name': route,
        'value': cursor,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      await batch.commit(noResult: true);
    });
  }

  @override
  Future<void> saveProductPage(List<Product> products, String? cursor) =>
      _savePage(
        'product',
        products.map(_productRow).toList(),
        _productRoute,
        cursor,
      );

  @override
  Future<void> saveShelfCodePage(List<ShelfCode> codes, String? cursor) =>
      _savePage(
        'shelf_code',
        codes.map(_shelfCodeRow).toList(),
        _shelfCodeRoute,
        cursor,
      );

  @override
  Future<void> remember(Product product, {ShelfCode? shelfCode}) async {
    await (await _database).transaction((txn) async {
      await txn.insert(
        'product',
        _productRow(product),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      if (shelfCode != null) {
        await txn.insert(
          'shelf_code',
          _shelfCodeRow(shelfCode),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  Future<String?> _state(String name) async {
    final rows = await (await _database).query(
      'sync_state',
      where: 'name = ?',
      whereArgs: [name],
    );
    return rows.isEmpty ? null : rows.first['value'] as String?;
  }

  @override
  Future<String?> productCursor() => _state(_productRoute);

  @override
  Future<String?> shelfCodeCursor() => _state(_shelfCodeRoute);

  @override
  Future<DateTime?> lastSyncedAt() async {
    final value = await _state(_lastSync);
    return value == null ? null : DateTime.tryParse(value)?.toUtc();
  }

  @override
  Future<void> setLastSyncedAt(DateTime utc) async {
    await (await _database).insert('sync_state', {
      'name': _lastSync,
      'value': utc.toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<int> productCount() async =>
      Sqflite.firstIntValue(
        await (await _database).rawQuery('SELECT COUNT(*) FROM product'),
      ) ??
      0;
}
