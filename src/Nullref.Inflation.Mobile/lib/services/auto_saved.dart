import 'package:flutter/foundation.dart';

import '../models/capture.dart';
import '../models/constants.dart';
import 'capture_queue.dart';
import 'inflation_api.dart';

/// The photos of the last session taken with auto verify on, and how many of
/// their prices the server has recorded by itself.
class AutoSaved extends ChangeNotifier {
  AutoSaved(this._api, this._queue);

  final InflationApi _api;
  final CaptureQueue _queue;

  Set<String> _photos = const {};
  final Set<String> _saved = {};
  final Set<String> _answered = {};
  bool _announced = false;

  int get saved => _saved.length;

  /// Whether every one of this session's photos has come back, recorded or
  /// waiting to be checked.
  bool get settled => _answered.containsAll(_photos);

  /// True once a session, for the one message that says what was recorded.
  bool announce() {
    if (_announced || saved == 0) return false;
    return _announced = true;
  }

  /// Notes which photos the server has answered about.
  void _note(Capture capture) => _answered.addAll(
    [
      capture.clientCaptureId,
      capture.photoClientCaptureId,
    ].whereType<String>().where(_photos.contains),
  );

  /// Whether [capture] came from one of this session's photos.
  bool isOfSession(Capture capture) =>
      _photos.contains(capture.clientCaptureId) ||
      _photos.contains(capture.photoClientCaptureId);

  /// A new session: [photos] are the client ids of what was photographed.
  void start(Iterable<String> photos) {
    _photos = photos.toSet();
    _saved.clear();
    _answered.clear();
    _announced = false;
    notifyListeners();
  }

  Future<void> refresh(List<Capture> waiting) async {
    if (_photos.isEmpty) return;
    waiting.forEach(_note);
    try {
      // Newest first, so the session's are on the first pages.
      final accepted = await _api.allCaptures(
        CaptureStatus.accepted,
        whileAny: isOfSession,
      );
      var changed = false;
      for (final capture in accepted) {
        if (capture.verifiedAutomatically &&
            isOfSession(capture) &&
            _saved.add(capture.captureId)) {
          // Recorded: the phone's copy of the photo goes, as after Verify.
          _queue.forgetPhoto(capture.clientCaptureId);
          _note(capture);
          changed = true;
        }
      }
      if (changed) notifyListeners();
    } catch (_) {
      // No signal: the next refresh tries again.
    }
  }
}
