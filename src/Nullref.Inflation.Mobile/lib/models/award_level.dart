import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// A level reached by sending scans.
class AwardLevel {
  const AwardLevel(this._name, this.scans, this.icon);

  /// Reads the name in the chosen language, at the time it is shown.
  final String Function() _name;

  String get name => _name();

  /// The number of scans that earns it.
  final int scans;

  final IconData icon;
}

String _windowShopper() => l10n.awardWindowShopper;
String _bargainHunter() => l10n.awardBargainHunter;
String _priceSleuth() => l10n.awardPriceSleuth;
String _marketWatcher() => l10n.awardMarketWatcher;
String _inflationOracle() => l10n.awardInflationOracle;

/// The ladder, lowest first. Names, thresholds and icons are changed here; each
/// level's colour is in the theme, in the same order.
const List<AwardLevel> awardLevels = [
  AwardLevel(_windowShopper, 10, Icons.storefront),
  AwardLevel(_bargainHunter, 50, Icons.local_offer),
  AwardLevel(_priceSleuth, 100, Icons.travel_explore),
  AwardLevel(_marketWatcher, 500, Icons.insights),
  AwardLevel(_inflationOracle, 1000, Icons.auto_awesome),
];

/// The highest level [scans] has earned, or null before the first.
AwardLevel? currentAward(int scans) =>
    awardLevels.where((level) => scans >= level.scans).lastOrNull;

/// The level still ahead, or null at the top.
AwardLevel? nextAward(int scans) =>
    awardLevels.where((level) => scans < level.scans).firstOrNull;

/// The scans a week to aim for.
const int weeklyScanGoal = 10;
