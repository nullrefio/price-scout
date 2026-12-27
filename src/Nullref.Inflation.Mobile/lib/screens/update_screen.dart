import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/link_opener.dart';
import '../services/update_gate.dart';
import '../theme/app_theme.dart';

/// All that a build too old for the server can do. Nothing saved on the phone
/// is touched. It stands above the navigator, so it uses nothing that needs one.
class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({super.key, required this.gate});

  final UpdateGate gate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.space6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.system_update,
                  size: 64,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: AppTheme.space4),
                Text(
                  context.l10n.updateTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: AppTheme.space3),
                Text(context.l10n.updateBody, textAlign: TextAlign.center),
                if (gate.message case final message?) ...[
                  const SizedBox(height: AppTheme.space3),
                  Text(message, textAlign: TextAlign.center),
                ],
                const SizedBox(height: AppTheme.space6),
                FilledButton(
                  key: const Key('update'),
                  onPressed: () => unawaited(openLink(gate.downloadUrl)),
                  child: Text(context.l10n.updateButton),
                ),
                const SizedBox(height: AppTheme.space3),
                OutlinedButton(
                  key: const Key('checkAgain'),
                  onPressed: () => unawaited(gate.check()),
                  child: Text(context.l10n.updateCheckAgain),
                ),
                const SizedBox(height: AppTheme.space4),
                // For a phone that will not open it from here.
                Text(
                  gate.downloadUrl,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Puts the update screen in place of the app, or an offer of an update above
/// it.
class UpdateOverlay extends StatelessWidget {
  const UpdateOverlay({super.key, required this.gate, required this.child});

  final UpdateGate gate;
  final Widget child;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: gate,
    builder: (context, _) {
      if (gate.required) return UpdateRequiredScreen(gate: gate);
      if (!gate.offered) return child;
      return Column(
        children: [
          Material(
            key: const Key('updateOffer'),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.space4,
                ),
                child: OverflowBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  overflowAlignment: OverflowBarAlignment.end,
                  children: [
                    Text(context.l10n.updateOffer),
                    Wrap(
                      alignment: WrapAlignment.end,
                      children: [
                        TextButton(
                          onPressed: gate.dismiss,
                          child: Text(context.l10n.updateLater),
                        ),
                        TextButton(
                          onPressed: () =>
                              unawaited(openLink(gate.downloadUrl)),
                          child: Text(context.l10n.updateButton),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: child,
            ),
          ),
        ],
      );
    },
  );
}
