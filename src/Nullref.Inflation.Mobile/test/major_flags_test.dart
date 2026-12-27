import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/models/capture.dart';
import 'package:nullref_inflation/utils/batch_review.dart';

import 'support/fakes.dart';

void main() {
  List<String> flags(Map<String, dynamic> changes) => majorFlags(
    Capture.fromJson({
      ...captureJson(status: 'AwaitingVerification'),
      'name': 'Eggs',
      'reviewReasons': <String>[],
      ...changes,
    }),
  );

  test('a normal price has none, whatever its translation or brand', () {
    expect(flags({}), isEmpty);
    expect(
      flags({
        'fieldChecks': {'nameEn': 'check', 'brand': 'check'},
      }),
      isEmpty,
    );
  });

  for (final (changes, flag) in <(Map<String, dynamic>, String)>[
    (
      {
        'fieldChecks': {'price': 'check'},
      },
      'price to check',
    ),
    (
      {
        'fieldChecks': {'deposit': 'check'},
      },
      'deposit to check',
    ),
    (
      {
        'fieldChecks': {'name': 'check'},
      },
      'name to check',
    ),
    ({'price': null}, 'no price'),
    ({'quantity': null}, 'no size'),
    ({'scannedBarcode': '2012345678903'}, 'product barcode needed'),
    ({'productBarcode': '5000112683059'}, 'barcodes differ'),
    (
      {
        'reviewReasons': ['The price is far from the usual one.'],
      },
      'please check',
    ),
  ]) {
    test('$flag stops a bulk accept', () {
      expect(flags(changes), contains(flag));
    });
  }

  test('lookReason says why a capture needs a look, and is empty when clean', () {
    Capture make(Map<String, dynamic> changes) => Capture.fromJson({
      ...captureJson(status: 'AwaitingVerification'),
      'name': 'Eggs',
      'reviewReasons': <String>[],
      ...changes,
    });
    expect(lookReason(make({})), isEmpty);
    expect(
      lookReason(
        make({
          'fieldChecks': {'price': 'check'},
        }),
      ),
      'Price to check',
    );
    // A sale or new-price date on the tag is no reason to look (decided
    // 2026-12-20).
    expect(
      lookReason(
        make({
          'priceType': 'Promotion',
          'tag': {'priceDate': '2026-12-21'},
        }),
      ),
      isEmpty,
    );
    // The server's own reason is shown on its own, not repeated here.
    expect(
      lookReason(
        make({
          'reviewReasons': ['The price is far from the usual one.'],
        }),
      ),
      isEmpty,
    );
  });

  group('price discrepancy', () {
    const sum =
        'Price divided by size is 5.75 per kilogram, but the label says 6.10.';
    Capture capture(Map<String, dynamic> changes) => Capture.fromJson({
      ...captureJson(status: 'NeedsReview'),
      'name': 'Cheese',
      'reviewReasons': <String>[],
      ...changes,
    });
    final marks = {'price': 'check', 'size': 'check'};

    test('only the sum not matching the tag is a discrepancy', () {
      final c = capture({
        'reviewReasons': [sum],
        'fieldChecks': marks,
      });
      expect(isPriceDiscrepancy(c), isTrue);
      final (:clean, :discrepancy, :amber) = splitForReview([c]);
      expect(clean, isEmpty);
      expect(discrepancy.length, 1);
      expect(amber, isEmpty);
    });

    test('anything else wrong keeps it in need a look', () {
      for (final changes in [
        {
          'reviewReasons': [sum, 'The price is far from the usual one.'],
        },
        {
          'reviewReasons': [sum],
          'price': null,
        },
        {
          'reviewReasons': [sum],
          'fieldChecks': {'currency': 'check'},
        },
        {
          'reviewReasons': ['The price is far from the usual one.'],
        },
      ]) {
        expect(
          isPriceDiscrepancy(capture(changes)),
          isFalse,
          reason: '$changes',
        );
      }
    });
  });

  test('a shelf item needs its barcode unless the tag\'s is trusted', () {
    final shelf = {
      'status': 'NeedsReview',
      'reviewReasons': ["Scan the product's barcode."],
    };

    expect(flags(shelf), contains('product barcode needed'));
    expect(flags({...shelf, 'tagBarcodeIsProductCode': true}), isEmpty);
  });
}
