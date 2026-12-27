import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/queued_capture.dart';
import '../routing/app_router.dart';
import '../services/auto_saved.dart';
import '../services/capture_queue.dart';
import '../services/waiting_captures.dart';
import '../theme/app_theme.dart';
import '../utils/batch_review.dart';
import '../utils/gtin.dart';
import '../utils/formatters.dart';
import '../widgets/accept_all.dart';
import '../widgets/action_row.dart';
import '../widgets/discard.dart';
import '../widgets/state_views.dart';

/// What waits to be verified after a batch: the clean ones in one tap, the
/// rest one by one.
class BatchReviewScreen extends StatefulWidget {
  const BatchReviewScreen({super.key});

  @override
  State<BatchReviewScreen> createState() => _BatchReviewScreenState();
}

class _BatchReviewScreenState extends State<BatchReviewScreen> {
  Timer? _poll;
  int _polls = 0;
  bool _verifying = false;
  String? _error;

  /// Looks in a row that brought nothing new.
  int _quiet = 0;

  late final CaptureQueue _queue = context.read<CaptureQueue>();
  late int _uploaded = _queue.uploadedCount;

  /// A photo that has just been sent is asked about at once, so that its
  /// placeholder does not drop out until the next look.
  void _onQueue() {
    if (_queue.uploadedCount == _uploaded) return;
    _uploaded = _queue.uploadedCount;
    unawaited(_refresh());
  }

  @override
  void initState() {
    super.initState();
    _uploaded = _queue.uploadedCount;
    _queue.addListener(_onQueue);
    unawaited(_refresh());
    // The server reads in the background; look again for a while.
    _poll = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (++_polls >= 30) timer.cancel();
      unawaited(_refresh());
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    _queue.removeListener(_onQueue);
    super.dispose();
  }

  Future<void> _refresh() async {
    final saved = context.read<AutoSaved>();
    // Waiting first: it gives each tag of a photo its copy before one goes.
    final waiting = context.read<WaitingCaptures>();
    await waiting.refresh();
    if (!mounted) return;
    final before = saved.saved;
    await saved.refresh(waiting.items);
    if (!mounted) return;
    _quiet = saved.saved == before ? _quiet + 1 : 0;
    _announce(saved);
  }

