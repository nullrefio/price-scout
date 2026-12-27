class PriceTrendPoint {
  const PriceTrendPoint({
    required this.month,
    required this.countryCode,
    required this.currencyCode,
    required this.unit,
    required this.medianUnitPrice,
    required this.observationCount,
    required this.packSize,
  });

  final DateTime month;
  final String countryCode;
  final String currencyCode;

  /// The unit the price is per, as the server names it.
  final String unit;
  final num medianUnitPrice;
  final int observationCount;

  /// The median pack size, in [unit].
  final num packSize;

  factory PriceTrendPoint.fromJson(Map<String, dynamic> json) =>
      PriceTrendPoint(
        // A calendar month, so it is read as a plain date with no zone shift.
        month: DateTime.parse(json['month'] as String),
        countryCode: json['countryCode'] as String,
        currencyCode: json['currencyCode'] as String,
        unit: json['unit'] as String,
        medianUnitPrice: json['medianUnitPrice'] as num,
        observationCount: (json['observationCount'] as num).toInt(),
        packSize: json['packSize'] as num,
      );
}

/// Points that can be compared with each other: one country, currency and unit.
class PriceSeries {
  const PriceSeries({
    required this.countryCode,
    required this.currencyCode,
    required this.unit,
    required this.points,
  });

  final String countryCode;
  final String currencyCode;
  final String unit;

  /// Oldest month first.
  final List<PriceTrendPoint> points;
}

List<PriceSeries> groupSeries(List<PriceTrendPoint> points) {
  final groups = <(String, String, String), List<PriceTrendPoint>>{};
  for (final point in points) {
    groups
        .putIfAbsent((
          point.countryCode,
          point.currencyCode,
          point.unit,
        ), () => [])
        .add(point);
  }
  final series = [
    for (final entry in groups.entries)
      PriceSeries(
        countryCode: entry.key.$1,
        currencyCode: entry.key.$2,
        unit: entry.key.$3,
        points: entry.value..sort((a, b) => a.month.compareTo(b.month)),
      ),
  ];
  return series..sort(
    (a, b) => '${a.countryCode}${a.currencyCode}${a.unit}'.compareTo(
      '${b.countryCode}${b.currencyCode}${b.unit}',
    ),
  );
}
