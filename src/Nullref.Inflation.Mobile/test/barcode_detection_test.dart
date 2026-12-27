import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/utils/barcode_detection.dart';

const cola = '5000112694765';

DetectedCode code(double left, double top, [String value = cola]) =>
    DetectedCode(value, 'ean13', left: left, top: top, width: 200, height: 80);

void main() {
  test('the looks go from the file to parts and turns, in order', () {
    expect(scanPasses.first.isAsTaken, isTrue);
    expect(scanPasses.skip(1).every((p) => p.maxEdge == 2400), isTrue);
    expect(scanPasses.map((p) => p.quarterTurns), [0, 0, 0, 0, 0, 0, 1, 2]);
  });

  test('one code seen by several looks is kept once, and the same number '
      'elsewhere is another', () async {
    var looks = 0;
    final found = await detectBarcodes((pass) async {
      looks++;
      return switch (looks) {
        1 => [code(100, 100)],
        2 => [code(104, 97)],
        3 => [code(900, 1200)],
        _ => [],
      };
    }, enough: (found) => found.length >= 2);

    expect(found.map((c) => c.left), [100, 900]);
    expect(looks, 3);
  });

  test(
    'a failed look is skipped, and every look is tried for one code',
    () async {
      var looks = 0;
      final found = await detectBarcodes((pass) async {
        if (++looks == 2) throw StateError('no decoder');
        return [code(100, 100)];
      }, enough: (found) => found.length >= 2);

      expect(found, hasLength(1));
      expect(looks, scanPasses.length);
    },
  );

  test('later looks stop when the time is spent', () async {
    var now = DateTime.utc(2026);
    var looks = 0;
    await detectBarcodes(
      (pass) async {
        looks++;
        now = now.add(const Duration(seconds: 3));
        return [];
      },
      enough: (_) => false,
      clock: () => now,
    );

    expect(looks, 2);
  });

  test('a box found in a turned or cropped look is placed on the photo', () {
    // A 1000 x 2000 photo, with a code at 100..300 across, 400..480 down.
    void expectPlaced(ScanPass pass, DetectedCode seen, double scale) {
      final placed = pass.toPhoto(seen, 1000, 2000, scale);
      expect(
        (placed.left, placed.top, placed.width, placed.height),
        (100, 400, 200, 80),
        reason: 'turns ${pass.quarterTurns}',
      );
    }

    DetectedCode at(double l, double t, double w, double h) =>
        DetectedCode(cola, 'ean13', left: l, top: t, width: w, height: h);

    expectPlaced(const ScanPass(quarterTurns: 1), at(1520, 100, 80, 200), 1);
    expectPlaced(const ScanPass(quarterTurns: 2), at(700, 1520, 200, 80), 1);
    expectPlaced(const ScanPass(quarterTurns: 3), at(400, 700, 80, 200), 1);
    expectPlaced(
      const ScanPass(top: 0.1, height: 0.5),
      at(50, 100, 100, 40),
      0.5,
    );
  });

  test('the list for the server is JSON, and none is nothing', () {
    expect(detectedJson(const []), isNull);
    expect(
      detectedJson([code(1.4, 2.6)]),
      '[{"value":"5000112694765","format":"ean13","left":1,"top":3,'
      '"width":200,"height":80}]',
    );
  });
}
