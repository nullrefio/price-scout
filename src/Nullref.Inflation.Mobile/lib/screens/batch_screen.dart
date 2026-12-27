import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../features/code_lookup/service/code_lookup_service.dart';
import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/store.dart';
import '../routing/app_router.dart';
import '../services/batch_camera.dart';
import '../services/camera_service.dart';
import '../services/auto_saved.dart';
import '../services/capture_queue.dart';
import '../services/device_prefs.dart';
import '../services/label_reader.dart';
import '../theme/app_theme.dart';
import '../utils/barcode_detection.dart';
import '../utils/gtin.dart';
import '../widgets/hint_card.dart';
import '../widgets/state_views.dart';

/// Shot after shot in one store: each photo goes straight into the upload
/// queue, and everything is checked afterwards.
class BatchScreen extends StatefulWidget {
  const BatchScreen({
    super.key,
    required this.store,
    this.clock = DateTime.now,
    this.openGallery = false,
  });

  /// Whether to go to the gallery straight away.
  final bool openGallery;

  final StoreRef store;
  final DateTime Function() clock;

  @override
  State<BatchScreen> createState() => _BatchScreenState();
}

class _Shot {
  _Shot(this.photo, {this.fromGallery = false, this.utcOffsetMinutes});

  final File photo;
  final bool fromGallery;

  /// The zone a gallery picture names; null for the phone's own.
  final int? utcOffsetMinutes;

  /// Set once the shot is in the queue.
  String? id;

  /// The setting as it stood when the photo was taken.
  bool autoVerify = false;
}

class _BatchScreenState extends State<BatchScreen> with WidgetsBindingObserver {
  late final BatchCamera _camera = context.read<CameraService>().batchCamera();
  late final CaptureQueue _queue;

  bool _ready = false;
  String? _error;
  bool _shooting = false;

  /// Done was pressed and the last shots are still being read and saved. That
  /// can take seconds, so the button shows it and a second press is ignored.
  bool _finishing = false;

  /// How many shots have been read and queued, for "3 / 10" on Done.
  int _processed = 0;

  final List<_Shot> _shots = [];

  /// Shots are read and saved one at a time, so memory stays flat.
  Future<void> _saving = Future.value();

