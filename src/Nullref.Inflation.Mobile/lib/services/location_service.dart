import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import '../l10n/l10n.dart';

class GeoPoint {
  const GeoPoint(this.latitude, this.longitude);

  final double latitude;
  final double longitude;
}

/// Which settings page, if any, can fix a location failure.
enum LocationFix { none, locationSettings, appSettings }

class LocationException implements Exception {
  const LocationException(this.message, {this.fix = LocationFix.none});

  final String message;
  final LocationFix fix;

  @override
  String toString() => message;
}

/// The device geocoder's guess at an address. Every part may be empty.
class PlaceGuess {
  const PlaceGuess({
    this.city = '',
    this.state = '',
    this.region = '',
    this.countryCode = '',
  });

  final String city;
  final String state;
  final String region;
  final String countryCode;
}

abstract class LocationService {
  /// Throws [LocationException].
  Future<GeoPoint> current();

  /// Null when the device geocoder has no answer.
  Future<PlaceGuess?> describe(GeoPoint point);

  Future<void> openSettings(LocationFix fix);
}

class DeviceLocationService implements LocationService {
  @override
  Future<GeoPoint> current() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw LocationException(
        l10n.netLocationOff,
        fix: LocationFix.locationSettings,
      );
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw LocationException(l10n.netLocationNeeded);
    }
    if (permission == LocationPermission.deniedForever) {
      throw LocationException(
        l10n.netLocationBlocked,
        fix: LocationFix.appSettings,
      );
    }
    // An approximate fix is off by kilometres, far wider than the store search.
    if (await Geolocator.getLocationAccuracy() ==
        LocationAccuracyStatus.reduced) {
      throw LocationException(
        l10n.netLocationApproximate,
        fix: LocationFix.appSettings,
      );
    }
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );
      return GeoPoint(position.latitude, position.longitude);
    } catch (_) {
      // Indoors a fresh fix can fail; a very recent one is still this store.
      final last = await Geolocator.getLastKnownPosition();
      if (last != null &&
          DateTime.now().difference(last.timestamp).inMinutes < 2) {
        return GeoPoint(last.latitude, last.longitude);
      }
      throw LocationException(l10n.netLocationNoFix);
    }
  }

  @override
  Future<PlaceGuess?> describe(GeoPoint point) async {
    try {
      final places = await Geocoding()
          .placemarkFromCoordinates(point.latitude, point.longitude)
          .timeout(const Duration(seconds: 8));
      if (places.isEmpty) return null;
      final place = places.first;
      String first(List<String?> values) =>
          values.firstWhere(
            (v) => v != null && v.isNotEmpty,
            orElse: () => '',
          ) ??
          '';
      return PlaceGuess(
        city: first([
          place.locality,
          place.subLocality,
          place.subAdministrativeArea,
        ]),
        state: place.administrativeArea ?? '',
        region: place.subAdministrativeArea ?? '',
        countryCode: (place.isoCountryCode ?? '').toUpperCase(),
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> openSettings(LocationFix fix) async {
    switch (fix) {
      case LocationFix.locationSettings:
        await Geolocator.openLocationSettings();
      case LocationFix.appSettings:
        await Geolocator.openAppSettings();
      case LocationFix.none:
        break;
    }
  }
}
