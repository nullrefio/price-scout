import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:nullref_inflation/utils/upload_photo.dart';

Uint8List jpeg(int width, int height) => Uint8List.fromList(
  img.encodeJpg(img.Image(width: width, height: height), quality: 90),
);

void main() {
  test(
    'a photo over the limit is made smaller, upright and in proportion',
    () async {
      final out = await forUpload(jpeg(5000, 3000));
      final decoded = img.decodeJpg(out!)!;
      expect((decoded.width, decoded.height), (4000, 2400));
    },
  );

  test('a tall photo is limited on its long side too', () async {
    final out = await forUpload(jpeg(3000, 5000));
    final decoded = img.decodeJpg(out!)!;
    expect((decoded.width, decoded.height), (2400, 4000));
  });

  test('a photo within the limit is left alone', () async {
    expect(await forUpload(jpeg(4000, 3000)), isNull);
  });

  test('a big photo within the limit is re-encoded at the same size', () async {
    final noisy = img.Image(width: 2000, height: 1500);
    var seed = 7;
    for (final p in noisy) {
      seed = (seed * 1103515245 + 12345) & 0x7fffffff;
      p.setRgb(seed & 255, (seed >> 8) & 255, (seed >> 16) & 255);
    }
    final original = Uint8List.fromList(img.encodeJpg(noisy, quality: 98));
    expect(original.length, greaterThan(recodeAbove));

    final out = await forUpload(original);

    expect(out!.length, lessThan(original.length));
    final decoded = img.decodeJpg(out)!;
    expect((decoded.width, decoded.height), (2000, 1500));
  });

  test('something that is not an image is left alone', () async {
    expect(await forUpload(Uint8List.fromList([1, 2, 3])), isNull);
  });

  test('capFile rewrites a large file and leaves a small one', () async {
    final dir = Directory.systemTemp.createTempSync('upload');
    addTearDown(() => dir.deleteSync(recursive: true));
    final large = File('${dir.path}/large.jpg')
      ..writeAsBytesSync(jpeg(5000, 3000));
    final small = File('${dir.path}/small.jpg')
      ..writeAsBytesSync(jpeg(800, 600));
    final smallBefore = small.readAsBytesSync();

    await capFile(large);
    await capFile(small);

    expect(img.decodeJpg(large.readAsBytesSync())!.width, 4000);
    expect(small.readAsBytesSync(), smallBefore);
  });
}
