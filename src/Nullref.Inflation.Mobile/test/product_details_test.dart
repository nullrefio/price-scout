import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/models/product.dart';
import 'package:nullref_inflation/widgets/product_details.dart';

import 'support/fakes.dart';

void main() {
  final margarine = Product.fromJson(margarineJson); // 400 g

  test('a pack price is worked out from the price per kilogram', () {
    expect(packPrice(margarine, 'Kilogram', 5), closeTo(2, 1e-9));
  });

  test('no pack price across different kinds of unit', () {
    expect(packPrice(margarine, 'Litre', 5), isNull);
    expect(packPrice(null, 'Kilogram', 5), isNull);
  });

  test('a padded barcode is shown as printed', () {
    expect(printedGtin('06438207011873'), '6438207011873');
    expect(printedGtin('16438207011870'), '16438207011870');
  });

  test('a change carries its sign', () {
    expect(formatChange(5, 5.5), '+10.0%');
    expect(formatChange(5, 4.5), '-10.0%');
  });
}
