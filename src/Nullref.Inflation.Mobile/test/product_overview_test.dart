import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/l10n/l10n.dart';
import 'package:nullref_inflation/models/constants.dart';
import 'package:nullref_inflation/models/price_summary.dart';
import 'package:nullref_inflation/models/product.dart';
import 'package:nullref_inflation/theme/app_theme.dart';
import 'package:nullref_inflation/widgets/product_details.dart';

PriceSummary summary({bool shelf = true}) => PriceSummary.fromJson({
  'countryCode': 'US',
  'currencyCode': 'USD',
  'unit': 'Kilogram',
  'latestObservedAt': '2026-12-14T12:00:00',
  'observationCount': 9,
  'storeCount': 4,
  'medianUnitPrice': 3.5273,
  'lowestUnitPrice': 3.0,
  'highestUnitPrice': 4.2,
  'areas': <Object>[],
  if (shelf) ...{
    'medianPrice': 1.49,
    'lowestPrice': 1.19,
    'highestPrice': 1.79,
    'latestPrice': 1.59,
  },
});

const beans = Product(
  productId: 'p-beans',
  gtin: '00123456789012',
  name: 'Baked Beans',
  quantity: 425,
  unit: UnitType.gram,
);

Future<void> show(
  WidgetTester tester,
  PriceSummary s, {
  bool imperial = false,
}) => tester.pumpWidget(
  MaterialApp(
    theme: AppTheme.dark(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: SingleChildScrollView(
        child: PriceOverview(summary: s, product: beans, imperial: imperial),
      ),
    ),
  ),
);

void main() {
  testWidgets('an American shows the can in ounces', (tester) async {
    await show(tester, summary(), imperial: true);
    expect(find.text('1.49 USD for 15 oz'), findsOneWidget);
  });

  testWidgets('the shelf price of the can leads, the unit price beside it', (
    tester,
  ) async {
    await show(tester, summary());
    expect(find.text('1.49 USD for 425 g'), findsOneWidget);
    expect(find.text('3.53 USD per kg'), findsOneWidget);
    // The range is shelf prices, each with its unit price underneath.
    expect(find.text('1.19'), findsOneWidget);
    expect(find.text('1.79'), findsOneWidget);
    expect(find.text('3.00 / kg'), findsOneWidget);
  });

  testWidgets('an older server gives the unit price and a worked-out pack', (
    tester,
  ) async {
    await show(tester, summary(shelf: false));
    expect(find.text('3.53 USD per kg'), findsOneWidget);
    expect(find.textContaining('About 1.5'), findsOneWidget);
  });

  testWidgets('the top card shows the price that was on the tag', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ProductHeader(
            product: beans,
            name: 'Baked Beans',
            shopCodes: const [],
            tagPrice: TagPrice(
              price: 1.59,
              currency: 'USD',
              unitPrice: unitPriceOf(beans, 'Kilogram', 1.59),
              per: 'kg',
            ),
          ),
        ),
      ),
    );
    expect(find.text('1.59 USD'), findsOneWidget);
    // 1.59 for 425 g is 3.74 per kg.
    expect(find.text('3.74 USD per kg'), findsOneWidget);
  });

  test('a unit price is worked back from the pack price', () {
    expect(unitPriceOf(beans, 'Kilogram', 2.125), closeTo(5, 1e-9));
    expect(unitPriceOf(beans, 'Litre', 2), isNull);
  });

  testWidgets('shot', (tester) async {
    final path = Platform.environment['SHOT'];
    if (path == null) return;
    const fonts = 'C:/flutter/bin/cache/artifacts/material_fonts';
    await tester.runAsync(() async {
      for (final (family, files) in [
        (
          'Roboto',
          ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf'],
        ),
        ('MaterialIcons', ['MaterialIcons-Regular.otf']),
      ]) {
        final loader = FontLoader(family);
        for (final f in files) {
          loader.addFont(
            Future.value(
              ByteData.sublistView(File('$fonts/$f').readAsBytesSync()),
            ),
          );
        }
        await loader.load();
      }
    });
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(780, 1500);
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ProductHeader(
                    product: beans,
                    name: 'Baked Beans',
                    shopCodes: const [],
                    tagPrice: TagPrice(
                      price: 1.59,
                      currency: 'USD',
                      unitPrice: unitPriceOf(beans, 'Kilogram', 1.59),
                      per: 'kg',
                      at: DateTime.utc(2026, 12, 14, 12),
                    ),
                  ),
                  const SizedBox(height: 12),
                  PriceOverview(summary: summary(), product: beans),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.runAsync(() async {
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 2);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File(path).writeAsBytesSync(png!.buffer.asUint8List());
    });
  });
}
