import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// EXIF tags: when the picture was taken, and the zone it was taken in.
const int _dateTimeOriginal = 0x9003;
const int _offsetTimeOriginal = 0x9011;

/// What a picked image turns into. [jpeg] is null when the file is a JPEG
/// already. [takenAt] (UTC) is null when the image does not say, and
/// [utcOffsetMinutes] is null when it does not say its zone.
typedef GalleryImage = ({
  Uint8List? jpeg,
  DateTime? takenAt,
  int? utcOffsetMinutes,
});

/// Null when [bytes] are not an image.
GalleryImage? readGalleryImage(Uint8List bytes, {required DateTime now}) {
  try {
    if (img.JpegDecoder().isValidFile(bytes)) {
      final time = _takenAt(img.decodeJpgExif(bytes), now);
      return (jpeg: null, takenAt: time.$1, utcOffsetMinutes: time.$2);
    }
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return null;
    return (
      jpeg: img.encodeJpg(decoded, quality: 95),
      takenAt: null,
      utcOffsetMinutes: null,
    );
  } catch (_) {
    // A damaged file makes the decoder throw.
    return null;
  }
}

(DateTime?, int?) _takenAt(img.ExifData? exif, DateTime now) {
  final text = exif?.exifIfd[_dateTimeOriginal]?.toString() ?? '';
  final match = RegExp(
    r'^(\d{4}):(\d{2}):(\d{2}) (\d{2}):(\d{2}):(\d{2})',
  ).firstMatch(text);
  if (match == null) return (null, null);
  final p = [for (var i = 1; i <= 6; i++) int.parse(match.group(i)!)];
  final zone = RegExp(
    r'^([+-])(\d{2}):(\d{2})',
  ).firstMatch(exif?.exifIfd[_offsetTimeOriginal]?.toString() ?? '');
  int? offset;
  DateTime taken;
  if (zone != null) {
    final minutes = int.parse(zone[2]!) * 60 + int.parse(zone[3]!);
    offset = zone[1] == '-' ? -minutes : minutes;
    taken = DateTime.utc(
      p[0],
      p[1],
      p[2],
      p[3],
      p[4],
      p[5],
    ).subtract(Duration(minutes: offset));
  } else {
    // No zone recorded: the phone's own, as of that date.
    taken = DateTime(p[0], p[1], p[2], p[3], p[4], p[5]).toUtc();
  }
  // A camera with an unset clock is not believed.
  if (p[0] < 2000 || taken.isAfter(now.add(const Duration(minutes: 5)))) {
    return (null, null);
  }
  return (taken, offset);
}