  @override
  void initState() {
    super.initState();
    // Read now: leaving with nothing shot must not look it up in dispose.
    _queue = context.read<CaptureQueue>();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_open());
    if (widget.openGallery) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => unawaited(_fromGallery()),
      );
    }
  }

  /// A picture already on the phone, counted like one just taken but keeping
  /// its own time.
  Future<void> _fromGallery() async {
    final prefs = context.read<DevicePrefs>();
    if (!prefs.allowUploads) return;
    final List<PickedPhoto?> picked;
    try {
      picked = await context.read<CameraService>().pickPhotos();
    } catch (_) {
      _say(l10n.camGalleryFailed);
      return;
    }
    if (!mounted || picked.isEmpty) return;
    final photo = picked.first;
    if (photo == null) {
      _say(l10n.camNotAPicture);
      return;
    }
    _add(
      _Shot(
        photo.file,
        fromGallery: true,
        utcOffsetMinutes: photo.utcOffsetMinutes,
      ),
      photo.takenAt ?? widget.clock(),
    );
  }

  Future<void> _open() async {
    try {
      await _camera.open();
      if (mounted) setState(() => _ready = true);
    } catch (_) {
      if (mounted) {
        setState(() => _error = l10n.camCameraUnavailable);
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      setState(() => _ready = false);
      unawaited(_camera.close());
    } else if (state == AppLifecycleState.resumed && !_ready) {
      unawaited(_open());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_camera.close());
    // However the screen is left, what was shot is sent.
    final queue = _queue;
    unawaited(_saving.then((_) => _send(queue, _shots.lastOrNull)));
    super.dispose();
  }

  /// Lets a shot go. The newest is held back so that it can still be undone.
  static void _send(CaptureQueue queue, _Shot? shot) {
    final id = shot?.id;
    if (id == null) return;
    queue.release(id);
    unawaited(queue.flush());
  }

  Future<void> _shoot() async {
    if (_shooting || !_ready) return;
    setState(() => _shooting = true);
    try {
      final shot = _Shot(await _camera.shoot());
      final at = widget.clock();
      unawaited(HapticFeedback.mediumImpact());
      if (!mounted) return;
      _add(shot, at);
    } catch (_) {
      _say(l10n.camPhotoFailed);
    } finally {
      if (mounted) setState(() => _shooting = false);
    }
  }

  Future<void> _save(
    _Shot shot,
    DateTime at,
    StoreRef store,
    LabelReader reader,
    CameraService camera,
    CodeLookupService? codes,
  ) async {
    final scan = await reader.read(shot.photo);
    final package = scan.packageCode;
    final productBarcode = package != null && isProductCode(package)
        ? package
        : null;
    try {
      final saved = await _queue.enqueue(
        store: store,
        observedAt: at,
        utcOffsetMinutes: shot.utcOffsetMinutes,
        fields: CaptureFields(
          scannedBarcode: scan.shelfCode,
          productBarcode: productBarcode,
          detectedBarcodes: detectedJson(scan.detected),
          uploadMode: shot.fromGallery ? 'upload' : 'batch',
          autoVerify: shot.autoVerify,
        ),
        photo: shot.photo,
      );
      _queue.hold(saved.clientCaptureId);
      shot.id = saved.clientCaptureId;
      // With the package's own barcode there is nothing to look up. It takes
      // its copy of the photo before it first waits.
      if (productBarcode == null) {
        unawaited(
          codes?.lookUp(
            photo: shot.photo,
            store: store,
            clientCaptureId: saved.clientCaptureId,
          ),
        );
      }
      // The queue has its own copy. The last one is the thumbnail.
      if (shot != _shots.lastOrNull) await camera.discardPhoto(shot.photo);
    } on FileSystemException {
      _shots.remove(shot);
      _say(l10n.camSaveFailed);
      // Gone from the count of shots, so not counted as one that was read.
      _processed--;
    }
    _processed++;
    if (mounted) setState(() {});
  }

  /// Puts a shot in line to be read and saved.
  void _add(_Shot shot, DateTime at) {
    final previous = _shots.lastOrNull;
    shot.autoVerify = context.read<DevicePrefs>().autoVerify;
    setState(() => _shots.add(shot));
    final reader = context.read<LabelReader>();
    final camera = context.read<CameraService>();
    final codes = context.read<CodeLookupService?>();
    final store = widget.store;
    _saving = _saving.then((_) async {
      _send(_queue, previous);
      await _save(shot, at, store, reader, camera, codes);
    });
  }

  Future<void> _undo() async {
    await _saving;
    final shot = _shots.lastOrNull;
    final id = shot?.id;
    if (shot == null || id == null) return;
    // Only the newest is still held back; earlier ones may have gone.
    if (_queue.item(id) == null) {
      _say(l10n.camAlreadySent);
      return;
    }
    await _queue.delete(id);
    _queue.release(id);
    if (mounted) {
      setState(() {
        _shots.remove(shot);
        _processed--;
      });
    }
  }

  Future<void> _finish() async {
    if (_finishing) return;
    setState(() => _finishing = true);
    await _saving;
    _send(_queue, _shots.lastOrNull);
    if (!mounted) return;
    if (_shots.isEmpty) {
      setState(() => _finishing = false);
      context.pop();
    } else {
      context.read<AutoSaved>().start([
        for (final shot in _shots)
          if (shot.autoVerify) ?shot.id,
      ]);
      context.pushReplacement(AppRoutes.batchReview);
    }
  }

  void _say(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Narrow sides, so that three buttons fit a phone's width.
  static const ButtonStyle _barButton = ButtonStyle(
    minimumSize: WidgetStatePropertyAll(Size(0, AppTheme.touchMin)),
    padding: WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: AppTheme.space2),
    ),
  );

  /// How a batch goes, until the person says they know.
  Widget _hint() => Padding(
    padding: const EdgeInsets.fromLTRB(
      AppTheme.space4,
      0,
      AppTheme.space4,
      AppTheme.space3,
    ),
    child: HintCard(
      key: const Key('batchHint'),
      lines: [
        context.l10n.camHintPoint,
        context.l10n.camHintShelf,
        context.l10n.camHintDone,
      ],
      onDismiss: () =>
          unawaited(context.read<DevicePrefs>().dismissBatchHint()),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final last = _shots.lastOrNull;
    final hintSeen = context.watch<DevicePrefs>().batchHintSeen;
    final landscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;
    final picture = _error != null
        ? ErrorView(message: _error!)
        : !_ready
        ? const Center(child: CircularProgressIndicator())
        : _camera.preview(onTap: _ready && !_shooting ? _shoot : null);
    final controls = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (last != null) ...[
              SizedBox(
                width: 56,
                height: 56,
                child: !last.photo.existsSync()
                    ? null
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          last.photo,
                          key: ValueKey(last.photo.path),
                          fit: BoxFit.cover,
                          cacheWidth: 112,
                          errorBuilder: (_, _, _) =>
                              const Icon(Icons.image_outlined),
                        ),
                      ),
              ),
              const SizedBox(width: AppTheme.space3),
            ],
            Expanded(
              child: Text(
                context.l10n.camPhotoCount(_shots.length),
                key: const Key('captured'),
                style: theme.textTheme.titleLarge,
              ),
            ),
            if (context.watch<DevicePrefs>().allowUploads)
              OutlinedButton.icon(
                key: const Key('gallery'),
                onPressed: _fromGallery,
                icon: const Icon(Icons.photo_library_outlined),
                label: Text(context.l10n.camGallery),
              ),
          ],
        ),
        const SizedBox(height: AppTheme.space3),
        // A row to itself: beside the others its label is cut off.
        FilledButton.icon(
          key: const Key('shutter'),
          style: _barButton,
          onPressed: _ready && !_shooting && !_finishing ? _shoot : null,
          icon: const Icon(Icons.document_scanner),
          label: Text(context.l10n.commonTakePhoto, maxLines: 1),
        ),
        const SizedBox(height: AppTheme.space2),
        // Back on the left, on to Verify on the right.
        Row(
          children: [
            Expanded(
              child: TextButton(
                key: const Key('undo'),
                style: _barButton,
                onPressed: last == null || _finishing ? null : _undo,
                child: Text(context.l10n.camUndoLast, maxLines: 1),
              ),
            ),
            const SizedBox(width: AppTheme.space2),
            Expanded(
              child: FilledButton(
                key: const Key('batchDone'),
                style: _barButton,
                // Null while working: greyed out, and no second tap gets in.
                onPressed: _finishing ? null : _finish,
                child: _finishing
                    // How far along: shots read and queued of all shot. Only
                    // digits, so nothing to translate.
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: AppTheme.space2,
                        children: [
                          const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(
                              key: Key('batchWorking'),
                              strokeWidth: 2.5,
                            ),
                          ),
                          Text(
                            '$_processed / ${_shots.length}',
                            key: const Key('batchProgress'),
                            maxLines: 1,
                          ),
                        ],
                      )
                    : Text(context.l10n.commonDone, maxLines: 1),
              ),
            ),
          ],
        ),
      ],
    );
    if (landscape) {
      // The picture takes the whole height on the left; the buttons stand in
      // a column on the right. No app bar, which would cost a strip of height.
      return Scaffold(
        body: Row(
          children: [
            Expanded(child: picture),
            SizedBox(
              width: 300,
              child: SafeArea(
                left: false,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppTheme.space4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const BackButton(),
                          Expanded(
                            child: Text(
                              widget.store.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          if (_ready) _camera.tools(),
                        ],
                      ),
                      if (!hintSeen) _hint(),
                      const SizedBox(height: AppTheme.space3),
                      controls,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.store.name),
        actions: [if (_ready) _camera.tools()],
      ),
      // With large text or a long language the instructions scroll, so that
      // some of the picture is always left.
      body: LayoutBuilder(
        builder: (context, size) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!hintSeen)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: size.maxHeight * 0.7),
                child: SingleChildScrollView(child: _hint()),
              ),
            Expanded(child: picture),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.space4),
          child: controls,
        ),
      ),
    );
  }
}
