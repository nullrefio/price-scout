import 'dart:io';

import 'package:flutter/foundation.dart';

import '../models/capture.dart';
import '../utils/upload_photo.dart';
import '../models/constants.dart';
import 'capture_queue.dart';
import 'inflation_api.dart';

/// The captures the server is holding until the contributor verifies or
/// discards them. The one copy of that list on the phone: a screen that deals
/// with a capture removes it here, so no other screen goes on offering it.
class WaitingCaptures extends ChangeNotifier {
  WaitingCaptures(this._api, {CaptureQueue? queue}) : _queue = queue;

  final InflationApi _api;
  final CaptureQueue? _queue;

  List<Capture> _items = const [];

  /// Replies overtaken by a later read or a removal are dropped.
  int _request = 0;

  /// Rises each time a capture is verified or discarded, so lists know to
  /// reload.
  int get removals => _removals;
  int _removals = 0;

  final Set<String> _dealtWith = {};

  /// Verified or discarded since the app started. The server may still be
  /// recording it, which is nothing the person need watch.
  bool wasDealtWith(String captureId) => _dealtWith.contains(captureId);

  /// Newest first.
  List<Capture> get items => _items;

  List<Capture> _processing = const [];

  /// Sent, and the server is still reading them. Newest first.
  List<Capture> get processing => _processing;

  /// Reads the list again from the server, all of it: "Accept all" takes what
  /// is here. What is shown stays when the server cannot be reached.
  Future<void> refresh() async {
    final request = ++_request;
    try {
      final pages = await Future.wait([
        _api.allCaptures(CaptureStatus.awaitingVerification),
        _api.allCaptures(CaptureStatus.needsReview),
        _api.allCaptures(CaptureStatus.pending),
      ]);
      if (request != _request) return;
      final byId = {
        for (final page in pages)
          for (final capture in page)
            if (capture.status.waitsForContributor) capture.captureId: capture,
      };
      await _sharePhotos(byId.values);
      if (request != _request) return;
      _processing = [
        for (final page in pages)
          for (final capture in page)
            if (capture.status == CaptureStatus.pending) capture,
      ]..sort((a, b) => b.observedAt.compareTo(a.observedAt));
      _items = byId.values.toList()
        ..sort((a, b) => b.observedAt.compareTo(a.observedAt));
      notifyListeners();
    } catch (_) {
      // No signal: the next refresh tries again.
    }
  }

  /// Several tags in one photo: each capture cut from it gets the picture, so
  /// that it can be looked at when verifying and outlives the others. A tag
  /// whose place in the photo is known gets only the tag, cut out.
  Future<void> _sharePhotos(Iterable<Capture> captures) async {
    final queue = _queue;
    if (queue == null) return;
    for (final capture in captures) {
      final id = capture.clientCaptureId;
      final of = capture.photoClientCaptureId;
      final box = capture.photoBox;
      final placed = box != null && box.width > 0 && box.height > 0;
      try {
        if (placed && !queue.hasTag(id)) {
          // The first tag has its own photo, the others are cut from the first's.
          final bytes = await queue.keptSource(of ?? id)?.readAsBytes();
          final tag = bytes == null
              ? null
              : await cropTag(bytes, [box.x, box.y, box.width, box.height]);
          if (tag != null) {
            await queue.keepTag(id, tag);
            continue;
          }
        }
        if (of == null || queue.keptPhoto(id) != null) continue;
        final photo = queue.keptSource(of);
        if (photo == null) continue;
        await queue.keepPhoto(id, await photo.readAsBytes());
      } on FileSystemException {
        // Shown without a picture.
      }
    }
  }

  /// The capture has just been verified or discarded.
  void remove(String captureId) {
    _request++;
    _removals++;
    _dealtWith.add(captureId);
    _items = [
      for (final capture in _items)
        if (capture.captureId != captureId) capture,
    ];
    notifyListeners();
  }
}
