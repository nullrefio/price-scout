import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nullref_inflation/models/constants.dart';
import 'package:nullref_inflation/models/product.dart';
import 'package:nullref_inflation/services/label_reader.dart';
import 'package:nullref_inflation/services/product_catalog.dart';
import 'package:nullref_inflation/utils/gtin.dart';
import 'package:nullref_inflation/utils/tag_codes.dart';
import 'package:path_provider/path_provider.dart';

/// Real ML Kit text recognition (which tells the tag's barcode apart) and `mobile_scanner` barcode decoding on the
/// three photos in `samples/labels`, on a device or emulator.
///
/// The photos are fetched over HTTP from the host, so they never go into the
/// app. Serve the folder before running, for example
/// `python -m http.server 47391 --directory ../../samples/labels`; an emulator
/// reaches the host at 10.0.2.2.
const String labelsUrl = String.fromEnvironment(
  'LABELS_URL',
  defaultValue: 'http://10.0.2.2:47391',
);

class Sample {
  const Sample(this.file, this.gtin);

  final String file;
  final String gtin;
}

const List<Sample> samples = [
  Sample('ee-voimix-margarine-400g.jpg', '6438207011873'),
  Sample('ee-linnu-talu-eggs-6.jpg', '4740489001544'),
  Sample('ee-heinz-mustard-240g.jpg', '0000050457403'),
];

Future<File> download(String name, Directory into) async {
  final client = HttpClient();
  try {
    final request = await client.getUrl(Uri.parse('$labelsUrl/$name'));
    final response = await request.close();
    if (response.statusCode != 200) {
      throw StateError('$name: HTTP ${response.statusCode}');
    }
    final file = File('${into.path}/$name');
    await response.pipe(file.openWrite());
    return file;
  } finally {
    client.close();
  }
}

/// The photo scaled as the app's camera service scales it: 2000 px on the
/// long edge. Saved as PNG, which both readers accept.
Future<File> downscaled(File photo) async {
  final codec = await ui.instantiateImageCodec(
    await photo.readAsBytes(),
    targetHeight: 2000,
  );
  final image = (await codec.getNextFrame()).image;
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File(photo.path.replaceAll('.jpg', '-2000.png'));
  await file.writeAsBytes(png!.buffer.asUint8List());
  return file;
}

void report(String name, List<OcrLine> lines, List<String> codes) {
  debugPrint('=== $name');
  for (final line in lines) {
    final b = line.box;
    debugPrint(
      '  "${line.text}" [${b.left.round()},${b.top.round()} '
      '${b.right.round()},${b.bottom.round()}]',
    );
  }
  debugPrint('  barcodes: $codes');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late Directory directory;

  setUpAll(() async {
    directory = await (await getTemporaryDirectory()).createTemp('labels');
  });

  tearDownAll(() => directory.delete(recursive: true));

  for (final sample in samples) {
    for (final small in [false, true]) {
      final name = '${sample.file}${small ? ' at 2000 px' : ''}';
      testWidgets('reads $name', (tester) async {
        await tester.runAsync(() async {
          var photo = await download(sample.file, directory);
          if (small) photo = await downscaled(photo);
          final lines = await DeviceLabelReader.recognizeText(photo);
          final codes = DeviceLabelReader.productCodes(
            await DeviceLabelReader.decodeBarcodes(photo),
          );
          report(name, lines, codes);

          // A scanner may report an EAN-13 with a leading 0 as its UPC-A
          // form; both are the same GTIN.
          expect(
            codes.map(normalizeGtin),
            contains(normalizeGtin(sample.gtin)),
            reason: 'barcode of $name',
          );
          expect(
            normalizeGtin(pickTagCodes(codes, lines).shelf!),
            normalizeGtin(sample.gtin),
          );
        });
      });
    }
  }

  testWidgets('the SQLite catalog works on the device', (tester) async {
    await tester.runAsync(() async {
      final catalog = SqliteProductCatalog('${directory.path}/catalog.db');
      await catalog.saveProductPage([
        const Product(
          productId: 'p1',
          gtin: '06438207011873',
          name: 'Margarine',
          quantity: 400,
          unit: UnitType.gram,
        ),
      ], 'c1');
      await catalog.saveShelfCodePage([
        const ShelfCode(
          code: '0000050457403',
          scopeKey: 'chain:EE:SELVER',
          gtin: '06438207011873',
          productId: 'p1',
        ),
      ], 's1');
      expect((await catalog.productByGtin('6438207011873'))?.quantity, 400);
      expect(
        (await catalog.productByShelfCode(
          'chain:EE:SELVER',
          '0000050457403',
        ))?.productId,
        'p1',
      );
      expect(await catalog.productCursor(), 'c1');
      await catalog.close();
    });
  });
}
