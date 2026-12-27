import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import 'action_row.dart';

/// Asks before a price the server is holding is removed. True to go ahead.
Future<bool> confirmDiscard(BuildContext context) async =>
    await showConfirmDialog(
      context,
      title: context.l10n.checkDiscardTitle,
      message: context.l10n.checkDiscardMessage,
      dismissLabel: context.l10n.commonKeep,
      confirmLabel: context.l10n.commonDiscard,
      destructive: true,
    ) ??
    false;

/// The one look of an action that throws something away.
ButtonStyle discardStyle(BuildContext context) {
  final error = Theme.of(context).colorScheme.error;
  return TextButton.styleFrom(
    foregroundColor: error,
    side: BorderSide(color: error, width: AppTheme.buttonBorder),
  );
}
