import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/award_level.dart';
import '../theme/app_theme.dart';

/// The level earned, the way to the next one and the whole ladder.
class AwardCard extends StatelessWidget {
  const AwardCard({super.key, required this.scans});

  final int scans;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final current = currentAward(scans);
    final next = nextAward(scans);
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _hero(context, theme, current, next),
            const SizedBox(height: 8),
            for (final level in awardLevels) _rung(context, theme, level),
          ],
        ),
      ),
    );
  }

  /// The level earned and the way to the next, on a wash of its own colour.
  Widget _hero(
    BuildContext context,
    ThemeData theme,
    AwardLevel? current,
    AwardLevel? next,
  ) {
    final wash = _accent(theme, current ?? awardLevels.first);
    return Container(
      padding: const EdgeInsets.all(AppTheme.space4),
      decoration: BoxDecoration(
        color: wash.withValues(alpha: current == null ? 0.0 : 0.14),
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: current == null
                    ? theme.colorScheme.surfaceContainerHighest
                    : _accent(theme, current),
                foregroundColor: current == null
                    ? theme.colorScheme.outline
                    : theme.colorScheme.surface,
                child: Icon(current?.icon ?? Icons.lock_outline, size: 30),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  current?.name ?? context.l10n.awardNoLevel,
                  style: theme.textTheme.headlineSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: next == null ? 1 : scans / next.scans,
            minHeight: 10,
            color: _accent(theme, next ?? awardLevels.last),
            borderRadius: BorderRadius.circular(5),
            semanticsLabel: context.l10n.awardProgressLabel,
          ),
          const SizedBox(height: 8),
          Text(
            next == null
                ? context.l10n.awardTop
                : context.l10n.awardProgress(
                    scans,
                    next.scans,
                    next.scans - scans,
                    next.name,
                  ),
          ),
        ],
      ),
    );
  }

  Color _accent(ThemeData theme, AwardLevel level) =>
      AppTheme.award(theme.brightness, awardLevels.indexOf(level));

  Widget _rung(BuildContext context, ThemeData theme, AwardLevel level) {
    final earned = scans >= level.scans;
    final accent = _accent(theme, level);
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      // Faded until earned.
      leading: Icon(
        level.icon,
        color: earned ? accent : accent.withValues(alpha: 0.45),
        semanticLabel: earned
            ? context.l10n.awardEarned
            : context.l10n.awardNotEarned,
      ),
      title: Text(level.name),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.l10n.awardScans(level.scans)),
          const SizedBox(width: 8),
          Icon(
            earned ? Icons.check_circle : Icons.lock_outline,
            size: 18,
            color: earned ? accent : theme.colorScheme.outline,
          ),
        ],
      ),
    );
  }
}
