import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../widgets/splash_overlay.dart';

/// Why prices are collected. What it says about data must hold against the
/// privacy text.
class GoalScreen extends StatelessWidget {
  const GoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final theme = Theme.of(context);
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(text, style: theme.textTheme.titleMedium),
    );
    Widget paragraph(String text) =>
        Padding(padding: const EdgeInsets.only(bottom: 16), child: Text(text));
    return Scaffold(
      appBar: AppBar(title: Text(t.goalTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // The splash picture, on the splash's own dark ground in both themes:
          // the name in it is near white. The picture has a wide empty border,
          // so only its middle half is given height.
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
            child: const ColoredBox(
              color: SplashOverlay.background,
              child: Align(
                heightFactor: 0.6,
                child: Image(
                  image: AssetImage(SplashOverlay.image),
                  width: SplashOverlay.imageSize,
                  height: SplashOverlay.imageSize,
                  semanticLabel: 'Price Scout',
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          heading(t.goalOpenHeading),
          paragraph(t.goalOpenBody),
          paragraph(t.goalIndependentBody),
          heading(t.goalHowHeading),
          paragraph(t.goalHowBody),
          heading(t.goalAheadHeading),
          for (final item in [
            t.goalAheadWorld,
            t.goalAheadCompare,
            t.goalAheadMonitor,
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  '),
                  Expanded(child: Text(item)),
                ],
              ),
            ),
          const SizedBox(height: 12),
          Text(t.goalClosing),
        ],
      ),
    );
  }
}
