import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import '../routing/app_router.dart';
import '../services/api_client.dart';
import '../services/capture_queue.dart';
import '../services/inflation_api.dart';
import '../services/waiting_captures.dart';
import '../theme/app_theme.dart';
import '../widgets/capture_card.dart';
import '../widgets/state_views.dart';
import '../widgets/status_chip.dart';

/// What the server has from this contributor, newest first.
class SentCapturesScreen extends StatefulWidget {
  const SentCapturesScreen({super.key});

  @override
  State<SentCapturesScreen> createState() => _SentCapturesScreenState();
}

class _SentCapturesScreenState extends State<SentCapturesScreen> {
  static const List<CaptureStatus?> _filters = [null, CaptureStatus.accepted];

  late final WaitingCaptures _waiting;
  int _seenRemovals = 0;
  CaptureStatus? _filter;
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
    // A card discarded here reloads the list.
    _waiting = context.read<WaitingCaptures>()..addListener(_onChanged);
    _seenRemovals = _waiting.removals;
    unawaited(_load(1));
  }

  void _onChanged() {
    if (_waiting.removals == _seenRemovals) return;
    _seenRemovals = _waiting.removals;
    unawaited(_load(1));
  }

  @override
  void dispose() {
    _waiting.removeListener(_onChanged);
    super.dispose();
  }

  Future<void> _load(int page) async {
    final api = context.read<InflationApi>();
    final queue = context.read<CaptureQueue>();
    final request = ++_request;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await api.captures(pageNumber: page, status: _filter);
      if (!mounted || request != _request) return;
      // A recorded or refused price needs its photo no longer.
      for (final capture in result.items) {
        if (capture.status == CaptureStatus.accepted ||
            capture.status == CaptureStatus.rejected) {
          queue.forgetPhoto(capture.clientCaptureId);
        }
      }
      setState(() {
        if (page == 1) _captures.clear();
        _captures.addAll(result.items);
        _page = page;
        _hasMore = result.hasMore;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || request != _request) return;
      setState(() {
        _error = e is ApiException ? e.message : context.l10n.trendMineFailed;
        _loading = false;
      });
    }
  }

  void _show(CaptureStatus? filter) {
    setState(() {
      _filter = filter;
      _captures.clear();
      _hasMore = false;
    });
    unawaited(_load(1));
  }

  Future<void> _verify(Capture capture) async {
    await context.push<Object>(AppRoutes.fix(capture.captureId));
    if (mounted) unawaited(_load(1));
  }

  /// What each status icon on the cards means.
  Future<void> _showLegend() => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.sentLegend),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final status in CaptureStatus.values)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppTheme.space1),
              child: Row(
                children: [
                  StatusIcon(status),
                  const SizedBox(width: AppTheme.space3),
                  Expanded(child: Text(status.label)),
                ],
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.commonDone),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(context.l10n.meSentCaptures),
      actions: [
        IconButton(
          key: const Key('sentLegend'),
          tooltip: context.l10n.sentLegend,
          icon: const Icon(Icons.info_outline),
          onPressed: _showLegend,
        ),
        PopupMenuButton<int>(
          key: const Key('sentFilter'),
          tooltip: context.l10n.sentFilterTooltip,
          onSelected: (index) => _show(_filters[index]),
          itemBuilder: (context) => [
            for (var i = 0; i < _filters.length; i++)
              PopupMenuItem(
                value: i,
                child: Text(_filters[i]?.label ?? context.l10n.sentFilterAll),
              ),
          ],
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.space3),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_filter?.label ?? context.l10n.sentFilterAll),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ],
    ),
    body: RefreshIndicator(
      onRefresh: () => _load(1),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppTheme.space4),
        children: [
          for (final capture in _captures)
            CaptureCard(capture: capture, onVerify: _verify),
          if (_loading) const LoadingView(),
          if (_error != null)
            InlineAlert(message: _error!, onRetry: () => _load(1)),
          if (!_loading && _error == null && _captures.isEmpty)
            EmptyView(
              icon: Icons.receipt_long,
              message: context.l10n.sentNothing,
            ),
          if (!_loading && _error == null && _hasMore)
            TextButton(
              onPressed: () => _load(_page + 1),
              child: Text(context.l10n.sentLoadMore),
            ),
        ],
      ),
    ),
  );
}
