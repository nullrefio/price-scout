import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/widgets/action_row.dart';

void main() {
  Widget host(TextDirection direction, Widget child) => MaterialApp(
    home: Directionality(
      textDirection: direction,
      child: Scaffold(body: child),
    ),
  );

  Widget row({Widget? dismiss, Widget? confirm}) =>
      ActionRow(dismiss: dismiss, confirm: confirm);

  Widget cancel() => TextButton(onPressed: () {}, child: const Text('Cancel'));

  Widget save() => FilledButton(onPressed: () {}, child: const Text('Save'));

  double x(WidgetTester tester, String text) =>
      tester.getCenter(find.text(text)).dx;

  for (final direction in TextDirection.values) {
    final ltr = direction == TextDirection.ltr;

    testWidgets(
      'dismiss is at the start, confirm at the end (${direction.name})',
      (tester) async {
        await tester.pumpWidget(
          host(direction, row(dismiss: cancel(), confirm: save())),
        );
        expect(x(tester, 'Cancel') < x(tester, 'Save'), ltr);
      },
    );

    testWidgets('a lone button keeps its side (${direction.name})', (
      tester,
    ) async {
      final middle =
          tester.view.physicalSize.width / tester.view.devicePixelRatio / 2;
      await tester.pumpWidget(host(direction, row(confirm: save())));
      expect(x(tester, 'Save') > middle, ltr);
      await tester.pumpWidget(host(direction, row(dismiss: cancel())));
      expect(x(tester, 'Cancel') < middle, ltr);
    });
  }

  testWidgets('a confirmation puts its two answers at opposite ends', (
    tester,
  ) async {
    bool? answer;
    await tester.pumpWidget(
      host(
        TextDirection.ltr,
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => answer = await showConfirmDialog(
              context,
              title: 'Discard this price?',
              dismissLabel: 'Keep',
              confirmLabel: 'Discard',
              destructive: true,
            ),
            child: const Text('Ask'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Ask'));
    await tester.pumpAndSettle();

    final dialog = tester.getRect(find.byType(AlertDialog));
    expect(x(tester, 'Keep') < dialog.center.dx, isTrue);
    expect(x(tester, 'Discard') > dialog.center.dx, isTrue);

    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(answer, isTrue);
  });
}
