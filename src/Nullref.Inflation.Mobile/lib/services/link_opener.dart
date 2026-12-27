import 'package:flutter/services.dart';

/// Hands an address to the phone's browser. False where that cannot be done.
Future<bool> openLink(String url) async {
  try {
    return await const MethodChannel(
          'inflation/links',
        ).invokeMethod<bool>('open', url) ??
        false;
  } on PlatformException {
    return false;
  } on MissingPluginException {
    return false;
  }
}
