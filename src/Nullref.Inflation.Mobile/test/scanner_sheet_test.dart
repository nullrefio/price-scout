import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:nullref_inflation/screens/scanner_screen.dart';
import 'package:nullref_inflation/theme/app_theme.dart';

void main() {
  late void Function(BarcodeCapture) detect;
  String? result;
  var closed = false;

  Future<void> open(
    WidgetTester tester, {
    String? hint,
    bool productOnly = false,
  }) async {
    result = null;
    closed = false;
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () async {
                  result = await showBarcodeScanner(
                    context,
                    title: 'Scan the product barcode',
                    hint: hint,
                    productOnly: productOnly,
                    preview: (onDetect) {
                      detect = onDetect;
                      return const ColoredBox(color: Colors.black);
                    },
                  );
                  closed = true;
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> see(WidgetTester tester, String code) async {
    detect(
      BarcodeCapture(
        barcodes: [Barcode(rawValue: code, format: BarcodeFormat.ean13)],
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a sheet over the screen, closed by the first good code', (
    tester,
  ) async {
    await open(tester);
    // The screen it was opened from stays behind it.
    expect(find.text('open'), findsOneWidget);
    final height = tester.getSize(find.byType(ScannerSheet)).height;
    expect(height, inInclusiveRange(844 * 0.4, 844 * 0.46));
    final frame = tester.getSize(find.byKey(const Key('scanFrame')));
    expect(frame.width, greaterThan(frame.height * 2));

    await see(tester, '4740489001544');
    expect(find.byType(ScannerSheet), findsNothing);
    expect(result, '4740489001544');
  });

  testWidgets('a bad code is said and scanning goes on', (tester) async {
    await open(tester, productOnly: true);
    await see(tester, '4740489001545');
    expect(find.textContaining('did not read correctly'), findsOneWidget);
    await see(tester, '2012345678903');
    expect(find.textContaining('shop\'s own code'), findsOneWidget);
    expect(closed, isFalse);

    await see(tester, '4740489001544');
    expect(result, '4740489001544');
  });

  testWidgets('a shop\'s own code is taken for a shelf tag', (tester) async {
    await open(tester);
    await see(tester, '2012345678903');
    expect(result, '2012345678903');
  });

  testWidgets('Cancel is on the right and gives nothing', (tester) async {
    await open(tester);
    final cancel = find.widgetWithText(TextButton, 'Cancel');
    expect(tester.getSize(cancel).height, 48);
    expect(tester.getCenter(cancel).dx, greaterThan(195));
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    expect((closed, result), (true, null));
  });

  testWidgets('with something to scan for, the way out is Skip', (
    tester,
  ) async {
    await open(tester, hint: 'Mayo Real');
    expect(find.text('Mayo Real'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect((closed, result), (true, null));
  });

  testWidgets('it fits a phone held sideways', (tester) async {
    await open(tester);
    tester.view.physicalSize = const Size(1688, 780);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Cancel'), findsOneWidget);
  });
}
