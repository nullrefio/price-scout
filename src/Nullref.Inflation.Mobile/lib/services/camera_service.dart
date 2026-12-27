import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_picker_android/image_picker_android.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';

import '../screens/scanner_screen.dart';
import '../utils/gallery_image.dart';
import 'batch_camera.dart';

/// An image from the gallery, made ready to be used like a camera photo.
class PickedPhoto {
  const PickedPhoto(this.file, {this.takenAt, this.utcOffsetMinutes});

  final File file;

  /// UTC. Null when the image does not say.
  final DateTime? takenAt;

  /// The zone the image names, if it names one.
  final int? utcOffsetMinutes;
}

abstract class CameraService {
  /// A JPEG of the shelf label, or null when cancelled.
  Future<File?> takeLabelPhoto();

  /// The image chosen from the gallery, large enough that small tags stay
  /// readable. Empty when cancelled; a null entry is a file that is not a
  /// readable image.
  Future<List<PickedPhoto?>> pickPhotos();

  /// The barcode digits, scanned in a sheet, or null when left without one.
  /// [title] says which barcode to point at; a [hint] says what for, and the
  /// way out then reads "Skip". [productOnly] refuses a shop's own code.
  Future<String?> scanBarcode(
    BuildContext context, {
    required String title,
    String? hint,
    bool productOnly = false,
  });

  /// Deletes a photo taken by [takeLabelPhoto] once it is no longer needed.
  Future<void> discardPhoto(File photo);

  /// A camera to keep open, for batch mode.
  BatchCamera batchCamera();
}

class DeviceCameraService implements CameraService {
  @override
  BatchCamera batchCamera() => DeviceBatchCamera();

  @override
  Future<File?> takeLabelPhoto() => _pick();

  /// No size limit and no recompression: the tags need every pixel.
  Future<File?> _pick() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.camera,
      requestFullMetadata: false,
    );
    return picked == null ? null : File(picked.path);
  }

  @override
  Future<List<PickedPhoto?>> pickPhotos() async {
    // The system photo picker, which needs no storage permission.
    final platform = ImagePickerPlatform.instance;
    if (platform is ImagePickerAndroid) platform.useAndroidPhotoPicker = true;
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      requestFullMetadata: false,
    );
    return picked == null ? [] : [await _ready(File(picked.path))];
  }

  Future<PickedPhoto?> _ready(File file) async {
    try {
      final image = readGalleryImage(
        await file.readAsBytes(),
        now: DateTime.now(),
      );
      if (image == null) return null;
      var ready = file;
      if (image.jpeg case final jpeg?) {
        ready = File('${file.path}.jpg');
        await ready.writeAsBytes(jpeg, flush: true);
        await discardPhoto(file);
      }
      return PickedPhoto(
        ready,
        takenAt: image.takenAt,
        utcOffsetMinutes: image.utcOffsetMinutes,
      );
    } on FileSystemException {
      return null;
    }
  }

  @override
  Future<void> discardPhoto(File photo) async {
    try {
      if (await photo.exists()) await photo.delete();
    } on FileSystemException {
      // Left in the app's cache, which the system clears.
    }
  }

  @override
  Future<String?> scanBarcode(
    BuildContext context, {
    required String title,
    String? hint,
    bool productOnly = false,
  }) => showBarcodeScanner(
    context,
    title: title,
    hint: hint,
    productOnly: productOnly,
  );
}
