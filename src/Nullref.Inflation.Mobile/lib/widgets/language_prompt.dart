import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/language_settings.dart';

/// On the first launch, covers the app with the list of languages, the phone's
/// own ticked and shown first. A tap keeps the choice and lets the app through.
/// With a language already kept, it is only the child.
class LanguagePrompt extends StatelessWidget {
  const LanguagePrompt({
    super.key,
    required this.settings,
    required this.child,
  });

  final LanguageSettings settings;
  final Widget child;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: settings,
    builder: (context, _) {
      if (!settings.needsChoice) return child;
      final suggested = settings.suggested;
      final codes = [
        suggested,
        for (final code in LanguageSettings.names.keys)
          if (code != suggested) code,
      ];
      return Stack(
        children: [
          child,
          Positioned.fill(
            child: Scaffold(
              key: const Key('language-prompt'),
              body: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                      child: Row(
                        children: [
                          const Icon(Icons.language),
                          const SizedBox(width: 12),
                          // The words of the language it suggests.
                          Text(
                            context.l10n.meLanguage,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        children: [
                          for (final code in codes)
                            ListTile(
                              key: Key('language-$code'),
                              title: Text(LanguageSettings.names[code]!),
                              subtitle:
                                  LanguageSettings.englishNames[code] ==
                                      LanguageSettings.names[code]
                                  ? null
                                  : Text(LanguageSettings.englishNames[code]!),
                              selected: code == suggested,
                              trailing: code == suggested
                                  ? const Icon(Icons.check)
                                  : null,
                              onTap: () => settings.confirm(code),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}
