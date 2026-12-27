import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'discard.dart';

/// Where buttons go across the app: what backs out or throws away sits at the
/// start, what goes forward or commits sits at the end.
class ActionRow extends StatelessWidget {
  const ActionRow({
    super.key,
    this.dismiss,
    this.confirm,
    this.compact = false,
  });

  /// In a list card: buttons are lower than in a bar.
  final bool compact;

  final Widget? dismiss;

  /// A button with an unbounded minimum width fills the room left for it.
  final Widget? confirm;

  @override
  Widget build(BuildContext context) =>
      compact ? _Compact(child: _row()) : _row();

  Widget _row() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      if (dismiss case final dismiss?) Flexible(flex: 2, child: dismiss),
      if (dismiss != null && confirm != null)
        const SizedBox(width: AppTheme.space3),
      if (confirm case final confirm?)
        Expanded(
          flex: 3,
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            heightFactor: 1,
            child: confirm,
          ),
        ),
    ],
  );
}

/// Lowers every button below to [AppTheme.buttonCompact].
class _Compact extends StatelessWidget {
  const _Compact({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const low = WidgetStatePropertyAll(Size(64, AppTheme.buttonCompact));
    ButtonStyle lower(ButtonStyle? style) =>
        (style ?? const ButtonStyle()).copyWith(minimumSize: low);
    return Theme(
      data: theme.copyWith(
        textButtonTheme: TextButtonThemeData(
          style: lower(theme.textButtonTheme.style),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: lower(theme.filledButtonTheme.style),
        ),
      ),
      child: child,
    );
  }
}

/// A question with a way out at the start and the go-ahead at the end. True for
/// the go-ahead, false for the way out, null when tapped away.
Future<bool?> showConfirmDialog(
  BuildContext context, {
  required String title,
  String? message,
  required String dismissLabel,
  required String confirmLabel,
  bool destructive = false,
}) => showDialog<bool>(
  context: context,
  builder: (context) {
    void answer(bool value) => Navigator.of(context).pop(value);
    return AlertDialog(
      title: Text(title),
      content: message == null ? null : Text(message),
      actionsAlignment: MainAxisAlignment.spaceBetween,
      actionsOverflowAlignment: OverflowBarAlignment.end,
      actions: [
        TextButton(onPressed: () => answer(false), child: Text(dismissLabel)),
        destructive
            ? TextButton(
                style: discardStyle(context),
                onPressed: () => answer(true),
                child: Text(confirmLabel),
              )
            : FilledButton(
                onPressed: () => answer(true),
                child: Text(confirmLabel),
              ),
      ],
    );
  },
);
