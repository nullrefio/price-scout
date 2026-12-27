import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/l10n/l10n.dart';
import 'package:nullref_inflation/screens/goal_screen.dart';

void main() {
  testWidgets('the goal page fits a narrow phone with large text, in every '
      'language', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(locale),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.3)),
            child: child!,
          ),
          home: const GoalScreen(),
        ),
      );
      await tester.pumpAndSettle();
      final closing = lookupAppLocalizations(locale).goalClosing;
      await tester.scrollUntilVisible(find.text(closing), 200);
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}
