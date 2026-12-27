import 'dart:io';

import 'package:flutter/services.dart';

/// Copies [photo] as it is into the phone's pictures, under Pictures/Price
/// Scout. False where that cannot be done, such as below Android 10.
Future<bool> savePhotoToPhone(File photo, String name) async {
  try {
    return await const MethodChannel(
          'inflation/photos',
        ).invokeMethod<bool>('save', {'path': photo.path, 'name': name}) ??
        false;
  } on PlatformException {
    return false;
  } on MissingPluginException {
    return false;
  }
}
