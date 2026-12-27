import 'dart:async';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';

String _hex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ').toUpperCase();

/// A few Bluetooth SIG company ids, for reading manufacturer data.
const _companies = {
  0x0002: 'Intel',
  0x0006: 'Microsoft',
  0x000A: 'Qualcomm (CSR)',
  0x000D: 'Texas Instruments',
  0x000F: 'Broadcom',
  0x004C: 'Apple',
  0x0059: 'Nordic Semiconductor',
  0x0075: 'Samsung',
  0x00E0: 'Google',
  0x02E5: 'Espressif',
  0x038F: 'Xiaomi',
  0x0499: 'Ruuvi',
};

/// Debug-only: lists every Bluetooth LE advertiser in range, strongest first,
/// with all it broadcasts. It only listens; it never connects. A label that does
/// not advertise over Bluetooth LE will not show.
class BleScanner {
  const BleScanner();

  /// Text for one advertiser, with beacon formats flagged.
  static String describe(ScanResult r) {
    final adv = r.advertisementData;
    final name = adv.advName.isNotEmpty
        ? adv.advName
        : r.device.platformName.isNotEmpty
            ? r.device.platformName
            : '(no name)';
    final flags = <String>[];
    final lines = <String>[
      '$name   ${r.rssi} dBm${adv.connectable ? '   connectable' : ''}',
      '  Id: ${r.device.remoteId.str}',
    ];
    if (adv.txPowerLevel != null) lines.add('  TX power: ${adv.txPowerLevel} dBm');
    if (adv.serviceUuids.isNotEmpty) {
      lines.add('  Services: ${adv.serviceUuids.map((g) => g.str).join(', ')}');
    }
    adv.manufacturerData.forEach((company, data) {
      final hex = '0x${company.toRadixString(16).padLeft(4, '0').toUpperCase()}';
      lines.add('  Manufacturer $hex (${_companies[company] ?? 'unknown'}): ${_hex(data)}');
      if (company == 0x004C && data.length >= 23 && data[0] == 0x02 && data[1] == 0x15) {
        final uuid = data
            .sublist(2, 18)
            .map((b) => b.toRadixString(16).padLeft(2, '0'))
            .join();
        flags.add('iBeacon uuid $uuid major ${(data[18] << 8) | data[19]} '
            'minor ${(data[20] << 8) | data[21]} tx ${data[22].toSigned(8)} dBm at 1 m');
      }
      if (data.length >= 22 && data[0] == 0xBE && data[1] == 0xAC) {
        flags.add('AltBeacon id ${_hex(data.sublist(2, 22))}');
      }
    });
    adv.serviceData.forEach((guid, data) {
      lines.add('  Service data ${guid.str}: ${_hex(data)}');
      if (guid.str.toLowerCase().contains('feaa') && data.isNotEmpty) {
        final kind = switch (data[0]) {
          0x00 => 'UID',
          0x10 => 'URL',
          0x20 => 'TLM',
          0x30 => 'EID',
          _ => 'frame ${data[0]}',
        };
        flags.add('Eddystone $kind');
      }
    });
    // Electronic shelf labels have no standard advertisement; this is only a
    // guess from the name, to point at devices worth a closer look.
    final lower = name.toLowerCase();
    if (RegExp(r'\b(esl|shelf|price|label|tag)\b').hasMatch(lower) ||
        lower.contains('hanshow') ||
        lower.contains('pricer') ||
        lower.contains('imagotag') ||
        lower.contains('solum')) {
      flags.add('Name looks like an electronic shelf label (guess)');
    }
    for (final f in flags) {
      lines.add('  >> $f');
    }
    return lines.join('\n');
  }

  /// Scans for [duration] and returns the report. [progress] gets the report so far.
  Future<String> scan(void Function(String) progress,
      {Duration duration = const Duration(seconds: 10)}) async {
    if (!await FlutterBluePlus.isSupported) {
      throw 'This phone has no Bluetooth LE.';
    }
    final state = await FlutterBluePlus.adapterState
        .firstWhere((s) => s != BluetoothAdapterState.unknown)
        .timeout(const Duration(seconds: 3),
            onTimeout: () => BluetoothAdapterState.unknown);
    if (state == BluetoothAdapterState.unauthorized) {
      throw 'Bluetooth permission was denied. Allow "Nearby devices" for the app in the phone settings and try again.';
    }
    if (state != BluetoothAdapterState.on) {
      throw 'Bluetooth is switched off. Turn it on in the phone settings and try again.';
    }
    final seen = <String, ScanResult>{};
    String report() {
      final all = seen.values.toList()..sort((a, b) => b.rssi.compareTo(a.rssi));
      if (all.isEmpty) return 'Nothing yet. Stand near the label.';
      return 'Found ${all.length}\n\n${all.map(describe).join('\n\n')}';
    }

    final sub = FlutterBluePlus.onScanResults.listen((results) {
      for (final r in results) {
        seen[r.device.remoteId.str] = r;
      }
      progress(report());
    });
    try {
      await FlutterBluePlus.startScan(timeout: duration, androidUsesFineLocation: true);
      await FlutterBluePlus.isScanning.where((on) => !on).first;
    } catch (e) {
      throw 'Scan failed: $e';
    } finally {
      await sub.cancel();
      await cancel();
    }
    return seen.isEmpty ? 'Nothing found in ${duration.inSeconds} s.' : report();
  }

  Future<void> cancel() async {
    try {
      await FlutterBluePlus.stopScan();
    } catch (_) {}
  }
}
