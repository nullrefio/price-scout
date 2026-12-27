import 'package:flutter/services.dart';

/// Debug-only: asks Android which radios and sensors this phone has.
class WirelessReport {
  const WirelessReport();
  static const _channel = MethodChannel('inflation/wireless');

  Future<String> read() async {
    final text = await _channel.invokeMethod<String>('report');
    return text ?? 'No report.';
  }
}
