import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';

/// A few lines on what a screen is for, with a button that puts them away.
class HintCard extends StatelessWidget {
  const HintCard({super.key, required this.lines, required this.onDismiss});

  final List<String> lines;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(AppTheme.space3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: AppTheme.space1),
              child: Text(line, style: Theme.of(context).textTheme.bodyMedium),
            ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: onDismiss,
              child: Text(context.l10n.commonGotIt),
            ),
          ),
        ],
      ),
    ),
  );
}
