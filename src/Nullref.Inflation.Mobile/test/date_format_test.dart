import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/utils/formatters.dart';

void main() {
  // Built in local time so the test holds in any time zone.
  final afternoon = DateTime(2026, 12, 18, 14, 5).toUtc();
  final morning = DateTime(2026, 12, 18, 9, 7).toUtc();

  test('uses the 24-hour clock when the phone does', () {
    expect(
      formatDateTimeWith(afternoon, use24Hour: true),
      '18 Dec 2026, 14:05',
    );
    expect(formatDateTimeWith(morning, use24Hour: true), '18 Dec 2026, 09:07');
  });

  test('uses the 12-hour clock when the phone does', () {
    expect(
      formatDateTimeWith(afternoon, use24Hour: false),
      '18 Dec 2026, 2:05 PM',
    );
    expect(
      formatDateTimeWith(morning, use24Hour: false),
      '18 Dec 2026, 9:07 AM',
    );
  });
}
