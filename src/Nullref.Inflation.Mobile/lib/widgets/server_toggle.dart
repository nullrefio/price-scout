import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/server_choice.dart';

/// The Local / Production switch under Advanced. It shows only where
/// a [ServerChoice] is provided, which is in debug builds.
class ServerToggle extends StatelessWidget {
  const ServerToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final choice = context.watch<ServerChoice?>();
    if (choice == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.meDebugBuild(choice.current.label),
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<Server>(
            segments: [
              for (final server in Server.values)
                ButtonSegment(value: server, label: Text(server.label)),
            ],
            selected: {choice.current},
            showSelectedIcon: false,
            onSelectionChanged: (selection) {
              unawaited(choice.select(selection.single));
            },
          ),
          const SizedBox(height: 4),
          Text(choice.address, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
