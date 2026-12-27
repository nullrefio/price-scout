import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/l10n/l10n.dart';
import 'package:nullref_inflation/services/device_prefs.dart';
import 'package:nullref_inflation/utils/distance.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  const km = DistanceUnit.kilometres;
  const miles = DistanceUnit.miles;

  test('each unit offers its own radii, none above 50 km', () {
    expect(km.radii.map((m) => km.radiusLabel(en, m)), [
      '1 km',
      '2 km',
      '5 km',
      '10 km',
      '25 km',
      '50 km',
    ]);
    expect(miles.radii.map((m) => miles.radiusLabel(en, m)), [
      '0.5 mi',
      '1 mi',
      '3 mi',
      '5 mi',
      '15 mi',
      '30 mi',
    ]);
    expect(miles.radii, [
      for (final n in [0.5, 1, 3, 5, 15, 30])
        (n * DistanceUnit.metresPerMile).round(),
    ]);
    for (final unit in DistanceUnit.values) {
      expect(unit.radii.last, lessThanOrEqualTo(50000));
    }
  });

  test('a distance is short when close and in miles or km beyond', () {
    expect(km.format(en, 350), '350 m');
    expect(km.format(en, 1240), '1.2 km');
    expect(miles.format(en, 30), '98 ft');
    expect(miles.format(en, 322), '0.2 mi');
    expect(miles.format(en, 1609.344), '1.0 mi');
  });

  test('miles by default in the US only, and the choice is kept', () async {
    final folder = Directory.systemTemp.createTempSync('units');
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = File('${folder.path}/prefs.json');
    expect(DevicePrefs(file, region: 'US').distanceUnit, miles);
    expect(DevicePrefs(file, region: 'EE').distanceUnit, km);
    expect(DevicePrefs(file).distanceUnit, km);

    await DevicePrefs(file, region: 'US').setDistanceUnit(km);
    final again = DevicePrefs(file, region: 'US');
    await again.load();
    expect(again.distanceUnit, km);
  });
}
