import 'package:wifi_scan/wifi_scan.dart';

/// Debug-only: lists the Wi-Fi networks in range. It only lists networks (name,
/// address, signal, band); it cannot read a shelf label. Android allows only a
/// few scans every two minutes, so a second try soon after may show older results.
class WifiScanner {
  const WifiScanner();

  Future<String> scan(void Function(String) progress) async {
    final wifi = WiFiScan.instance;
    final can = await wifi.canStartScan(askPermissions: true);
    switch (can) {
      case CanStartScan.yes:
        break;
      case CanStartScan.notSupported:
        throw 'This phone cannot scan Wi-Fi.';
      case CanStartScan.noLocationPermissionRequired:
      case CanStartScan.noLocationPermissionDenied:
      case CanStartScan.noLocationPermissionUpgradeAccuracy:
        throw 'Location permission is needed to scan Wi-Fi (Android ties it to location). Allow it and try again.';
      case CanStartScan.noLocationServiceDisabled:
        throw 'Location is switched off. Android needs it on to list Wi-Fi networks.';
      case CanStartScan.failed:
        progress('Android would not start a new scan (throttled); showing the last results.');
    }
    progress('Scanning Wi-Fi…');
    final started = can == CanStartScan.yes && await wifi.startScan();
    await Future<void>.delayed(const Duration(seconds: 4));
    final canGet = await wifi.canGetScannedResults(askPermissions: true);
    if (canGet != CanGetScannedResults.yes) {
      throw 'Cannot read the Wi-Fi results: ${canGet.name}.';
    }
    final results = await wifi.getScannedResults()
      ..sort((a, b) => b.level.compareTo(a.level));
    if (results.isEmpty) return 'No Wi-Fi networks found.';
    final out = StringBuffer(
        '${results.length} networks${started ? '' : ' (last scan, not a new one)'}\n');
    for (final r in results) {
      final band = r.frequency >= 5925
          ? '6 GHz'
          : r.frequency >= 4900
              ? '5 GHz'
              : '2.4 GHz';
      out
        ..writeln()
        ..writeln('${r.ssid.isEmpty ? '(hidden)' : r.ssid}   ${r.level} dBm')
        ..writeln('  BSSID: ${r.bssid}')
        ..writeln('  ${r.frequency} MHz ($band)  ${r.standard.name}  ${r.channelWidth?.name ?? ''}')
        ..writeln('  ${r.capabilities}');
    }
    return out.toString().trimRight();
  }
}
