import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/queued_capture.dart';
import '../models/store.dart';
import '../utils/upload_photo.dart';
import 'api_client.dart';
import 'inflation_api.dart';

/// Captures waiting to reach the server, one JSON file (and optional photo) per
/// capture. An item is removed only after the server confirms it, and every
/// retry reuses its `clientCaptureId`.
class CaptureQueue extends ChangeNotifier {
  CaptureQueue({
    required this.directory,
    required InflationApi api,
    DateTime Function()? clock,
  }) : _api = api,
       _clock = clock ?? DateTime.now;

  /// Statuses that will not change by sending the same request again.
  static const Set<int> _refusals = {400, 403, 409, 413, 415, 422};

  /// Statuses that would fail every other item too.
  static const Set<int> _stopsAll = {0, 401, 426, 429};

  final Directory directory;
  final InflationApi _api;
  final DateTime Function() _clock;

  final Map<String, QueuedCapture> _items = {};
  final Set<String> _held = {};
  Future<void>? _flushing;
  bool _flushAgain = false;
  bool _ignoreBackoff = false;
  final Set<String> _uploading = {};

  /// How many captures are on their way at once. The link is slow to start
  /// and the server reads while the next arrives, so a few at a time are
  /// quicker than one by one (decided 2026-12-21).
  static const int parallelUploads = 3;

  /// Store creation is one at a time: every capture of a new shop would
  /// otherwise ask the server to create it at the same moment.
  Future<void> _storeLock = Future.value();
  int _uploadedCount = 0;
  int _unreadableCount = 0;

  /// Oldest first.
  List<QueuedCapture> get items =>
      _items.values.toList()
        ..sort((a, b) => a.observedAt.compareTo(b.observedAt));

  QueuedCapture? item(String clientCaptureId) => _items[clientCaptureId];

  bool isUploading(String clientCaptureId) =>
      _uploading.contains(clientCaptureId);

  /// Rises with each confirmed upload, so screens know to reload.
  int get uploadedCount => _uploadedCount;

  /// Saved files that could not be read. They are left on disk.
  int get unreadableCount => _unreadableCount;

  File _file(String name) => File('${directory.path}/$name');

  /// The server deletes a photo once it has read it, so the phone keeps its
  /// own copy to show on Verify.
  static const Duration _keptFor = Duration(days: 7);

  Directory get _kept => Directory('${directory.path}/kept');

  File _keptFile(String clientCaptureId) => File(
    '${_kept.path}/${clientCaptureId.replaceAll(RegExp(r'[^\w-]'), '')}.jpg',
  );

  /// A tag cut from the photo of several, so that only the tag is shown.
  File _tagFile(String clientCaptureId) => File(
    '${_kept.path}/${clientCaptureId.replaceAll(RegExp(r'[^\w-]'), '')}-tag.jpg',
  );

  /// This phone's copy of a capture's photo, or null when it has none. For a
  /// tag of a photo of several, the tag alone once it has been cut out.
  File? keptPhoto(String clientCaptureId) {
    final tag = _tagFile(clientCaptureId);
    if (tag.existsSync()) return tag;
    return keptSource(clientCaptureId);
  }

  bool hasTag(String clientCaptureId) => _tagFile(clientCaptureId).existsSync();

  /// The whole photo a capture was sent in, never the cut-out tag.
  File? keptSource(String clientCaptureId) {
    final item = _items[clientCaptureId];
    final queued = item?.photoFileName;
    if (queued != null && _file(queued).existsSync()) return _file(queued);
    final kept = _keptFile(clientCaptureId);
    return kept.existsSync() ? kept : null;
  }

  /// Keeps a picture for a capture this phone did not queue, such as a tag cut
  /// from a shelf photo.
  Future<void> keepPhoto(String clientCaptureId, List<int> bytes) async {
    await _kept.create(recursive: true);
    await _keptFile(clientCaptureId).writeAsBytes(bytes);
  }

  /// The picture of one tag, cut from the photo it was in; shown instead of
  /// the whole photo.
  Future<void> keepTag(String clientCaptureId, List<int> bytes) async {
    await _kept.create(recursive: true);
    await _tagFile(clientCaptureId).writeAsBytes(bytes);
  }

