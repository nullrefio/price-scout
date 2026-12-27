import '../l10n/l10n.dart';

/// How distances are shown. The server is always asked and answers in metres.
enum DistanceUnit {
  kilometres([1000, 2000, 5000, 10000, 25000, 50000]),
  miles([805, 1609, 4828, 8047, 24140, 48280]);

  const DistanceUnit(this.radii);

  static const double metresPerMile = 1609.344;
  static const double metresPerFoot = 0.3048;

  /// The store search radii offered, in metres: 1, 2, 5, 10, 25 and 50 km, or
  /// 0.5, 1, 3, 5, 15 and 30 miles. The same place in either list is the
  /// nearest like choice, and none is above 50 km.
  final List<int> radii;

  /// A search radius as its choice reads.
  String radiusLabel(AppLocalizations l10n, int metres) => switch (this) {
    kilometres => l10n.distanceKm(_short(metres / 1000)),
    miles => l10n.distanceMi(_short(metres / metresPerMile)),
  };

  /// How far away something is: metres or feet when close.
  String format(AppLocalizations l10n, double metres) {
    if (this == kilometres) {
      return metres < 1000
          ? l10n.distanceM('${metres.round()}')
          : l10n.distanceKm((metres / 1000).toStringAsFixed(1));
    }
    final away = metres / metresPerMile;
    return away < 0.1
        ? l10n.distanceFt('${(metres / metresPerFoot).round()}')
        : l10n.distanceMi(away.toStringAsFixed(1));
  }

  /// One decimal at most, and none for a whole number.
  static String _short(double value) =>
      value.toStringAsFixed(1).replaceFirst(RegExp(r'\.0$'), '');
}
