import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../models/queued_capture.dart';
import '../services/capture_queue.dart';
import '../services/connection_monitor.dart';
import '../theme/app_theme.dart';

/// A line above the app while the server cannot be reached, with how many
/// scans are waiting. Nothing is blocked: scans go into the queue.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({
    super.key,
    required this.monitor,
    required this.queue,
    required this.child,
  });

  final ConnectionMonitor monitor;
  final CaptureQueue queue;
  final Widget child;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([monitor, queue]),
    builder: (context, _) {
      final offline = monitor.offline;
      return Column(
        children: [
          if (offline) _banner(context),
          // Keyed, so that the screens keep their state as the line comes
          // and goes.
          Expanded(
            key: const ValueKey('app'),
            child: MediaQuery.removePadding(
              context: context,
              removeTop: offline,
              child: child,
            ),
          ),
        ],
      );
    },
  );

  Widget _banner(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSecondaryContainer;
    final waiting = queue.items
        .where((i) => i.state == QueueState.waiting)
        .length;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: theme.brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Semantics(
        liveRegion: true,
        child: Material(
          key: const Key('offline'),
          color: theme.colorScheme.secondaryContainer,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space4,
                vertical: AppTheme.space2,
              ),
              child: Row(
                children: [
                  Icon(Icons.cloud_off, color: color),
                  const SizedBox(width: AppTheme.space3),
                  Expanded(
                    child: Text(
                      [
                        context.l10n.offlineBanner,
                        if (waiting > 0) context.l10n.offlineWaiting(waiting),
                      ].join(' '),
                      style: theme.textTheme.bodyMedium?.copyWith(color: color),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
