/// Tells the shelf tag's barcode from the package's, using the text recognised
/// on the photo only to find the number printed on the tag. Nothing read from
/// the text is put in a field. Pure Dart, so it can be tested without a phone.
library;

import 'dart:math';

import 'gtin.dart';

/// A rectangle in image pixels, y growing downwards.
class OcrBox {
  const OcrBox(this.left, this.top, this.right, this.bottom);

  final double left;
  final double top;
  final double right;
  final double bottom;

  double get centerX => (left + right) / 2;
  double get centerY => (top + bottom) / 2;
}

/// One recognised line.
class OcrLine {
  const OcrLine(this.text, this.box);

  final String text;
  final OcrBox box;
}

/// An amount with a currency or per a unit, such as "0,43 EUR/TÜKK" or
/// "4,09/L". Only a shelf tag prints one, so it marks where the tag is.
final RegExp _priceText = RegExp(
  r'\d[.,]\d{2}(EUR|€)|\d[.,]\d{1,3}(EUR|€)?/(100G|100ML|KG|G|LTR|L|ML|TÜKK|TUKK|TÜK|TUK|TK|PCS|PC|STK|ST|KPL|SZT)\b',
  caseSensitive: false,
  unicode: true,
);

/// The two codes one photo can hold: the shelf tag's barcode and, when the
/// product is in the shot, the barcode on its package.
typedef TagCodes = ({String? shelf, String? package});

/// Tells the tag's barcode from the package's among those decoded. Codes
/// compare as GTINs: a scanner reports the printed `0000050457403` as the
/// UPC-A `000050457403`.
///
/// Packaging prints its digits under its bars too, so a printed number alone
/// does not mark the tag's. With more than one printed, the one nearest the
/// unit-price line is the tag's. When two different codes cannot be told
/// apart neither is returned, because a swapped pair would tie the wrong
/// numbers to a product.
TagCodes pickTagCodes(List<String> codes, List<OcrLine> lines) {
  if (codes.isEmpty) return (shelf: null, package: null);
  String key(String digits) => normalizeGtin(digits) ?? digits;
  final tag = _tagNumber(lines);
  final distinct = codes.map(key).toSet();

  final shelf = codes.indexWhere((c) => key(c) == tag);
  if (shelf >= 0) {
    // A second barcode with the same number is the package's own.
    final others = [...codes]..removeAt(shelf);
    return (shelf: codes[shelf], package: others.firstOrNull);
  }
  if (distinct.length > 1) return (shelf: null, package: null);
  // One barcode, and the tag shows a different number: it is the package's.
  return tag == null
      ? (shelf: codes.first, package: null)
      : (shelf: null, package: codes.first);
}

/// The tag's own number as a GTIN, when the recognised text settles it.
String? _tagNumber(List<OcrLine> lines) {
  final printed = <(String, OcrBox)>[];
  final anchors = <OcrBox>[];
  for (final line in lines) {
    final compact = line.text.toUpperCase().replaceAll(RegExp(r'\s'), '');
    if (_priceText.hasMatch(compact)) {
      anchors.add(line.box);
      continue;
    }
    final gtin = validGtin(line.text.replaceAll(RegExp(r'[^0-9]'), ''));
    if (gtin != null) printed.add((gtin, line.box));
  }
  if (printed.map((p) => p.$1).toSet().length <= 1) {
    return printed.firstOrNull?.$1;
  }
  if (anchors.isEmpty) return null;
  double distance(OcrBox box) => anchors
      .map(
        (a) => sqrt(
          pow(box.centerX - a.centerX, 2) + pow(box.centerY - a.centerY, 2),
        ),
      )
      .reduce(min);
  return printed.reduce((a, b) => distance(b.$2) < distance(a.$2) ? b : a).$1;
}
