import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// Longest side of the copy that is uploaded. About 12 MP, which is 4 to 6 MB
/// as a JPEG: enough to read several tags, and not the 15 to 20 MB of a 50 MP
/// sensor (measured 2026-12-18, Samsung A56).
const int uploadEdge = 4000;

/// JPEG quality of the uploaded copy. 85 keeps every pixel and halves the file
/// (measured 2026-12-19 on the three sample tags: 3.1 MB camera file -> 1.5 MB,
/// all three still read correctly). Grayscale saves only about 6% more, because
/// JPEG already stores colour at a quarter of the detail, so colour is kept.
const int uploadQuality = 85;

/// A photo within [uploadEdge] is re-encoded only when it is larger than this
/// many bytes, and the result is used only when it is smaller.
const int recodeAbove = 1200000;

/// The photo as it should be uploaded: null when [bytes] are not an image or
/// are small and compact enough already (nothing to change), else the same picture at
/// [edge] on its long side, upright, with the EXIF turn applied and the
/// metadata dropped. Runs on a separate isolate: a 50 MP decode takes seconds.
Future<Uint8List?> forUpload(Uint8List bytes, {int edge = uploadEdge}) =>
    compute(_capped, (bytes, edge));

/// Rewrites the file in place when it is larger than [edge]. A file that is
/// not an image is left alone.
Future<void> capFile(File file, {int edge = uploadEdge}) async {
  final bytes = await file.readAsBytes();
  if (await forUpload(bytes, edge: edge) case final capped?) {
    await file.writeAsBytes(capped, flush: true);
  }
}

Uint8List? _capped((Uint8List, int) args) {
  final (bytes, edge) = args;
  try {
    final decoder = img.findDecoderForData(bytes);
    final info = decoder?.startDecode(bytes);
    if (info == null) return null;
    final tooBig = max(info.width, info.height) > edge;
    if (!tooBig && bytes.length <= recodeAbove) return null;
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return null;
    final upright = img.bakeOrientation(decoded);
    final long = upright.width >= upright.height;
    final sized = tooBig
        ? img.copyResize(
            upright,
            width: long ? edge : null,
            height: long ? null : edge,
            interpolation: img.Interpolation.average,
          )
        : upright;
    final out = Uint8List.fromList(
      img.encodeJpg(sized, quality: uploadQuality),
    );
    // A file that is already compact stays as the camera made it.
    return !tooBig && out.length >= bytes.length ? null : out;
  } catch (_) {
    // A damaged file goes up as it is; the server decides.
    return null;
  }
}

/// How far around a tag the picture reaches, as a fraction of the tag's size.
const double tagMargin = 0.12;

/// The part of the photo inside [box] (fractions of the upright photo) and a
/// little around it, as a JPEG; null when [bytes] are not an image or the box
/// covers almost nothing. Runs on a separate isolate.
Future<Uint8List?> cropTag(Uint8List bytes, List<double> box) =>
    compute(_cropped, (bytes, box));

Uint8List? _cropped((Uint8List, List<double>) args) {
  final (bytes, box) = args;
  try {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return null;
    final upright = img.bakeOrientation(decoded);
    final (x, y, w, h) = (box[0], box[1], box[2], box[3]);
    int px(double fraction, int size) =>
        (fraction * size).round().clamp(0, size);
    final left = px(x - w * tagMargin, upright.width);
    final top = px(y - h * tagMargin, upright.height);
    final right = px(x + w * (1 + tagMargin), upright.width);
    final bottom = px(y + h * (1 + tagMargin), upright.height);
    if (right - left < 8 || bottom - top < 8) return null;
    final part = img.copyCrop(
      upright,
      x: left,
      y: top,
      width: right - left,
      height: bottom - top,
    );
    return Uint8List.fromList(img.encodeJpg(part, quality: 90));
  } catch (_) {
    return null;
  }
}
