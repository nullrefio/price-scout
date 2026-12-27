import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../routing/app_router.dart';
import '../services/capture_queue.dart';
import '../services/waiting_captures.dart';
import '../theme/app_theme.dart';
import '../widgets/history_list.dart';

/// What has been sent and what became of it.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final GlobalKey<HistoryListState> _list = GlobalKey<HistoryListState>();

  @override
  void initState() {
    super.initState();
    unawaited(context.read<WaitingCaptures>().refresh());
  }

  Future<void> _reload() => Future.wait([
    context.read<WaitingCaptures>().refresh(),
    ?_list.currentState?.reload(),
  ]);

  Future<void> _refresh() {
    unawaited(context.read<CaptureQueue>().flush(ignoreBackoff: true));
    return _reload();
  }

  Future<void> _verify(Capture capture) async {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    final sent = await context.push<Object>(AppRoutes.fix(capture.captureId));
    if (sent != null && mounted) unawaited(_reload());
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.historyTitle)),
    body: RefreshIndicator(
      onRefresh: _refresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: (scroll) {
          if (scroll.metrics.axis == Axis.vertical &&
              scroll.metrics.extentAfter < 400) {
            _list.currentState?.loadMore();
          }
          return false;
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppTheme.space4),
          child: HistoryList(key: _list, onVerify: _verify),
        ),
      ),
    ),
  );
}
