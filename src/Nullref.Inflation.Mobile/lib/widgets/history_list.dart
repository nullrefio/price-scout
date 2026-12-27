import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import '../models/queued_capture.dart';
import '../routing/app_router.dart';
import '../services/api_client.dart';
import '../services/capture_queue.dart';
import '../services/inflation_api.dart';
import '../services/waiting_captures.dart';
import '../theme/app_theme.dart';
import '../utils/batch_review.dart';
import '../utils/formatters.dart';
import 'accept_all.dart';
import 'action_row.dart';
import 'capture_card.dart';
import 'discard.dart';
import 'state_views.dart';
import 'status_chip.dart';

/// What the history shows.
enum HistoryFilter {
  /// What the person has to act on; where each start of the app begins.
  toVerify,
  inProgress,
  problems,
  all;

  String get label => switch (this) {
    toVerify => l10n.historyFilterToCheck,
    inProgress => l10n.historyFilterInProgress,
    problems => l10n.historyFilterProblems,
    all => l10n.historyFilterAll,
  };
}

/// Everything sent, and what is still to be checked or sent.
class HistoryList extends StatefulWidget {
  const HistoryList({super.key, required this.onVerify});

  final Future<void> Function(Capture capture) onVerify;

  @override
  State<HistoryList> createState() => HistoryListState();
}

class HistoryListState extends State<HistoryList> {
  late final CaptureQueue _queue;
  late final WaitingCaptures _waiting;
  int _seenUploads = 0;
  int _seenRemovals = 0;

  HistoryFilter _filter = HistoryFilter.all;
  List<Capture> _beingRead = const [];
  List<Capture> _refused = const [];

  /// Every capture, read only for [HistoryFilter.all], a page at a time.
  final List<Capture> _captures = [];
  int _page = 0;
  bool _hasMore = false;
  bool _loading = false;
  String? _error;

