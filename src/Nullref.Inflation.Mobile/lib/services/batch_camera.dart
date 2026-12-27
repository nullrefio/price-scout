import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

/// A camera that stays open between shots. Behind an interface so widget tests
/// need no camera.
abstract class BatchCamera {
  /// Throws when the camera cannot be used.
  Future<void> open();

  /// The live picture, once [open] has finished. A tap on it calls [onTap]
  /// (null: the tap does nothing); pinching zooms and never taps.
  Widget preview({VoidCallback? onTap});

  /// The flashlight button and the zoom level, for the strip above the
  /// picture. Empty until [open] has finished.
  Widget tools();

  Future<File> shoot();

  Future<void> close();
}

/// The zoom the camera opens at. Shelf tags are small in the frame, so the
/// picture starts closer in; pinching changes it.
const double startZoom = 1.5;

/// [wanted] limited to what the lens can do (a lens that cannot reach 1.5x gets
/// its own maximum, one that starts above it gets its minimum).
double clampZoom(double wanted, double min, double max) =>
    wanted < min ? min : (wanted > max ? max : wanted);

class DeviceBatchCamera implements BatchCamera {
  CameraController? _controller;
  final ValueNotifier<double> _zoom = ValueNotifier(1);
  final ValueNotifier<bool> _torch = ValueNotifier(false);
  double _min = 1;
  double _max = 1;
  double _pinchStart = 1;

  @override
  Future<void> open() async {
    final cameras = await availableCameras();
    final back = cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );
    // A photo may hold a whole shelf, whose tags need every pixel the sensor
    // gives (decided 2026-12-18: no shrinking). Files are larger, up to the
    // server's 25 MB.
    final controller = CameraController(
      back,
      ResolutionPreset.max,
      enableAudio: false,
    );
    await controller.initialize();
    _controller = controller;
    _min = await controller.getMinZoomLevel();
    _max = await controller.getMaxZoomLevel();
    await _setZoom(startZoom);
  }

  Future<void> _setZoom(double wanted) async {
    final controller = _controller;
    if (controller == null) return;
    final level = clampZoom(wanted, _min, _max);
    _zoom.value = level;
    try {
      await controller.setZoomLevel(level);
    } on CameraException {
      // The picture simply stays at the zoom it had.
    }
  }

  /// The lamp stays on while the camera is open, for the photo too.
  Future<void> _toggleTorch() async {
    final controller = _controller;
    if (controller == null) return;
    final on = !_torch.value;
    try {
      await controller.setFlashMode(on ? FlashMode.torch : FlashMode.off);
      _torch.value = on;
    } on CameraException {
      // No lamp on this camera: the button does nothing.
    }
  }

  @override
  Widget preview({VoidCallback? onTap}) {
    final controller = _controller;
    if (controller == null) return const SizedBox.shrink();
    return GestureDetector(
      key: const Key('batchPreview'),
      onTap: onTap,
      onScaleStart: (_) => _pinchStart = _zoom.value,
      onScaleUpdate: (d) {
        if (d.pointerCount > 1) unawaited(_setZoom(_pinchStart * d.scale));
      },
      child: Center(child: CameraPreview(controller)),
    );
  }

  @override
  Widget tools() {
    if (_controller == null) return const SizedBox.shrink();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ValueListenableBuilder<double>(
          valueListenable: _zoom,
          builder: (_, zoom, _) => Text(
            '${zoom.toStringAsFixed(1)}×',
            key: const Key('zoomLevel'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: _torch,
          builder: (_, on, _) => IconButton(
            key: const Key('torch'),
            onPressed: _toggleTorch,
            isSelected: on,
            icon: const Icon(Icons.flash_off),
            selectedIcon: const Icon(Icons.flash_on, color: Colors.amber),
          ),
        ),
      ],
    );
  }

  @override
  Future<File> shoot() async => File((await _controller!.takePicture()).path);

  @override
  Future<void> close() async {
    final controller = _controller;
    _controller = null;
    _torch.value = false;
    await controller?.dispose();
  }
}
