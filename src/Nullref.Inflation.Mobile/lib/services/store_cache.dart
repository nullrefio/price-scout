import 'dart:convert';
import 'dart:io';
import 'dart:math';

import '../models/store.dart';

/// Stores seen nearby before, so one can still be picked with no network. Each
/// is kept with a position rounded to about 100 m: where the phone was when the
/// server listed it.
class StoreCache {
  StoreCache(this.file);

  static const double radiusMetres = 300;
  static const int _limit = 200;

  final File file;

  Future<List<Map<String, dynamic>>> _entries() async {
    try {
      return (jsonDecode(await file.readAsString()) as List)
          .cast<Map<String, dynamic>>();
    } catch (_) {
      // A cache: missing or damaged just means nothing is remembered.
      return [];
    }
  }

  /// Forgets every store and the positions kept with them.
  Future<void> clear() async {
    if (await file.exists()) await file.delete();
  }

  Future<void> remember(
    double latitude,
    double longitude,
    List<Store> stores,
  ) async {
    if (stores.isEmpty) return;
    double round(double value) => (value * 1000).roundToDouble() / 1000;
    final ids = stores.map((s) => s.storeId).toSet();
    final entries = [
      for (final store in stores)
        {
          'latitude': round(latitude),
          'longitude': round(longitude),
          'store': store.toJson(),
        },
      ...(await _entries()).where(
        (e) => !ids.contains((e['store'] as Map<String, dynamic>)['storeId']),
      ),
    ].take(_limit).toList();
    await file.parent.create(recursive: true);
    await file.writeAsString(jsonEncode(entries), flush: true);
  }

  /// The stores first seen within [within] metres of here, nearest first. The
  /// distance is to where the phone was then, so it is only approximate.
  Future<List<Store>> near(
    double latitude,
    double longitude, {
    double within = radiusMetres,
  }) async {
    final found = [
      for (final e in await _entries())
        (
          metres: metresBetween(
            latitude,
            longitude,
            (e['latitude'] as num).toDouble(),
            (e['longitude'] as num).toDouble(),
          ),
          entry: e,
        ),
    ]..removeWhere((f) => f.metres > within);
    found.sort((a, b) => a.metres.compareTo(b.metres));
    return [
      for (final f in found)
        Store.fromJson(f.entry['store'] as Map<String, dynamic>),
    ];
  }
}

/// Great-circle distance.
double metresBetween(double lat1, double lon1, double lat2, double lon2) {
  double radians(double degrees) => degrees * pi / 180;
  final a =
      pow(sin(radians(lat2 - lat1) / 2), 2) +
      cos(radians(lat1)) *
          cos(radians(lat2)) *
          pow(sin(radians(lon2 - lon1) / 2), 2);
  return 2 * 6371000 * asin(min(1, sqrt(a)));
}