  /// Replies to an earlier filter or reload are dropped.
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _queue = context.read<CaptureQueue>();
    _waiting = context.read<WaitingCaptures>();
    _seenUploads = _queue.uploadedCount;
    _seenRemovals = _waiting.removals;
    _queue.addListener(_onChanged);
    _waiting.addListener(_onChanged);
    unawaited(reload());
  }

  @override
  void dispose() {
    _queue.removeListener(_onChanged);
    _waiting.removeListener(_onChanged);
    super.dispose();
  }

  /// Something reached the server, or was dealt with on another screen.
  void _onChanged() {
    if (_queue.uploadedCount == _seenUploads &&
        _waiting.removals == _seenRemovals) {
      return;
    }
    _seenUploads = _queue.uploadedCount;
    _seenRemovals = _waiting.removals;
    unawaited(reload());
  }

  /// Reads again. What is shown stays until the answer has arrived.
  Future<void> reload() => _load(1);

  /// Reads the next page of everything, when that is what is shown.
  void loadMore() {
    if (_filter == HistoryFilter.all &&
        _hasMore &&
        !_loading &&
        _error == null) {
      unawaited(_load(_page + 1));
    }
  }

  Future<void> _load(int page) async {
    final api = context.read<InflationApi>();
    final request = ++_request;
    final everything = _filter == HistoryFilter.all;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final pages = await Future.wait([
        api.captures(status: CaptureStatus.pending),
        api.captures(status: CaptureStatus.rejected),
        if (everything) api.captures(pageNumber: page),
      ]);
      if (!mounted || request != _request) return;
      // A recorded or refused price needs its photo no longer.
      for (final result in pages) {
        for (final capture in result.items) {
          if (capture.status == CaptureStatus.accepted ||
              capture.status == CaptureStatus.rejected) {
            _queue.forgetPhoto(capture.clientCaptureId);
          }
        }
      }
      setState(() {
        _beingRead = [
          for (final c in pages[0].items)
            if (c.status == CaptureStatus.pending) c,
        ];
        _refused = [
          for (final c in pages[1].items)
            if (c.status == CaptureStatus.rejected) c,
        ];
        if (everything) {
          if (page == 1) _captures.clear();
          _captures.addAll(pages[2].items);
          _page = page;
          _hasMore = pages[2].hasMore;
        }
        _loading = false;
      });
    } catch (e) {
      if (!mounted || request != _request) return;
      setState(() {
        _error = e is ApiException ? e.message : l10n.historyReadFailed;
        _loading = false;
      });
    }
  }

  bool _accepting = false;
  List<String> _failedAccepts = const [];

  Future<void> _acceptAll(List<Capture> held) async {
    setState(() {
      _accepting = true;
      _failedAccepts = const [];
    });
    final done = await acceptAll(context, held);
    if (!mounted) return;
    setState(() {
      _accepting = false;
      _failedAccepts = done?.failed ?? const [];
    });
  }

  void _show(HistoryFilter filter) {
    setState(() {
      _filter = filter;
      _captures.clear();
      _hasMore = false;
    });
    unawaited(reload());
  }

  Future<void> _confirmDelete(QueuedCapture item) async {
    final delete = await showConfirmDialog(
      context,
      title: context.l10n.checkDiscardTitle,
      message: context.l10n.historyDiscardMessage,
      dismissLabel: context.l10n.commonKeep,
      confirmLabel: context.l10n.commonDiscard,
      destructive: true,
    );
    if (delete == true) await _queue.delete(item.clientCaptureId);
  }

  @override
  Widget build(BuildContext context) {
    final queue = context.watch<CaptureQueue>();
    final onPhone = queue.items.reversed.toList();
    final failed = [
      for (final item in onPhone)
        if (item.state == QueueState.failed) item,
    ];
    final sending = [
      for (final item in onPhone)
        if (item.state != QueueState.failed) item,
    ];
    final waiting = context.watch<WaitingCaptures>();
    final held = waiting.items;
    final listed = {for (final c in held) c.captureId};
    final beingRead = [
      for (final c in _beingRead)
        if (!listed.contains(c.captureId) && !waiting.wasDealtWith(c.captureId))
          c,
    ];
    final refused = [
      for (final c in _refused)
        if (!waiting.wasDealtWith(c.captureId)) c,
    ];
    final all = _filter == HistoryFilter.all;
    final toVerify = all || _filter == HistoryFilter.toVerify
        ? held
        : <Capture>[];
    final recent = [
      if (all)
        for (final c in _captures)
          if (!listed.contains(c.captureId)) c,
    ];
    final phone = switch (_filter) {
      HistoryFilter.all => onPhone,
      HistoryFilter.inProgress => sending,
      HistoryFilter.problems => failed,
      HistoryFilter.toVerify => <QueuedCapture>[],
    };
    final reading = _filter == HistoryFilter.inProgress
        ? beingRead
        : <Capture>[];
    final rejected = _filter == HistoryFilter.problems ? refused : <Capture>[];
    final nothing =
        toVerify.isEmpty &&
        phone.isEmpty &&
        reading.isEmpty &&
        rejected.isEmpty &&
        recent.isEmpty;
    final inProgress = sending.length + beingRead.length;
    final problems = failed.length + refused.length;
    Widget card(Capture capture) =>
        CaptureCard(capture: capture, onVerify: widget.onVerify);
    return AnimatedSize(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (queue.unreadableCount > 0)
            InlineAlert(
              message: context.l10n.historyUnreadable(queue.unreadableCount),
            ),
          _heading(
            _filter == HistoryFilter.toVerify && held.isNotEmpty
                ? context.l10n.historyToCheckHeading(held.length)
                : context.l10n.historyYourPrices,
            trailing: _filterMenu(),
          ),
          // What the default view leaves out is still said, one tap away.
          if (_filter == HistoryFilter.toVerify && inProgress + problems > 0)
            Padding(
              padding: const EdgeInsets.only(bottom: AppTheme.space2),
              child: Wrap(
                spacing: AppTheme.space2,
                children: [
                  if (problems > 0)
                    TextButton(
                      key: const Key('showProblems'),
                      style: discardStyle(context),
                      onPressed: () => _show(HistoryFilter.problems),
                      child: Text(context.l10n.historyProblemCount(problems)),
                    ),
                  if (inProgress > 0)
                    TextButton(
                      key: const Key('showInProgress'),
                      onPressed: () => _show(HistoryFilter.inProgress),
                      child: Text(
                        context.l10n.historyInProgressCount(inProgress),
                      ),
                    ),
                ],
              ),
            ),
          if (toVerify.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: AppTheme.space2),
              child: ActionRow(
                confirm: FilledButton(
                  key: const Key('acceptAll'),
                  onPressed: _accepting ? null : () => _acceptAll(held),
                  child: Text(
                    held.any(isClean)
                        ? context.l10n.checkAcceptAllCount(
                            held.where(isClean).length,
                          )
                        : context.l10n.checkAcceptAll,
                  ),
                ),
              ),
            ),
          if (_failedAccepts.isNotEmpty)
            InlineAlert(
              message: context.l10n.checkVerifyFailed(
                _failedAccepts.join('\n'),
              ),
            ),
          for (final capture in toVerify) card(capture),
          for (final item in phone) _queuedCard(queue, item),
          for (final capture in reading) card(capture),
          for (final capture in rejected) card(capture),
          for (final capture in recent) card(capture),
          if (_loading && nothing) const LoadingView(),
          if (_error != null) InlineAlert(message: _error!, onRetry: reload),
          if (!_loading && _error == null && nothing)
            EmptyView(icon: Icons.task_alt, message: context.l10n.historyEmpty),
          if (all && !_loading && _error == null && _hasMore)
            TextButton(
              onPressed: loadMore,
              child: Text(context.l10n.historyLoadMore),
            ),
        ],
      ),
    );
  }

  Widget _heading(String text, {required Widget trailing}) => Padding(
    padding: const EdgeInsets.only(
      top: AppTheme.space3,
      bottom: AppTheme.space2,
    ),
    child: Row(
      children: [
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.titleMedium),
        ),
        trailing,
      ],
    ),
  );

  Widget _filterMenu() => PopupMenuButton<HistoryFilter>(
    key: const Key('filter'),
    tooltip: context.l10n.historyFilterTooltip,
    onSelected: _show,
    itemBuilder: (context) => [
      for (final filter in HistoryFilter.values)
        PopupMenuItem(value: filter, child: Text(filter.label)),
    ],
    child: Padding(
      padding: const EdgeInsets.all(AppTheme.space2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Text(_filter.label), const Icon(Icons.arrow_drop_down)],
      ),
    ),
  );

  /// A typed price as every other price is shown.
  static String _amount(String typed, String? currencyCode) {
    final value = num.tryParse(typed);
    return value == null ? typed : formatAmount(value, currencyCode);
  }

  Widget _queuedCard(CaptureQueue queue, QueuedCapture item) {
    final uploading = queue.isUploading(item.clientCaptureId);
    final failed = item.state == QueueState.failed;
    final fields = item.fields;
    return _gap(
      Card(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.space3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fields.name ??
                    fields.scannedBarcode ??
                    context.l10n.historyLabelPhoto,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                '${item.store.name} · ${formatDateTime(context, item.observedAt)}',
              ),
              if (fields.price != null)
                Text(
                  '${_amount(fields.price!, fields.currencyCode)} '
                  '${fields.currencyCode ?? ''}',
                ),
              uploading
                  ? StatusChip.uploading()
                  : failed
                  ? StatusChip.failed()
                  : StatusChip.waiting(),
              if (item.lastError != null) Text(item.lastError!),
              if (!uploading)
                ActionRow(
                  compact: true,
                  dismiss: TextButton(
                    style: discardStyle(context),
                    onPressed: () => _confirmDelete(item),
                    child: Text(context.l10n.commonDiscard),
                  ),
                  confirm: Wrap(
                    alignment: WrapAlignment.end,
                    spacing: AppTheme.space2,
                    children: [
                      TextButton(
                        onPressed: () => context.push(
                          AppRoutes.editQueued(item.clientCaptureId),
                        ),
                        child: Text(context.l10n.commonEdit),
                      ),
                      TextButton(
                        onPressed: () => queue.retry(item.clientCaptureId),
                        child: Text(context.l10n.historyRetryNow),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Space under a card in the list.
  Widget _gap(Widget card) => Padding(
    padding: const EdgeInsets.only(bottom: AppTheme.space2),
    child: card,
  );
}
