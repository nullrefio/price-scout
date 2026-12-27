import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/models/award_level.dart';

void main() {
  test('a level is earned on reaching its number of scans', () {
    expect(currentAward(9), isNull);
    expect(currentAward(10)?.name, 'Window Shopper');
    expect(currentAward(499)?.name, 'Price Sleuth');
    expect(nextAward(10)?.scans, 50);
  });

  test('nothing is ahead of the top level', () {
    expect(currentAward(1000)?.name, 'Inflation Oracle');
    expect(nextAward(1000), isNull);
  });
}