  /// The price was verified, discarded or recorded: the copy goes.
  void forgetPhoto(String clientCaptureId) {
    final kept = _keptFile(clientCaptureId);
    final tag = _tagFile(clientCaptureId);
    try {
      if (tag.existsSync()) tag.deleteSync();
      if (kept.existsSync()) kept.deleteSync();
    } on FileSystemException {
      // Deleted with the other old copies at a later start.
    }
  }

  Future<void> load() async {
    await directory.create(recursive: true);
    _items.clear();
    _unreadableCount = 0;
    await for (final entity in directory.list()) {
      if (entity is! File || !entity.path.endsWith('.json')) continue;
      try {
        final item = QueuedCapture.fromJson(
          jsonDecode(await entity.readAsString()) as Map<String, dynamic>,
        );
        _items[item.clientCaptureId] = item;
      } catch (_) {
        _unreadableCount++;
      }
    }
    await _dropOldPhotos();
    notifyListeners();
  }

  /// A copy nobody came back for, such as one verified on another day with
  /// the list never reaching it.
  Future<void> _dropOldPhotos() async {
    try {
      if (!await _kept.exists()) return;
      final before = _clock().subtract(_keptFor);
      await for (final entity in _kept.list()) {
        if (entity is File && (await entity.lastModified()).isBefore(before)) {
          await entity.delete();
        }
      }
    } on FileSystemException {
      // Tried again with the next send.
    }
  }

  /// Written to a temporary file first, so a killed app never leaves half a
  /// record.
  Future<void> _save(QueuedCapture item) async {
    final temporary = _file('${item.clientCaptureId}.tmp');
    await temporary.writeAsString(jsonEncode(item.toJson()), flush: true);
    await temporary.rename(_file('${item.clientCaptureId}.json').path);
    _items[item.clientCaptureId] = item;
    notifyListeners();
  }

  Future<void> _remove(QueuedCapture item) async {
    final record = _file('${item.clientCaptureId}.json');
    if (await record.exists()) await record.delete();
    final photo = item.photoFileName;
    if (photo != null && await _file(photo).exists()) {
      await _file(photo).delete();
    }
    _items.remove(item.clientCaptureId);
    notifyListeners();
  }

  /// Saves a capture. It is safe on disk when this returns. Call [flush] to
  /// send it.
  Future<QueuedCapture> enqueue({
    required StoreRef store,
    required DateTime observedAt,
    int? utcOffsetMinutes,
    required CaptureFields fields,
    File? photo,
  }) async {
    final id = const Uuid().v4();
    await directory.create(recursive: true);
    String? photoFileName;
    if (photo != null) {
      photoFileName = '$id.jpg';
      final copy = await photo.copy(_file(photoFileName).path);
      // The scan has used the full photo; the upload need not be larger.
      await capFile(copy);
    }
    final item = QueuedCapture(
      clientCaptureId: id,
      store: store,
      observedAt: observedAt.toUtc(),
      utcOffsetMinutes:
          utcOffsetMinutes ?? observedAt.toLocal().timeZoneOffset.inMinutes,
      fields: fields,
      photoFileName: photoFileName,
    );
    await _save(item);
    return item;
  }

  /// Keeps a capture from being sent while the user is editing it.
  void hold(String clientCaptureId) => _held.add(clientCaptureId);

  void release(String clientCaptureId) => _held.remove(clientCaptureId);

  /// Replaces the entered fields of a capture the server has not taken, and
  /// puts it back in line. False when it has already been sent or is on its way.
  Future<bool> edit(String clientCaptureId, CaptureFields fields) async {
    final item = _items[clientCaptureId];
    if (item == null || isUploading(clientCaptureId)) return false;
    await _save(
      item.copyWith(
        fields: fields,
        state: QueueState.waiting,
        attempts: 0,
        lastError: () => null,
        nextAttemptAt: () => null,
      ),
    );
    return true;
  }

  Future<void> retry(String clientCaptureId) async {
    final item = _items[clientCaptureId];
    if (item == null || isUploading(clientCaptureId)) return;
    await edit(clientCaptureId, item.fields);
    await flush(ignoreBackoff: true);
  }

  Future<void> delete(String clientCaptureId) async {
    final item = _items[clientCaptureId];
    if (item == null || isUploading(clientCaptureId)) return;
    await _remove(item);
    forgetPhoto(clientCaptureId);
  }

  bool _paused = false;

