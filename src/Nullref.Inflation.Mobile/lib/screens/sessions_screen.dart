import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../models/scan_session.dart';
import '../services/api_client.dart';
import '../services/capture_queue.dart';
import '../services/inflation_api.dart';
import '../utils/formatters.dart';
import '../widgets/state_views.dart';

/// Visits to stores, newest first. The server works them out from the scans it
/// has received, so scans still on the phone are not in any yet.
class SessionsScreen extends StatefulWidget {
  const SessionsScreen({super.key});

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  final List<ScanSession> _sessions = [];
  int _page = 0;
  bool _hasMore = false;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_loadPage());
  }

  Future<void> _loadPage() async {
    final page = _page + 1;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await context.read<InflationApi>().scanSessions(
        pageNumber: page,
      );
      if (!mounted) return;
      setState(() {
        _sessions.addAll(result.items);
        _page = page;
        _hasMore = result.hasMore;
        _loading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    }
  }

  Widget _card(ScanSession session) => Padding(
    padding: const EdgeInsets.only(bottom: AppTheme.space2),
    child: Card(
      child: ListTile(
        title: Text(session.storeName),
        subtitle: Text(
          '${formatDateTime(context, session.startedAt)} · '
          '${formatDuration(session.endedAt.difference(session.startedAt))}',
        ),
        trailing: Text(
          context.l10n.sessionScans(session.scanCount),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final onPhone = context.watch<CaptureQueue>().items.length;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.sessionTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.space4),
        children: [
          if (onPhone > 0)
            ListTile(
              leading: const Icon(Icons.cloud_upload_outlined),
              title: Text(context.l10n.sessionOnPhone(onPhone)),
            ),
          for (final session in _sessions) _card(session),
          if (_loading) const LoadingView(),
          if (_error != null) InlineAlert(message: _error!, onRetry: _loadPage),
          if (!_loading && _error == null && _sessions.isEmpty)
            EmptyView(
              icon: Icons.timer_outlined,
              message: context.l10n.sessionNone,
            ),
          if (!_loading && _error == null && _hasMore)
            TextButton(
              onPressed: _loadPage,
              child: Text(context.l10n.sessionLoadMore),
            ),
        ],
      ),
    );
  }
}
