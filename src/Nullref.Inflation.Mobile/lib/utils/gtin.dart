/// Barcode helpers. A GTIN is kept as 14 digits so that the same product
/// scanned from a shorter or zero-padded code gives the same key.
library;

const Set<int> _gtinLengths = {8, 12, 13, 14};

/// Keeps digits only, requires a GTIN length and left-pads to 14.
String? normalizeGtin(String input) {
  final digits = input.replaceAll(RegExp(r'[^0-9]'), '');
  if (!_gtinLengths.contains(digits.length)) return null;
  return digits.padLeft(14, '0');
}

bool hasValidCheckDigit(String gtin14) {
  if (gtin14.length != 14) return false;
  var sum = 0;
  for (var i = 0; i < 13; i++) {
    sum += int.parse(gtin14[i]) * (i.isEven ? 3 : 1);
  }
  return (10 - sum % 10) % 10 == int.parse(gtin14[13]);
}

/// The 14-digit key for [input], or null when it is not a valid barcode.
String? validGtin(String input) {
  final gtin = normalizeGtin(input);
  if (gtin == null || !hasValidCheckDigit(gtin)) return null;
  // All zeros passes the check-digit sum but names no product.
  return gtin == '00000000000000' ? null : gtin;
}

/// True when [input], as scanned, is a code that names the same product
/// everywhere, so it may identify one: a valid GTIN outside the ranges GS1
/// keeps for a shop's own numbers (02, 04, 20 to 29, and an EAN-8 starting 0
/// or 2) and for coupons and receipts (05, 98, 99). A code of 12 or more
/// digits that is zero but for its last eight is taken to be a shop's own.
/// The server holds the same rule, `Gtin.IsProductCode`: change both together.
bool isProductCode(String input) {
  final gtin = validGtin(input);
  if (gtin == null) return false;
  if (gtin.startsWith('000000')) {
    final digits = input.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.length == 8 && gtin[6] != '0' && gtin[6] != '2';
  }
  return !RegExp(r'^(02|04|05|2|98|99)').hasMatch(gtin.substring(1));
}

/// The tag and the package each carry a real product code, and they are not
/// the same one. The server holds the same rule, `ProductIdentity.Disagree`.
bool barcodesDiffer(String? tagCode, String? productCode) =>
    tagCode != null &&
    productCode != null &&
    isProductCode(tagCode) &&
    isProductCode(productCode) &&
    validGtin(tagCode) != validGtin(productCode);

/// Expands an 8-digit UPC-E code to its 12-digit UPC-A form. The check digit of
/// a UPC-E code belongs to the expanded number, so padding the short form
/// gives an invalid, wrong key.
String? expandUpcE(String code) {
  if (!RegExp(r'^[01][0-9]{7}$').hasMatch(code)) return null;
  final system = code[0];
  final d = code.substring(1, 7);
  final check = code[7];
  final body = switch (d[5]) {
    '0' || '1' || '2' => '${d.substring(0, 2)}${d[5]}0000${d.substring(2, 5)}',
    '3' => '${d.substring(0, 3)}00000${d.substring(3, 5)}',
    '4' => '${d.substring(0, 4)}00000${d[4]}',
    _ => '${d.substring(0, 5)}0000${d[5]}',
  };
  return '$system$body$check';
}
