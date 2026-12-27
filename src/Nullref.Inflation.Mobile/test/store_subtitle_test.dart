import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/widgets/store_offer.dart';

void main() {
  testWidgets('the address is one ellipsised line above the detail', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 200,
            child: storeSubtitle(
              'A very long street name 123, 10117 Tallinn, Harju County',
              '120 m',
            ),
          ),
        ),
      ),
    );

    final address = tester.widget<Text>(find.textContaining('A very long'));
    expect(address.maxLines, 1);
    expect(address.overflow, TextOverflow.ellipsis);
    expect(find.text('120 m'), findsOneWidget);
    expect(
      tester.getSize(find.textContaining('A very long')).height,
      lessThan(30),
    );
  });

  testWidgets('without an address only the detail shows', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: storeSubtitle(null, 'Tallinn · 90 m'))),
    );

    expect(find.text('Tallinn · 90 m'), findsOneWidget);
  });
}
