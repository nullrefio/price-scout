import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/l10n/l10n.dart';
import 'package:nullref_inflation/screens/info_screen.dart';

Widget _app(Locale locale) => MaterialApp(
  locale: locale,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: const InfoScreen(),
);

void main() {
  testWidgets('the Info page names the real buttons in its steps', (t) async {
    t.view.physicalSize = const Size(360, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(_app(const Locale('en')));
    expect(find.textContaining('“Scan price tags”'), findsOneWidget);
    expect(find.textContaining('“Done”'), findsOneWidget);
    expect(find.textContaining('“Accept all”'), findsOneWidget);
    expect(find.byType(Image), findsWidgets);
    await t.scrollUntilVisible(
      find.textContaining('Prices that are unclear'),
      300,
    );
  });

  testWidgets('the Info page lays out in every language', (t) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    for (final locale in AppLocalizations.supportedLocales) {
      await t.pumpWidget(_app(locale));
      await t.pump();
      // Flutter's own warning that a stock delegate lacks the locale is not
      // a layout fault; an overflow or a missing key is.
      final error = t.takeException();
      expect(
        error == null || '$error'.contains('is not supported by all'),
        isTrue,
        reason: '$locale: $error',
      );
    }
  });
}
