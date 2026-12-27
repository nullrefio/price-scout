import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../models/store.dart';
import '../utils/distance.dart';
import 'location_service.dart';

/// The store last used and where the phone was when it was chosen.
class RememberedStore {
  const RememberedStore(this.store, this.at);

  /// Within this distance of where it was chosen, Capture picks it by itself.
  static const double selectWithinMetres = 200;

  final StoreRef store;
  final GeoPoint at;
}

/// Small choices kept on this phone only, in one file.
class DevicePrefs extends ChangeNotifier {
  /// [region] is the phone's country code: in the United States distances are
  /// in miles until the person chooses.
  DevicePrefs(this.file, {this.region});

  final File file;
  final String? region;
  DistanceUnit? _distanceUnit;
  bool _allowUploads = false;
  bool _autoVerify = true;
  bool _debugging = false;
  RememberedStore? _lastStore;

  bool _batchHintSeen = false;

  /// Whether pictures from the gallery may be sent; off, only the camera's.
  bool get allowUploads => _allowUploads;

  DistanceUnit get distanceUnit =>
      _distanceUnit ??
      (region?.toUpperCase() == 'US'
          ? DistanceUnit.miles
          : DistanceUnit.kilometres);

  /// Sizes in oz, lb, fl oz and gal rather than g and ml. Follows the distance
  /// unit: whoever drives in miles shops in ounces. Stored sizes stay metric.
  bool get imperialUnits => distanceUnit == DistanceUnit.miles;

  /// Whether clearly read prices are recorded without being checked. On for a
  /// new install; a saved file that never recorded the choice stays off.
  bool get autoVerify => _autoVerify;

  /// Whether the extra tools for looking into problems are shown.
  bool get debugging => _debugging;

  /// Whether the person has dismissed the instructions on Batch.
  bool get batchHintSeen => _batchHintSeen;
  RememberedStore? get lastStore => _lastStore;

  Future<void> load() async {
    try {
      final json =
          jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      _allowUploads = (json['allowUploads'] as bool?) ?? false;
      _autoVerify =
          (json['autoVerify'] as bool?) ??
          false; // old file: no choice made, keep it off
      _debugging = (json['debugging'] as bool?) ?? false;
      _batchHintSeen = (json['batchHintSeen'] as bool?) ?? false;
      _distanceUnit = DistanceUnit.values.asNameMap()[json['distanceUnit']];
      final last = json['lastStore'] as Map<String, dynamic>?;
      _lastStore = last == null
          ? null
          : RememberedStore(
              StoreRef.fromJson(last['store'] as Map<String, dynamic>),
              GeoPoint(
                (last['latitude'] as num).toDouble(),
                (last['longitude'] as num).toDouble(),
              ),
            );
      notifyListeners();
    } catch (_) {
      // Missing or damaged: the defaults stand.
    }
  }

  Future<void> setAllowUploads(bool value) {
    _allowUploads = value;
    notifyListeners();
    return write();
  }

  Future<void> setAutoVerify(bool value) {
    _autoVerify = value;
    notifyListeners();
    return write();
  }

  Future<void> setDebugging(bool value) {
    _debugging = value;
    notifyListeners();
    return write();
  }

  Future<void> setDistanceUnit(DistanceUnit value) {
    _distanceUnit = value;
    notifyListeners();
    return write();
  }

  Future<void> dismissBatchHint() {
    _batchHintSeen = true;
    notifyListeners();
    return write();
  }

  Future<void> rememberStore(StoreRef store, GeoPoint at) {
    _lastStore = RememberedStore(store, at);
    return write();
  }

  Future<void> forgetStore() {
    _lastStore = null;
    return write();
  }

  @protected
  Future<void> write() async {
    final last = _lastStore;
    try {
      await file.parent.create(recursive: true);
      await file.writeAsString(
        jsonEncode({
          'allowUploads': _allowUploads,
          'autoVerify': _autoVerify,
          'debugging': _debugging,
          'batchHintSeen': _batchHintSeen,
          'distanceUnit': ?_distanceUnit?.name,
          if (last != null)
            'lastStore': {
              'store': last.store.toJson(),
              'latitude': last.at.latitude,
              'longitude': last.at.longitude,
            },
        }),
        flush: true,
      );
    } on FileSystemException {
      // The choices still hold until the app is closed.
    }
  }
}
