import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/services/batch_camera.dart';

void main() {
  test('the camera opens at 1.5x', () => expect(startZoom, 1.5));

  test('a lens that reaches 1.5x gets 1.5x', () {
    expect(clampZoom(startZoom, 1, 8), 1.5);
  });

  test('a lens that tops out below 1.5x gets its maximum', () {
    expect(clampZoom(startZoom, 1, 1.2), 1.2);
  });

  test('a lens that starts above 1.5x gets its minimum', () {
    expect(clampZoom(startZoom, 2.5, 10), 2.5);
  });

  test('pinching out and in stays within the lens range', () {
    expect(clampZoom(2.0 * 10, 1, 8), 8);
    expect(clampZoom(2.0 * 0.1, 1, 8), 1);
  });
}
