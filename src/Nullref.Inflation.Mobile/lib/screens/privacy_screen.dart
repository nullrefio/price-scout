import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../widgets/terms_art.dart';

/// What the app collects and the terms of using it. Each statement describes
/// behaviour of the app or its server, so a change to either is checked here.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  static List<(String, String)> get sections => sectionsIn(l10n);

  static List<(String, String)> sectionsIn(AppLocalizations t) => [
    (t.privacyWhoHeading, t.privacyWhoBody),
    (t.privacyKeepHeading, t.privacyKeepBody),
    (t.privacyNoAdsHeading, t.privacyNoAdsBody),
    (t.privacyLocationHeading, t.privacyLocationBody),
    (t.privacyPhotosHeading, t.privacyPhotosBody),
    (t.privacyMessagesHeading, t.privacyMessagesBody),
    (t.privacyCompaniesHeading, t.privacyCompaniesBody),
    (t.privacyDeletingHeading, t.privacyDeletingBody),
    (t.privacyContactHeading, t.privacyContactBody),
    (t.privacyTermsHeading, t.privacyTermsBody),
    (t.privacyStoreDataHeading, t.privacyStoreDataBody),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.privacyTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TermsArt(),
          const SizedBox(height: 16),
          for (final (title, body) in sectionsIn(context.l10n)) ...[
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(body),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}
