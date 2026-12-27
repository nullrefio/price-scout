import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Where the person is in a short row of steps: passed ones ticked green, the
/// one in hand amber, joined by bars.
class StepStrip extends StatelessWidget {
  const StepStrip({super.key, required this.labels, required this.current});

  final List<String> labels;

  /// Which step is in hand, from 0.
  final int current;

  static const double _dot = 32;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final done = AppTheme.award(theme.brightness, 0);
    Widget bar(bool shown, bool passed) => Expanded(
      child: Container(
        height: 3,
        color: !shown
            ? Colors.transparent
            : passed
            ? done
            : scheme.outlineVariant,
      ),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, label) in labels.indexed)
          Expanded(
            child: Semantics(
              key: Key('step${i + 1}'),
              container: true,
              selected: i == current,
              checked: i < current,
              child: Column(
                children: [
                  Row(
                    children: [
                      bar(i > 0, i <= current),
                      Container(
                        width: _dot,
                        height: _dot,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i < current
                              ? done
                              : i == current
                              ? scheme.primary
                              : scheme.surfaceContainer,
                          border: i > current
                              ? Border.all(color: scheme.outline, width: 1.5)
                              : null,
                        ),
                        child: i < current
                            ? Icon(Icons.check, size: 18, color: scheme.surface)
                            : Text(
                                '${i + 1}',
                                textScaler: TextScaler.noScaling,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: i == current
                                      ? scheme.onPrimary
                                      : scheme.onSurfaceVariant,
                                ),
                              ),
                      ),
                      bar(i < labels.length - 1, i < current),
                    ],
                  ),
                  const SizedBox(height: AppTheme.space1),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: i == current
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
