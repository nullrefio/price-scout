import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/models/capture.dart';
import 'package:nullref_inflation/utils/batch_review.dart';
import 'package:nullref_inflation/utils/gtin.dart';
import 'package:nullref_inflation/widgets/entry_form.dart';

import 'support/fakes.dart';

/// Deposits, and a tag code that is not the package's.
void main() {
  CaptureFields send(EntryController entry) =>
      entry.toFields(includeProduct: false);

  test('a deposit goes apart from the price', () {
    final entry = EntryController()
      ..price.text = '1,35'
      ..currency.text = 'EUR'
      ..deposit.text = '0,10';

    expect((send(entry).price, send(entry).depositAmount), ('1.35', '0.10'));
    expect(send(entry).toUpdateJson()['depositAmount'], 0.1);
  });

  test('emptying a deposit that was read says there is none', () {
    final entry = EntryController()
      ..fill(const CaptureFields(depositAmount: '0.10'))
      ..deposit.text = '';

    expect(send(entry).depositAmount, '0');
  });

  test('zero is sent as none; nothing entered is not sent', () {
    expect(send(EntryController()..deposit.text = '0,00').depositAmount, '0');
    expect(send(EntryController()).depositAmount, isNull);
  });

  test('two different real codes differ; a shop code never does', () {
    expect(barcodesDiffer('5000112683059', '5000112694895'), isTrue);
    expect(barcodesDiffer('5000112694765', '5000112694765'), isFalse);
    expect(barcodesDiffer('2012345678903', '5000112694895'), isFalse);
    expect(barcodesDiffer(null, '5000112694895'), isFalse);
  });

  test('a capture whose codes differ is not clean', () {
    Capture with_(String product) => Capture.fromJson({
      ...captureJson(status: 'AwaitingVerification'),
      'scannedBarcode': '5000112683059',
      'productBarcode': product,
      'name': 'Sprite',
      'reviewReasons': <String>[],
    });

    expect(isClean(with_('5000112683059')), isTrue);
    expect(isClean(with_('5000112694895')), isFalse);
  });
}
