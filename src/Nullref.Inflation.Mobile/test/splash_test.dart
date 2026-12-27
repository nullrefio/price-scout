import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/widgets/splash_overlay.dart';

void main() {
  Widget app(Duration hold) => MaterialApp(
    home: SplashOverlay(hold: hold, child: const Text('first screen')),
  );

  testWidgets('the splash stays two seconds, then fades away', (tester) async {
    // The picture is loaded first, so that the hold is timed on the fake clock.
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.runAsync(
      () => precacheImage(
        const AssetImage(SplashOverlay.image),
        tester.element(find.byType(SizedBox)),
      ),
    );
    await tester.pumpWidget(app(kMinSplashDuration));
    await tester.pump();
    // Already built underneath, so nothing waits for the splash.
    expect(find.text('first screen'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1900));
    expect(find.byKey(const Key('splash')), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('splash')), findsNothing);
  });

  testWidgets('no splash when the time is zero', (tester) async {
    await tester.pumpWidget(app(Duration.zero));
    expect(find.byKey(const Key('splash')), findsNothing);
  });
}
