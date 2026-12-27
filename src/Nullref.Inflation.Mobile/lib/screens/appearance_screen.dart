import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/theme_settings.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<ThemeSettings>();
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.lookTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            context.l10n.lookTheme,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(
                value: ThemeMode.light,
                label: Text(context.l10n.lookLight),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text(context.l10n.lookDark),
              ),
              ButtonSegment(
                value: ThemeMode.system,
                label: Text(context.l10n.lookPhone),
              ),
            ],
            selected: {settings.mode},
            onSelectionChanged: (choice) =>
                unawaited(settings.select(choice.single)),
          ),
          const SizedBox(height: 12),
          Text(context.l10n.lookPhoneNote),
        ],
      ),
    );
  }
}
