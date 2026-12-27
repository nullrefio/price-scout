import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../screens/scanner_screen.dart';
import '../utils/barcode_detection.dart';
import '../utils/gtin.dart';
import '../utils/tag_codes.dart';

/// The barcodes the phone decoded from a shelf-tag photo.
class LabelScan {
  const LabelScan({this.shelfCode, this.packageCode, this.detected = const []});

  /// The tag's barcode, or null when none was decoded.
  final String? shelfCode;

  /// The package's barcode, when the product was in the shot and could be
  /// told from the tag's.
  final String? packageCode;

  /// Every barcode decoded, for the server.
  final List<DetectedCode> detected;
}

/// Reads a shelf-tag photo on the phone. Behind an interface so widget tests
/// need no camera or ML Kit.
abstract class LabelReader {
  /// Never throws: what could not be read is left empty.
  Future<LabelScan> read(File photo);
}

/// ML Kit's text as [OcrLine]s.
List<OcrLine> ocrLinesFrom(RecognizedText text) {
  OcrBox box(ui.Rect r) => OcrBox(r.left, r.top, r.right, r.bottom);
  return [
    for (final block in text.blocks)
      for (final line in block.lines) OcrLine(line.text, box(line.boundingBox)),
  ];
}

/// Decodes the barcodes with `mobile_scanner`, on the phone. ML Kit's text is
/// read only when there is a barcode to tell apart.
class DeviceLabelReader implements LabelReader {
  @override
  Future<LabelScan> read(File photo) async {
    final detected = await _orEmpty(() => decodeBarcodes(photo));
    final codes = productCodes(detected);
    if (codes.isEmpty) return LabelScan(detected: detected);
    final lines = await _orEmpty(() => recognizeText(photo));
    var (:shelf, :package) = pickTagCodes(codes, lines);
    final shop = shopTagCode(detected);
    if (shop != null) {
      // The tag's own barcode is the Code 128, so a product code that was
      // taken for the tag's, with nothing printed to say otherwise, is the
      // package's.
      package ??= shelf;
      shelf = shop;
    }
    return LabelScan(
      shelfCode: shelf,
      packageCode: package,
      detected: detected,
    );
  }

  /// A tag's own barcode that is not a GTIN: some tags print a shop-only
  /// number as a Code 128 (`0086620000` on a Durkee tag whose UPC was
  /// `041500220222`). Packaging never carries one, so with a product code in
  /// the shot and exactly one such code, it is the tag's. Null otherwise.
  static String? shopTagCode(List<DetectedCode> detected) {
    if (productCodes(detected).isEmpty) return null;
    final found = {
      for (final code in detected)
        if (code.format == 'code128' &&
            validGtin(code.value) == null &&
            RegExp(r'^\d{6,20}$').hasMatch(code.value))
          code.value,
    };
    return found.length == 1 ? found.single : null;
  }

  /// The product codes among [detected], once for each place one was seen.
  static List<String> productCodes(List<DetectedCode> detected) => [
    for (final code in detected)
      if (validGtin(code.value) != null) code.value,
  ];

  /// A part that cannot be read leaves the person to type or scan it.
  static Future<List<T>> _orEmpty<T>(Future<List<T>> Function() read) async {
    try {
      return await read();
    } catch (_) {
      return const [];
    }
  }

  static Future<List<OcrLine>> recognizeText(File photo) async {
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      return ocrLinesFrom(
        await recognizer.processImage(InputImage.fromFilePath(photo.path)),
      );
    } finally {
      await recognizer.close();
    }
  }

  /// Every barcode in the photo, from as many looks as it takes to find two
  /// product codes, within the time allowed.
  static Future<List<DetectedCode>> decodeBarcodes(File photo) async {
    final controller = MobileScannerController(formats: photoFormats);
    final work = await Directory.systemTemp.createTemp('barcodes');
    ui.Image? image;
    try {
      return await detectBarcodes((pass) async {
        if (pass.isAsTaken) {
          return _analyze(controller, photo.path);
        }
        final source = image ??= await _load(photo);
        final (file, scale) = await _render(source, pass, work);
        return [
          for (final code in await _analyze(controller, file.path))
            pass.toPhoto(
              code,
              source.width.toDouble(),
              source.height.toDouble(),
              scale,
            ),
        ];
      }, enough: (found) => productCodes(found).length >= 2);
    } finally {
      image?.dispose();
      await controller.dispose();
      try {
        await work.delete(recursive: true);
      } on FileSystemException {
        // The system empties its temporary folder.
      }
    }
  }

  static Future<ui.Image> _load(File photo) async {
    final codec = await ui.instantiateImageCodec(await photo.readAsBytes());
    try {
      return (await codec.getNextFrame()).image;
    } finally {
      codec.dispose();
    }
  }

  /// The part of [source] that [pass] looks at, as a file the scanner can
  /// read, and its pixels per photo pixel.
  static Future<(File, double)> _render(
    ui.Image source,
    ScanPass pass,
    Directory into,
  ) async {
    final crop = ui.Rect.fromLTWH(
      pass.left * source.width,
      pass.top * source.height,
      pass.width * source.width,
      pass.height * source.height,
    );
    final scale = min(1.0, pass.maxEdge! / max(crop.width, crop.height));
    final width = (crop.width * scale).round();
    final height = (crop.height * scale).round();
    final turned = pass.quarterTurns.isOdd;
    final outWidth = turned ? height : width;
    final outHeight = turned ? width : height;
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder)
      ..translate(outWidth / 2, outHeight / 2)
      ..rotate(pass.quarterTurns * pi / 2)
      ..drawImageRect(
        source,
        crop,
        ui.Rect.fromLTWH(-width / 2, -height / 2, width * 1.0, height * 1.0),
        ui.Paint()..filterQuality = ui.FilterQuality.medium,
      );
    final picture = recorder.endRecording();
    final drawn = await picture.toImage(outWidth, outHeight);
    try {
      final png = await drawn.toByteData(format: ui.ImageByteFormat.png);
      final file = File('${into.path}/${scanPasses.indexOf(pass)}.png');
      await file.writeAsBytes(png!.buffer.asUint8List());
      return (file, scale);
    } finally {
      drawn.dispose();
      picture.dispose();
    }
  }

  static Future<List<DetectedCode>> _analyze(
    MobileScannerController controller,
    String path,
  ) async {
    final capture = await controller.analyzeImage(path, formats: photoFormats);
    return [
      for (final barcode in capture?.barcodes ?? const <Barcode>[])
        ?detectedCode(barcode),
    ];
  }

  /// A decoded barcode with the box around its corners. A product code is in
  /// its usual form; anything else is kept as read.
  static DetectedCode? detectedCode(Barcode barcode) {
    final value =
        productCode(barcode.rawValue, barcode.format) ?? barcode.rawValue;
    if (value == null || value.isEmpty || value.length > 64) return null;
    final xs = [for (final c in barcode.corners) c.dx];
    final ys = [for (final c in barcode.corners) c.dy];
    final left = xs.isEmpty ? 0.0 : xs.reduce(min);
    final top = ys.isEmpty ? 0.0 : ys.reduce(min);
    return DetectedCode(
      value,
      barcode.format.name,
      left: left,
      top: top,
      width: xs.isEmpty ? barcode.size.width : xs.reduce(max) - left,
      height: ys.isEmpty ? barcode.size.height : ys.reduce(max) - top,
    );
  }
}
