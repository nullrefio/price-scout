import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:nullref_inflation/utils/gallery_image.dart';

void main() {
  final now = DateTime.utc(2026, 12, 16, 8);

  Uint8List jpeg([Map<int, String> exif = const {}]) {
    final picture = img.Image(width: 4, height: 4);
    for (final tag in exif.entries) {
      picture.exif.exifIfd[tag.key] = img.IfdValueAscii(tag.value);
    }
    return img.encodeJpg(picture);
  }

  test('the time and zone come from the image', () {
    final read = readGalleryImage(
      jpeg({0x9003: '2026:12:12 14:05:09', 0x9011: '+02:00'}),
      now: now,
    )!;

    expect(read.takenAt, DateTime.utc(2026, 12, 12, 12, 5, 9));
    expect(read.utcOffsetMinutes, 120);
    expect(read.jpeg, isNull);
  });

  test('without a zone the time is the phone\'s local time', () {
    final read = readGalleryImage(
      jpeg({0x9003: '2026:12:12 14:05:09'}),
      now: now,
    )!;

    expect(read.takenAt, DateTime(2026, 12, 12, 14, 5, 9).toUtc());
    expect(read.utcOffsetMinutes, isNull);
  });

  test('no date, a future date or an unset clock gives no time', () {
    for (final date in [null, '2030:01:01 00:00:00', '1970:01:01 00:00:00']) {
      final read = readGalleryImage(jpeg({0x9003: ?date}), now: now)!;

      expect(read.takenAt, isNull, reason: '$date');
    }
  });

  test('a PNG is turned into a JPEG', () {
    final read = readGalleryImage(
      img.encodePng(img.Image(width: 4, height: 4)),
      now: now,
    )!;

    expect(img.JpegDecoder().isValidFile(read.jpeg!), isTrue);
  });

  test('something else is not an image', () {
    expect(
      readGalleryImage(Uint8List.fromList('hello'.codeUnits), now: now),
      isNull,
    );
    expect(readGalleryImage(Uint8List(0), now: now), isNull);
  });
}
