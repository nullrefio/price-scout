import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:nullref_inflation/config.dart';
import 'package:nullref_inflation/models/constants.dart';
import 'package:nullref_inflation/screens/scanner_screen.dart';
import 'package:nullref_inflation/utils/decimal.dart';
import 'package:nullref_inflation/utils/entry_validation.dart';
import 'package:nullref_inflation/utils/formatters.dart';
import 'package:nullref_inflation/utils/gtin.dart';

void main() {
  imperialSizeTests();
  group('gtin', () {
    test('the sample labels are valid and padded to 14 digits', () {
      expect(validGtin('6438207011873'), '06438207011873');
      expect(validGtin('4740489001544'), '04740489001544');
      expect(validGtin('0000050457403'), '00000050457403');
      expect(validGtin('50457403'), '00000050457403');
    });

    test('rejects a wrong check digit, a wrong length and all zeros', () {
      expect(validGtin('4740489001545'), isNull);
      expect(validGtin('12345'), isNull);
      expect(validGtin('00000000'), isNull);
    });

    test('expands UPC-E before it is used as a key', () {
      expect(expandUpcE('04252614'), '042100005264');
      expect(productCode('04252614', BarcodeFormat.upcE), '042100005264');
      expect(productCode('4740489001544', BarcodeFormat.ean13), isNotNull);
      expect(productCode('4740489001545', BarcodeFormat.ean13), isNull);
    });
  });

  group('parseDecimal', () {
    test('accepts a comma or a point', () {
      expect(parseDecimal('0,43', maxDecimals: 2), '0.43');
      expect(parseDecimal(' 5.75 ', maxDecimals: 2), '5.75');
      expect(parseDecimal('3', maxDecimals: 2), '3');
    });

    test('does not guess at thousands marks or odd input', () {
      for (final text in [
        '1,280',
        '1.234,56',
        '',
        '-1',
        '0',
        '2.',
        ',5',
        'a',
      ]) {
        expect(parseDecimal(text, maxDecimals: 2), isNull, reason: text);
      }
    });

    test('follows the currency and the unit', () {
      expect(priceError('1,280', 'JPY', required: true), isNotNull);
      expect(priceError('1280', 'JPY', required: true), isNull);
      expect(priceError('1,280', 'KWD', required: true), isNull);
      expect(quantityError('1,000', UnitType.gram, required: true), isNotNull);
      expect(quantityError('1,5', UnitType.litre, required: true), isNull);
      expect(priceError('', 'EUR', required: false), isNull);
      expect(priceError('', 'EUR', required: true), isNotNull);
    });
  });

  group('api address', () {
    test('adds /api/v1 once', () {
      expect(
        apiRootFrom('http://10.0.2.2:47318'),
        'http://10.0.2.2:47318/api/v1',
      );
      expect(apiRootFrom('https://x.test/api/v1/'), 'https://x.test/api/v1');
    });

    test('allows plain http only when cleartext is allowed', () {
      final url = apiRootFrom(localApiUrl);
      expect(apiBaseUrlProblem(url, allowCleartext: true), isNull);
      expect(apiBaseUrlProblem(url, allowCleartext: false), isNotNull);
      expect(
        apiBaseUrlProblem('https://x.test', allowCleartext: false),
        isNull,
      );
    });
  });

  test('API dates are UTC with no zone suffix', () {
    final time = parseApiDate('2026-12-14T11:05:00');
    expect(time, DateTime.utc(2026, 12, 14, 11, 5));
    expect(formatApiDate(time), '2026-12-14T11:05:00');
    expect(parseApiDate('2026-12-14T13:05:00+02:00'), time);
    expect(formatAmount(2.3, 'EUR'), '2.30');
    expect(formatAmount(14.5833, 'EUR'), '14.58');
    expect(formatAmount(1234.5678, 'JPY'), '1235');
    expect(formatAmount(1.23456, 'KWD'), '1.235');
  });

  // The same cases as GtinTests.cs on the server: change both together.
  test('a product code is a GTIN outside the own-use ranges', () {
    const cases = {
      '4740489001544': true, // EAN-13, Estonia
      '6438207011873': true, // EAN-13, Finland
      '036000291452': true, // UPC-A, number system 0
      '50457403': true, // EAN-8
      '9780306406157': true, // ISBN
      '04740489001544': true, // the 14-digit form of the first
      '4740489001545': false, // wrong check digit
      '2012345678903': false, // in-store, prefix 20
      '212345678992': false, // UPC-A number system 2
      '412345678903': false, // UPC-A number system 4
      '512345678900': false, // coupon
      '9900000000004': false, // coupon
      '20000004': false, // EAN-8 in-store
      '0000050457403': false, // a shop's own number written long
      '000050457403': false, // the same as a scanner may report it
      '123': false,
    };
    for (final MapEntry(:key, :value) in cases.entries) {
      expect(isProductCode(key), value, reason: key);
      // Refused for the range, not for a slip in the digits.
      if (!value && key != '123' && key != '4740489001545') {
        expect(validGtin(key), isNotNull, reason: key);
      }
    }
  });

  test(
    'a typed or pasted product barcode is refused, with why, when it cannot be one',
    () {
      // Wrong check digit, wrong length, text, and a shop's own number.
      expect(
        productBarcodeError('4740489001545'),
        contains('not a valid UPC or EAN'),
      );
      expect(productBarcodeError('12345'), contains('not a valid UPC or EAN'));
      expect(
        productBarcodeError('0287473 000-43000-09171'),
        contains('not a valid UPC or EAN'),
      );
      expect(
        productBarcodeError('2012345678903'),
        contains('definitely not a UPC'),
      );
      // Spaces and dashes are allowed; empty is left to the form.
      expect(productBarcodeError('4 740489 001544'), isNull);
      expect(productBarcodeError(''), isNull);
    },
  );
}

void imperialSizeTests() {
  group('usSize', () {
    test('the 15 oz can is 425.24 g', () {
      expect(usSize(425.24, UnitType.gram), '15 oz');
      expect(formatSize(425.24, UnitType.gram, imperial: true), '15 oz');
      expect(formatSize(425.24, UnitType.gram), '425.24 g');
    });
    test('weights go to pounds from 2 lb', () {
      expect(usSize(1, UnitType.kilogram), '2.2 lb');
      expect(usSize(1500, UnitType.gram), '3.31 lb');
    });
    test('volumes read in fl oz, then gallons', () {
      expect(usSize(355, UnitType.millilitre), '12 fl oz');
      expect(usSize(4, UnitType.litre), '1.06 gal');
    });
    test('pieces and unknown units are left as they are', () {
      expect(formatSize(6, UnitType.piece, imperial: true), '6 pcs');
    });
  });
}
