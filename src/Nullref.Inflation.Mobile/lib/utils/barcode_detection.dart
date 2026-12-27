/// Finding every barcode in a photo: several looks at it, merged. Pure Dart, so
/// the order of the looks and the merging can be tested without a phone.
library;

import 'dart:convert';
import 'dart:math';

/// One decoded barcode, boxed in pixels of the photo.
class DetectedCode {
  const DetectedCode(
    this.value,
    this.format, {
    this.left = 0,
    this.top = 0,
    this.width = 0,
    this.height = 0,
  });

  final String value;
  final String format;
  final double left;
  final double top;
  final double width;
  final double height;

  double get _centerX => left + width / 2;
  double get _centerY => top + height / 2;

  /// The same printed code seen twice: the same number in about the same place.
  /// The same number somewhere else is another code, such as the can's beside
  /// the tag's.
  bool isSameAs(DetectedCode other) {
    if (value != other.value) return false;
    final reach = max(max(width, height), max(other.width, other.height));
    return (_centerX - other._centerX).abs() <= reach * 0.75 &&
        (_centerY - other._centerY).abs() <= reach * 0.75;
  }

  Map<String, dynamic> toJson() => {
    'value': value,
    'format': format,
    'left': left.round(),
    'top': top.round(),
    'width': width.round(),
    'height': height.round(),
  };
}

/// One look at the photo: a part of it, as fractions of its sides, turned
/// clockwise by [quarterTurns] and no longer than [maxEdge] pixels.
class ScanPass {
  const ScanPass({
    this.left = 0,
    this.top = 0,
    this.width = 1,
    this.height = 1,
    this.quarterTurns = 0,
    this.maxEdge,
  });

  final double left;
  final double top;
  final double width;
  final double height;
  final int quarterTurns;

  /// Null reads the file as it is.
  final int? maxEdge;

  bool get isAsTaken => maxEdge == null;

  /// [seen], found in this pass's image, in pixels of the photo. [scale] is
  /// pass pixels per photo pixel.
  DetectedCode toPhoto(
    DetectedCode seen,
    double photoWidth,
    double photoHeight,
    double scale,
  ) {
    final w = width * photoWidth * scale;
    final h = height * photoHeight * scale;
    // Undo the turn, then the scale, then the crop.
    final (x, y, boxWidth, boxHeight) = switch (quarterTurns % 4) {
      1 => (seen.top, h - seen.left - seen.width, seen.height, seen.width),
      2 => (
        w - seen.left - seen.width,
        h - seen.top - seen.height,
        seen.width,
        seen.height,
      ),
      3 => (w - seen.top - seen.height, seen.left, seen.height, seen.width),
      _ => (seen.left, seen.top, seen.width, seen.height),
    };
    return DetectedCode(
      seen.value,
      seen.format,
      left: left * photoWidth + x / scale,
      top: top * photoHeight + y / scale,
      width: boxWidth / scale,
      height: boxHeight / scale,
    );
  }
}

/// The looks, cheapest and likeliest first: the file, a smaller copy, four
/// overlapping parts enlarged against the whole, then turned.
const List<ScanPass> scanPasses = [
  ScanPass(),
  ScanPass(maxEdge: 2400),
  ScanPass(height: 0.6, maxEdge: 2400),
  ScanPass(top: 0.4, height: 0.6, maxEdge: 2400),
  ScanPass(width: 0.6, maxEdge: 2400),
  ScanPass(left: 0.4, width: 0.6, maxEdge: 2400),
  ScanPass(quarterTurns: 1, maxEdge: 2400),
  ScanPass(quarterTurns: 2, maxEdge: 2400),
];

/// Runs [scan] over the passes and keeps every code once. Stops when [enough]
/// is satisfied or [budget] is spent; the first pass always runs. A pass that
/// fails is skipped.
Future<List<DetectedCode>> detectBarcodes(
  Future<List<DetectedCode>> Function(ScanPass pass) scan, {
  required bool Function(List<DetectedCode> found) enough,
  Duration budget = const Duration(seconds: 4),
  DateTime Function() clock = DateTime.now,
}) async {
  final found = <DetectedCode>[];
  final started = clock();
  for (final pass in scanPasses) {
    if (!pass.isAsTaken && clock().difference(started) >= budget) break;
    try {
      for (final code in await scan(pass)) {
        if (!found.any(code.isSameAs)) found.add(code);
      }
    } catch (_) {}
    if (enough(found)) break;
  }
  return found;
}

/// [codes] as the capture's `detectedBarcodes`, or null when there are none.
/// The server takes twenty.
String? detectedJson(List<DetectedCode> codes) => codes.isEmpty
    ? null
    : jsonEncode([for (final code in codes.take(20)) code.toJson()]);
