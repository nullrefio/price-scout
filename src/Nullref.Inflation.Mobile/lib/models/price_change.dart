/// One product's median unit price in its first recorded month and its latest.
class PriceChange {
  const PriceChange({
    required this.productId,
    required this.name,
    required this.countryCode,
    required this.currencyCode,
    required this.unit,
    required this.firstMonth,
    required this.firstUnitPrice,
    required this.firstPackSize,
    required this.latestMonth,
    required this.latestUnitPrice,
    required this.latestPackSize,
    required this.changePercent,
  });

  final String productId;
  final String name;
  final String countryCode;
  final String currencyCode;
  final String unit;
  final DateTime firstMonth;
  final num firstUnitPrice;
  final num firstPackSize;
  final DateTime latestMonth;
  final num latestUnitPrice;
  final num latestPackSize;
  final num changePercent;

  factory PriceChange.fromJson(Map<String, dynamic> json) => PriceChange(
    productId: json['productId'].toString(),
    name: json['name'] as String,
    countryCode: json['countryCode'] as String,
    currencyCode: json['currencyCode'] as String,
    unit: json['unit'] as String,
    firstMonth: DateTime.parse(json['firstMonth'] as String),
    firstUnitPrice: json['firstUnitPrice'] as num,
    firstPackSize: json['firstPackSize'] as num,
    latestMonth: DateTime.parse(json['latestMonth'] as String),
    latestUnitPrice: json['latestUnitPrice'] as num,
    latestPackSize: json['latestPackSize'] as num,
    changePercent: json['changePercent'] as num,
  );
}

class PriceChanges {
  const PriceChanges({required this.items, this.medianChangePercent});

  /// Largest rise first.
  final List<PriceChange> items;

  /// Null when there are no items.
  final num? medianChangePercent;

  factory PriceChanges.fromJson(Map<String, dynamic> json) => PriceChanges(
    items: [
      for (final item in json['items'] as List)
        PriceChange.fromJson(item as Map<String, dynamic>),
    ],
    medianChangePercent: json['medianChangePercent'] as num?,
  );
}
