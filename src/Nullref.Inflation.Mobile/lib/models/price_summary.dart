import '../utils/formatters.dart';

/// What a product costs in one country, currency and unit.
class PriceSummary {
  const PriceSummary({
    required this.countryCode,
    required this.currencyCode,
    required this.unit,
    required this.latestObservedAt,
    required this.observationCount,
    required this.storeCount,
    required this.medianUnitPrice,
    required this.lowestUnitPrice,
    required this.highestUnitPrice,
    required this.areas,
    this.medianPrice,
    this.lowestPrice,
    this.highestPrice,
    this.latestPrice,
  });

  final String countryCode;
  final String currencyCode;
  final String unit;
  final DateTime latestObservedAt;

  /// Prices in the 180 days up to [latestObservedAt].
  final int observationCount;
  final int storeCount;
  final num medianUnitPrice;
  final num lowestUnitPrice;
  final num highestUnitPrice;
  final List<PriceSummaryArea> areas;

  /// The price on the shelf, for the pack as sold. Null from a server that
  /// does not send them yet.
  final num? medianPrice;
  final num? lowestPrice;
  final num? highestPrice;
  final num? latestPrice;

  factory PriceSummary.fromJson(Map<String, dynamic> json) => PriceSummary(
    countryCode: json['countryCode'] as String,
    currencyCode: json['currencyCode'] as String,
    unit: json['unit'] as String,
    latestObservedAt: parseApiDate(json['latestObservedAt'] as String),
    observationCount: (json['observationCount'] as num).toInt(),
    storeCount: (json['storeCount'] as num).toInt(),
    medianUnitPrice: json['medianUnitPrice'] as num,
    lowestUnitPrice: json['lowestUnitPrice'] as num,
    highestUnitPrice: json['highestUnitPrice'] as num,
    medianPrice: json['medianPrice'] as num?,
    lowestPrice: json['lowestPrice'] as num?,
    highestPrice: json['highestPrice'] as num?,
    latestPrice: json['latestPrice'] as num?,
    areas: [
      for (final area in (json['areas'] as List? ?? const []))
        PriceSummaryArea.fromJson(area as Map<String, dynamic>),
    ],
  );
}

/// A state, or else a region, of a country.
class PriceSummaryArea {
  const PriceSummaryArea({
    required this.area,
    required this.observationCount,
    required this.storeCount,
    required this.medianUnitPrice,
  });

  final String area;
  final int observationCount;
  final int storeCount;
  final num medianUnitPrice;

  factory PriceSummaryArea.fromJson(Map<String, dynamic> json) =>
      PriceSummaryArea(
        area: json['area'] as String,
        observationCount: (json['observationCount'] as num).toInt(),
        storeCount: (json['storeCount'] as num).toInt(),
        medianUnitPrice: json['medianUnitPrice'] as num,
      );
}
