import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/services/label_reader.dart';
import 'package:nullref_inflation/utils/barcode_detection.dart';
import 'package:nullref_inflation/utils/tag_codes.dart';

import 'support/label_fixtures.dart';

void main() {
  shopTagCodeTests();
  group('pickTagCodes', () {
    const package = '5000157024671';

    test('one barcode on the tag is the shelf code', () {
      expect(pickTagCodes(['6438207011873'], margarineTag()), (
        shelf: '6438207011873',
        package: null,
      ));
    });

    test('a second barcode in the shot is the package', () {
      expect(pickTagCodes([package, '6438207011873'], margarineTag()), (
        shelf: '6438207011873',
        package: package,
      ));
    });

    test('matches a code reported in another GTIN form', () {
      expect(pickTagCodes([package, '000050457403'], mustardTag()), (
        shelf: '000050457403',
        package: package,
      ));
    });

    test('the same number on tag and package fills both', () {
      expect(pickTagCodes(['6438207011873', '6438207011873'], margarineTag()), (
        shelf: '6438207011873',
        package: '6438207011873',
      ));
    });

    test('with both numbers printed, the one by the unit price is the tag', () {
      final lines = [...margarineTag(), ocrLine(package, 425, 200, 720, 230)];

      expect(pickTagCodes([package, '6438207011873'], lines), (
        shelf: '6438207011873',
        package: package,
      ));
    });

    test('a unit price read without its slash still marks the tag', () {
      final lines = [
        ocrLine('6 438207 011873', 260, 100, 640, 130),
        ocrLine('4740489001544', 190, 615, 515, 645),
        ocrLine('0,43 EURTÜKK', 505, 465, 830, 500),
      ];

      expect(pickTagCodes(['6438207011873', '4740489001544'], lines), (
        shelf: '4740489001544',
        package: '6438207011873',
      ));
    });

    test('only the package barcode decoded is not taken for the tag', () {
      expect(pickTagCodes([package], margarineTag()), (
        shelf: null,
        package: package,
      ));
    });

    test('two codes that cannot be told apart are both left out', () {
      expect(pickTagCodes([package, '6438207011873'], const []), (
        shelf: null,
        package: null,
      ));
    });

    test('one code with no text is the shelf code, and none is nothing', () {
      expect(pickTagCodes([package], const []), (
        shelf: package,
        package: null,
      ));
      expect(pickTagCodes(const [], margarineTag()), (
        shelf: null,
        package: null,
      ));
    });
  });
}

/// The Durkee tag from a real phone (2026-12-19): the phone decoded the
/// package's UPC-A and the tag's Code 128 `0086620000`, and kept only the UPC.
void shopTagCodeTests() {
  group('shopTagCode', () {
    const upc = DetectedCode('041500220222', 'upcA');
    const tag = DetectedCode('0086620000', 'code128');

    test('a Code 128 beside a product code is the tag\'s own barcode', () {
      expect(DeviceLabelReader.shopTagCode([upc, tag]), '0086620000');
    });

    test('with no product code in the shot it is left alone', () {
      expect(DeviceLabelReader.shopTagCode([tag]), isNull);
    });

    test('two different Code 128s cannot be told apart', () {
      const other = DetectedCode('1234567890', 'code128');
      expect(DeviceLabelReader.shopTagCode([upc, tag, other]), isNull);
    });

    test('a QR code or a Code 128 with letters is not taken', () {
      const qr = DetectedCode('0086620000', 'qrCode');
      const text = DetectedCode('AB-12345', 'code128');
      expect(DeviceLabelReader.shopTagCode([upc, qr, text]), isNull);
    });

    test('a Code 128 that is itself a valid GTIN stays a product code', () {
      const gtin = DetectedCode('4740489001544', 'code128');
      expect(DeviceLabelReader.shopTagCode([upc, gtin]), isNull);
    });
  });
}
