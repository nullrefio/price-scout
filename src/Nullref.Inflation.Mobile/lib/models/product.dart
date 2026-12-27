import 'constants.dart';

class Product {
  const Product({
    required this.productId,
    required this.gtin,
    required this.name,
    this.nameEn,
    this.brand,
    this.quantity,
    this.unit = UnitType.unknown,
    this.grade,
  });

  final String productId;
  final String gtin;
  final String name;
  final String? nameEn;
  final String? brand;
  final num? quantity;
  final UnitType unit;
  final String? grade;

  /// The English name when it says something [name] does not.
  String? get englishName =>
      nameEn == null || nameEn!.toLowerCase() == name.toLowerCase()
      ? null
      : nameEn;

  /// Reads the `GET product` items, `GET product/lookup` and the
  /// `GET catalog/product` items, which add `nameEn` and `grade`.
  factory Product.fromJson(Map<String, dynamic> json) => Product(
    productId: json['productId'].toString(),
    gtin: (json['gtin'] as String?) ?? '',
    name: (json['name'] as String?) ?? '',
    nameEn: json['nameEn'] as String?,
    brand: json['brand'] as String?,
    quantity: json['quantity'] as num?,
    unit: UnitType.fromWire(json['unit'] as String?),
    grade: json['grade'] as String?,
  );
}

/// A `GET catalog/shelf-code` item: a shelf-tag code that stands for a product
/// in one scope (a chain in a country, or one store).
class ShelfCode {
  const ShelfCode({
    required this.code,
    required this.scopeKey,
    required this.gtin,
    required this.productId,
  });

  final String code;
  final String scopeKey;
  final String gtin;
  final String productId;

  factory ShelfCode.fromJson(Map<String, dynamic> json) => ShelfCode(
    code: json['code'] as String,
    scopeKey: json['scopeKey'] as String,
    gtin: (json['gtin'] as String?) ?? '',
    productId: json['productId'].toString(),
  );
}

/// One page of a catalog route.
class CatalogPage<T> {
  const CatalogPage({
    required this.items,
    required this.cursor,
    required this.hasMore,
  });

  final List<T> items;
  final String? cursor;
  final bool hasMore;

  factory CatalogPage.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) item,
  ) => CatalogPage(
    items: ((json['items'] as List?) ?? const [])
        .map((e) => item(e as Map<String, dynamic>))
        .toList(),
    cursor: json['cursor'] as String?,
    hasMore: (json['hasMore'] as bool?) ?? false,
  );
}
