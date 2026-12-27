import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/models/capture.dart';
import 'package:nullref_inflation/models/constants.dart';
import 'package:nullref_inflation/models/paged.dart';
import 'package:nullref_inflation/models/price_trend.dart';
import 'package:nullref_inflation/models/product.dart';
import 'package:nullref_inflation/models/store.dart';
import 'package:nullref_inflation/screens/fix_capture_screen.dart';

import 'support/fakes.dart';

void main() {
  test('reads the capture model and its nulls', () {
    final capture = Capture.fromJson(captureJson());
    expect(capture.status, CaptureStatus.needsReview);
    expect(capture.unit, UnitType.piece);
    expect(capture.observedAt, DateTime.utc(2026, 12, 14, 11, 5));
    expect(capture.name, isNull);
    expect(capture.reviewReasons, hasLength(1));
    expect(
      Capture.fromJson(captureJson(status: 'SomethingNew')).status,
      CaptureStatus.unknown,
    );
  });

  test('a server capture fills the correction form without losing values', () {
    final fields = fieldsOf(Capture.fromJson(captureJson()));
    expect(fields.price, '2.60');
    expect(fields.quantity, '6');
    expect(fields.toUpdateJson(), {
      'scannedBarcode': '4740489001544',
      'productBarcode': null,
      'price': 2.6,
      'depositAmount': null,
      'currencyCode': 'EUR',
      'priceType': 'Regular',
      'name': null,
      'nameEn': null,
      'brand': null,
      'quantity': 6,
      'unit': 'Piece',
      'unitPriceLabel': 0.43,
    });
  });

  test('the verified tag flag survives the phone\'s cache', () {
    final store = Store.fromJson({
      ...storeJson,
      'tagBarcodeIsProductCode': true,
    });
    final kept = StoreRef.fromJson(
      StoreRef.fromStore(Store.fromJson(store.toJson())).toJson(),
    );

    expect(kept.tagBarcodeIsProductCode, isTrue);
    expect(Store.fromJson(storeJson).tagBarcodeIsProductCode, isNull);
  });

  test('how a photo was taken survives the queue and is sent', () {
    const fields = CaptureFields(scannedBarcode: '4740489001544');
    final kept = CaptureFields.fromJson(
      fields.withUploadMode('batch').toFormFields(),
    );

    expect(kept.toFormFields()['uploadMode'], 'batch');
    expect(kept.toUpdateJson(), isNot(contains('uploadMode')));
  });

  test('entered fields survive the queue file', () {
    const fields = CaptureFields(
      price: '2.30',
      currencyCode: 'EUR',
      priceType: PriceType.loyalty,
      quantity: '400',
      unit: UnitType.gram,
    );
    final read = CaptureFields.fromJson(fields.toFormFields());
    expect(read.toFormFields(), fields.toFormFields());
    expect(fields.toFormFields(), isNot(contains('name')));
  });

  test('never puts two countries, currencies or units in one series', () {
    PriceTrendPoint point(
      String month,
      String country,
      String currency,
      String unit,
    ) => PriceTrendPoint.fromJson({
      'month': month,
      'countryCode': country,
      'currencyCode': currency,
      'unit': unit,
      'medianUnitPrice': 5.75,
      'observationCount': 2,
      'packSize': 0.5,
    });
    final series = groupSeries([
      point('2026-12-01', 'EE', 'EUR', 'Kilogram'),
      point('2026-11-01', 'EE', 'EUR', 'Kilogram'),
      point('2026-12-01', 'FI', 'EUR', 'Kilogram'),
      point('2026-12-01', 'EE', 'SEK', 'Kilogram'),
      point('2026-12-01', 'EE', 'EUR', 'Piece'),
    ]);
    expect(series, hasLength(4));
    expect(series.first.points.map((p) => p.month.month), [11, 12]);
  });

  test('a page knows whether there is more', () {
    Paged<int> page(Map<String, dynamic> json) => Paged.fromJson(
      json,
      (item) => item['n'] as int,
      pageNumber: 1,
      pageSize: 2,
    );
    const two = [
      {'n': 1},
      {'n': 2},
    ];
    expect(page({'items': two}).hasMore, isTrue);
    expect(page({'items': two, 'totalPages': 1}).hasMore, isFalse);
    expect(page({'items': <Object>[]}).hasMore, isFalse);
  });

  test('the package barcode travels in the form and the update', () {
    const fields = CaptureFields(
      scannedBarcode: '0000050457403',
      productBarcode: '8715700017006',
    );
    expect(fields.toFormFields(), {
      'scannedBarcode': '0000050457403',
      'productBarcode': '8715700017006',
    });
    expect(
      CaptureFields.fromJson(fields.toFormFields()).productBarcode,
      '8715700017006',
    );
    expect(
      Capture.fromJson({
        ...captureJson(),
        'productBarcode': '8715700017006',
      }).productBarcode,
      '8715700017006',
    );
  });

  test(
    'a store keeps its shelf code scope through the cache and the queue',
    () {
      final store = Store.fromJson(storeJson);
      expect(store.shelfCodeScope, 'chain:EE:SELVER');
      expect(Store.fromJson(store.toJson()).shelfCodeScope, 'chain:EE:SELVER');
      final ref = StoreRef.fromJson(StoreRef.fromStore(store).toJson());
      expect(ref.shelfCodeScope, 'chain:EE:SELVER');
    },
  );

  test('reads catalog pages', () {
    final page = CatalogPage.fromJson({
      'items': [eggsJson],
      'cursor': 'abc',
      'hasMore': true,
    }, Product.fromJson);
    expect(page.items.single.grade, 'M');
    expect(page.items.single.nameEn, 'Free-range chicken eggs');
    expect(page.cursor, 'abc');
    expect(page.hasMore, isTrue);
    final last = CatalogPage.fromJson({
      'items': <Object>[],
      'cursor': null,
      'hasMore': false,
    }, ShelfCode.fromJson);
    expect(last.items, isEmpty);
    expect(last.hasMore, isFalse);
  });

  group('store address line', () {
    Store store(Map<String, dynamic> extra) =>
        Store.fromJson({...storeJson, ...extra});

    test('none without a street address', () {
      expect(store({'postalCode': '10117'}).addressLine, isNull);
      expect(store({'address': '  '}).addressLine, isNull);
    });

    test('the US and Canada put the postcode after the state', () {
      expect(
        store({
          'address': '1301 2nd Ave',
          'city': 'Seattle',
          'state': 'Washington',
          'postalCode': '98101',
          'countryCode': 'US',
        }).addressLine,
        '1301 2nd Ave, Seattle, Washington 98101',
      );
    });

    test('elsewhere the postcode comes before the city', () {
      expect(
        store({
          'address': 'Narva mnt 7',
          'city': 'Tallinn',
          'state': null,
          'postalCode': '10117',
        }).addressLine,
        'Narva mnt 7, 10117 Tallinn',
      );
    });

    test('Britain and Ireland put it last, and a missing part is left out', () {
      expect(
        store({
          'address': '5 High St',
          'city': 'Leeds',
          'state': null,
          'postalCode': 'LS1 4AB',
          'countryCode': 'GB',
        }).addressLine,
        '5 High St, Leeds, LS1 4AB',
      );
      expect(
        store({
          'address': '5 High St',
          'city': 'Leeds',
          'state': null,
          'countryCode': 'GB',
        }).addressLine,
        '5 High St, Leeds',
      );
    });

    test('survives the offline copy', () {
      final again = Store.fromJson(
        store({'address': 'Narva mnt 7', 'postalCode': '10117'}).toJson(),
      );
      expect(again.address, 'Narva mnt 7');
      expect(again.postalCode, '10117');
    });
  });
}
