import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/models/capture.dart';
import 'package:nullref_inflation/widgets/tag_details.dart';

void main() {
  Future<void> show(WidgetTester tester, String price) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: TagDetails(
          tag: CaptureTag.fromJson({
            'regularPrice': 6.79,
            'priceDate': '2026-12-21',
          }),
          suggestions: const [],
          productBarcode: '8056459867505',
          currencyCode: 'EUR',
          price: price,
          onUse: (_) {},
        ),
      ),
    ),
  );

  testWidgets('a sale tag shows both prices and its date', (tester) async {
    await show(tester, '5.49');

    expect(find.text('Sale: 5.49 € (regular 6.79 €)'), findsOneWidget);
    expect(find.text('Date on tag: 21 Dec 2026'), findsOneWidget);
  });

  testWidgets('a price corrected to the regular one is no sale', (
    tester,
  ) async {
    await show(tester, '6,79');

    expect(find.textContaining('Sale:'), findsNothing);
  });
}