  /// Runs [action] with nothing being sent, then drops every waiting capture.
  /// Nothing is dropped when [action] fails.
  Future<void> discardAllAfter(Future<void> Function() action) async {
    _paused = true;
    try {
      await _flushing;
      await action();
      for (final item in items) {
        await _remove(item);
      }
      if (_kept.existsSync()) _kept.deleteSync(recursive: true);
    } finally {
      _paused = false;
    }
  }

  /// Sends what is due. Only one pass runs at a time; a call during a pass
  /// asks for another one after it.
  Future<void> flush({bool ignoreBackoff = false}) {
    if (_paused) return Future.value();
    _ignoreBackoff = _ignoreBackoff || ignoreBackoff;
    final running = _flushing;
    if (running != null) {
      _flushAgain = true;
      return running;
    }
    return _flushing = _dropOldPhotos()
        .then((_) => _drain())
        .whenComplete(() => _flushing = null);
  }

  Future<void> _drain() async {
    do {
      _flushAgain = false;
      final everything = _ignoreBackoff;
      _ignoreBackoff = false;
      final now = _clock();
      final due = [
        for (final next in items)
          if (_isDue(next, now, everything)) next.clientCaptureId,
      ];
      var cursor = 0;
      var stopped = false;
      // Each lane takes the next waiting capture. One that says the rest
      // should wait (offline, signed out, limited) ends every lane after the
      // sends already under way.
      Future<void> lane() async {
        while (!stopped && !_paused && cursor < due.length) {
          final item = _items[due[cursor++]];
          if (item == null ||
              item.state != QueueState.waiting ||
              _held.contains(item.clientCaptureId)) {
            continue;
          }
          if (!await _send(item)) stopped = true;
        }
      }

      await Future.wait([for (var i = 0; i < parallelUploads; i++) lane()]);
    } while (_flushAgain);
  }

  bool _isDue(QueuedCapture item, DateTime now, bool everything) {
    if (item.state != QueueState.waiting) return false;
    if (_held.contains(item.clientCaptureId)) return false;
    final due = item.nextAttemptAt;
    return everything || due == null || !due.isAfter(now);
  }

  /// Runs [job] after the one before it.
  Future<T> _oneAtATime<T>(Future<T> Function() job) {
    final result = _storeLock.then((_) => job());
    _storeLock = result.then((_) {}, onError: (_) {});
    return result;
  }

  /// False when the rest of the queue should wait.
  Future<bool> _send(QueuedCapture original) async {
    var item = original;
    _uploading.add(item.clientCaptureId);
    notifyListeners();
    try {
      final draft = item.store.draft;
      if (item.store.storeId == null && draft != null) {
        // Safe to repeat: the server returns a same-named store close by.
        final store = await _oneAtATime(() => _api.createStore(draft));
        item = item.copyWith(store: StoreRef.fromStore(store));
        await _save(item);
      }
      final photoName = item.photoFileName;
      final photo = photoName == null ? null : _file(photoName);
      if (photo != null && !await photo.exists()) {
        await _fail(item, l10n.netPhotoMissing);
        return true;
      }
      await _api.uploadCapture(item, photo);
      if (photo != null) {
        await _kept.create(recursive: true);
        await photo.rename(_keptFile(item.clientCaptureId).path);
      }
      _uploadedCount++;
      await _remove(item);
      return true;
    } on ApiException catch (e) {
      if (_refusals.contains(e.status)) {
        await _fail(item, e.message);
        return true;
      }
      await _postpone(item, e.message);
      return !_stopsAll.contains(e.status);
    } catch (_) {
      await _postpone(item, l10n.netUploadFailed);
      return true;
    } finally {
      _uploading.remove(item.clientCaptureId);
      notifyListeners();
    }
  }

  Future<void> _fail(QueuedCapture item, String message) => _save(
    item.copyWith(
      state: QueueState.failed,
      attempts: item.attempts + 1,
      lastError: () => message,
      nextAttemptAt: () => null,
    ),
  );

  Future<void> _postpone(QueuedCapture item, String message) {
    final attempts = item.attempts + 1;
    final seconds = min(15 * 60, 5 * pow(2, min(attempts, 10)).toInt());
    return _save(
      item.copyWith(
        attempts: attempts,
        lastError: () => message,
        nextAttemptAt: () => _clock().toUtc().add(Duration(seconds: seconds)),
      ),
    );
  }
}