  /// Says what was recorded by itself: it happens too fast to be seen. Once
  /// every photo is answered, or when no more seems to be coming.
  void _announce(AutoSaved saved) {
    final sending = context.read<CaptureQueue>().items.any(
      (i) => i.state == QueueState.waiting,
    );
    if (!saved.settled && (sending || _quiet < 5)) return;
    // Not over another screen: it is said on the next look here.
    if (ModalRoute.of(context)?.isCurrent == false || !saved.announce()) return;
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _summary(saved, context.read<WaitingCaptures>().items),
            key: const Key('autoToast'),
          ),
          behavior: SnackBarBehavior.floating,
          showCloseIcon: true,
        ),
      );
  }

  String _summary(AutoSaved saved, List<Capture> waiting) {
    final toLook = waiting.where(saved.isOfSession).length;
    return [
      context.l10n.checkSavedCount(saved.saved),
      if (toLook > 0) context.l10n.checkSummaryNeedLook(toLook),
    ].join(', ');
  }

  Future<void> _pull() async {
    unawaited(context.read<CaptureQueue>().flush(ignoreBackoff: true));
    await _refresh();
  }

  Future<void> _verify(List<Capture> captures) =>
      _sending(() => verifyCaptures(context, captures));

  Future<void> _acceptAll() => _sending(() async {
    final waiting = context.read<WaitingCaptures>().items;
    return (await acceptAll(context, waiting))?.failed ?? const [];
  });

  /// One that fails stays in the list, and is named.
  Future<void> _sending(
    Future<List<String>> Function() send, {
    bool dismissing = false,
  }) async {
    setState(() {
      _verifying = true;
      _error = null;
    });
    final failed = await send();
    if (!mounted) return;
    setState(() {
      _verifying = false;
      _error = failed.isEmpty
          ? null
          : dismissing
          ? l10n.checkDismissFailed(failed.join('\n'))
          : l10n.checkVerifyFailedRetry(failed.join('\n'));
    });
  }

  /// Discards every price in one list, after asking.
  Future<void> _dismissAll(List<Capture> captures) async {
    final sure = await showConfirmDialog(
      context,
      title: context.l10n.checkDismissTitle(captures.length),
      message: context.l10n.checkDismissMessage,
      dismissLabel: context.l10n.commonKeep,
      confirmLabel: context.l10n.checkDismissAll,
      destructive: true,
    );
    if (sure != true || !mounted) return;
    await _sending(() => discardCaptures(context, captures), dismissing: true);
  }

  Future<void> _open(Capture capture, {bool onlyAmber = false}) async {
    await context.push<Object>(
      onlyAmber
          ? '${AppRoutes.fix(capture.captureId)}?amber=1'
          : AppRoutes.fix(capture.captureId),
    );
    if (mounted) await _refresh();
  }

  Widget _row(
    Capture capture, {
    required bool clean,
    bool discrepancy = false,
  }) {
    final price = capture.price == null
        ? context.l10n.checkNoPrice
        : '${formatAmount(capture.price!, capture.currencyCode)} '
              '${capture.currencyCode ?? ''}';
    return Card(
      key: ValueKey('review-${capture.captureId}'),
      margin: const EdgeInsets.only(bottom: AppTheme.space2),
      child: ListTile(
        leading: _thumbnail(
          capture.clientCaptureId,
          none: Icons.receipt_long_outlined,
        ),
        title: Text(capture.name ?? context.l10n.listUnnamedItem),
        subtitle: Text(
          [
            price,
            if (needsProductBarcode(capture))
              context.l10n.checkNeedsBarcode
            else if (barcodesDiffer(
              capture.scannedBarcode,
              capture.productBarcode,
            ))
              context.l10n.checkBarcodesDiffer
            else if (discrepancy)
              context.l10n.checkNeedsDiscrepancy
            else if (!clean)
              // Say why: the same flags that put it in this list.
              if (lookReason(capture).isEmpty)
                context.l10n.checkNeedsLook
              else
                lookReason(capture),
          ].join(' · '),
        ),
        trailing: clean
            ? FilledButton.tonal(
                style: AppTheme.compactButton,
                onPressed: _verifying ? null : () => _verify([capture]),
                child: Text(context.l10n.commonVerify),
              )
            : const Icon(Icons.chevron_right),
        onTap: () => _open(capture),
      ),
    );
  }

  /// The photo's thumbnail, or [none] for a capture without one.
  Widget _thumbnail(String clientCaptureId, {required IconData none}) {
    final photo = _queue.keptPhoto(clientCaptureId);
    return SizedBox(
      width: 48,
      height: 48,
      child: photo == null
          ? Icon(none)
          : Image.file(
              photo,
              fit: BoxFit.cover,
              cacheWidth: 96,
              errorBuilder: (_, _, _) => const Icon(Icons.image_outlined),
            ),
    );
  }

  /// Stands for a photo whose price cannot be checked yet.
  Widget _placeholder(
    String clientCaptureId,
    DateTime takenAt, {
    required bool sent,
  }) => Card(
    key: ValueKey('processing-$clientCaptureId'),
    margin: const EdgeInsets.only(bottom: AppTheme.space2),
    child: ListTile(
      leading: _thumbnail(clientCaptureId, none: Icons.photo_camera_outlined),
      title: Text(
        context.l10n.checkPhotoTaken(
          TimeOfDay.fromDateTime(takenAt.toLocal()).format(context),
        ),
      ),
      subtitle: Text(
        sent
            ? context.l10n.checkPhotoProcessing
            : context.l10n.checkPhotoSending,
      ),
      trailing: const SizedBox.square(
        dimension: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final (:clean, :discrepancy, :amber) = splitForReview(
      context.watch<WaitingCaptures>().items,
    );
    final unsent = context
        .watch<CaptureQueue>()
        .items
        .where((i) => i.state == QueueState.waiting)
        .toList();
    final queued = unsent.length;
    // One just sent can still be in the queue: it is shown once.
    final unsentIds = {for (final i in unsent) i.clientCaptureId};
    final reading = [
      for (final c in context.watch<WaitingCaptures>().processing)
        if (!unsentIds.contains(c.clientCaptureId)) c,
    ];
    final processing = queued + reading.length;
    final theme = Theme.of(context);
    final auto = context.watch<AutoSaved>();
    final allDone =
        auto.saved > 0 &&
        auto.settled &&
        processing == 0 &&
        clean.isEmpty &&
        discrepancy.isEmpty &&
        amber.isEmpty;
    // A problem list has "Dismiss all", which discards everything in it.
    Widget heading(String text, {List<Capture>? dismiss, String? key}) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppTheme.space2),
          child: Row(
            children: [
              Expanded(child: Text(text, style: theme.textTheme.titleMedium)),
              if (dismiss != null)
                TextButton(
                  key: key == null ? null : Key(key),
                  style: discardStyle(context),
                  onPressed: _verifying ? null : () => _dismissAll(dismiss),
                  child: Text(context.l10n.checkDismissAll),
                ),
            ],
          ),
        );
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.checkTitle)),
      body: RefreshIndicator(
        onRefresh: _pull,
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.space4),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            if (auto.saved > 0 && !allDone)
              Text(
                _summary(auto, context.watch<WaitingCaptures>().items),
                key: const Key('autoSummary'),
                style: theme.textTheme.titleMedium,
              ),
            if (queued > 0) Text(context.l10n.checkStillSending(queued)),
            if (_error != null) InlineAlert(message: _error!),
            if (allDone) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppTheme.space4),
                child: Text(
                  context.l10n.checkAllDone(
                    context.l10n.checkSavedCount(auto.saved),
                  ),
                  key: const Key('allDone'),
                  style: theme.textTheme.titleMedium,
                ),
              ),
              FilledButton(
                key: const Key('backToScan'),
                onPressed: () => context.go(AppRoutes.capture),
                child: Text(context.l10n.checkBackToScan),
              ),
            ] else if (clean.isEmpty &&
                discrepancy.isEmpty &&
                amber.isEmpty &&
                processing == 0)
              Padding(
                padding: const EdgeInsets.only(top: AppTheme.space4),
                child: Text(context.l10n.checkNothing),
              ),
            if (amber.isNotEmpty) ...[
              heading(
                context.l10n.checkNeedHeading(amber.length),
                dismiss: amber,
                key: 'dismissAmber',
              ),
              for (final capture in amber) _row(capture, clean: false),
            ],
            if (discrepancy.isNotEmpty) ...[
              heading(
                context.l10n.checkDiscrepancyHeading(discrepancy.length),
                dismiss: discrepancy,
                key: 'dismissDiscrepancy',
              ),
              for (final capture in discrepancy)
                _row(capture, clean: false, discrepancy: true),
            ],
            if (clean.isNotEmpty) ...[
              heading(context.l10n.checkReadyHeading(clean.length)),
              for (final capture in clean) _row(capture, clean: true),
            ],
            if (processing > 0) ...[
              heading(context.l10n.checkProcessingHeading(processing)),
              for (final item in unsent.reversed)
                _placeholder(
                  item.clientCaptureId,
                  item.observedAt,
                  sent: false,
                ),
              for (final capture in reading)
                _placeholder(
                  capture.clientCaptureId,
                  capture.observedAt,
                  sent: true,
                ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: clean.isEmpty && amber.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.space4),
                child: ActionRow(
                  dismiss: amber.isEmpty
                      ? null
                      : OutlinedButton(
                          key: const Key('reviewAmber'),
                          onPressed: () => _open(amber.first, onlyAmber: true),
                          child: Text(context.l10n.checkLookAt(amber.length)),
                        ),
                  // Nothing in the Ready queue: nothing to accept, so no button.
                  confirm: clean.isEmpty
                      ? null
                      : FilledButton(
                          key: const Key('verifyAll'),
                          onPressed: _verifying ? null : _acceptAll,
                          child: Text(
                            context.l10n.checkAcceptAllCount(clean.length),
                          ),
                        ),
                ),
              ),
            ),
    );
  }
}
