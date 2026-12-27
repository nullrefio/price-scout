import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/award_level.dart';

/// This week against the goal, and the weeks in a row with a scan.
class StreakCard extends StatelessWidget {
  const StreakCard({super.key, required this.thisWeek, required this.streak});

  final int thisWeek;
  final int streak;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final met = thisWeek >= weeklyScanGoal;
    return Card(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.local_fire_department,
                  color: streak > 0
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outline,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    context.l10n.awardStreak(streak),
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: met ? 1 : thisWeek / weeklyScanGoal,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
              semanticsLabel: context.l10n.awardWeekProgressLabel,
            ),
            const SizedBox(height: 8),
            Text(
              met
                  ? context.l10n.awardGoalMet(thisWeek)
                  : context.l10n.awardWeekProgress(thisWeek, weeklyScanGoal),
            ),
          ],
        ),
      ),
    );
  }
}
