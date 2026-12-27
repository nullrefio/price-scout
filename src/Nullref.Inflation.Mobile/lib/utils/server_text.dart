// The patterns hold apostrophes.
// ignore_for_file: prefer_single_quotes
import '../l10n/l10n.dart';

/// The server says in English why it holds a price. Each sentence it is known
/// to send is looked up in the table; any other is shown as sent.
String serverText(String english, [AppLocalizations? table]) {
  final t = table ?? l10n;
  for (final (pattern, say) in _known) {
    final match = pattern.firstMatch(english);
    if (match != null) return say(match, t);
  }
  return english;
}

final List<(RegExp, String Function(RegExpMatch, AppLocalizations))> _known = [
  (
    RegExp(
      r"^The photo was removed before it could be read\. Enter the details and send it again\.$",
    ),
    (m, t) => t.serverPhotoPurged,
  ),
  (
    RegExp(
      r"^The capture could not be processed\. Correct it and send it again\.$",
    ),
    (m, t) => t.serverGaveUp,
  ),
  (
    RegExp(r"^The shelf tag's barcode belongs to a different product\.$"),
    (m, t) => t.serverShelfCodeIsAnotherProduct,
  ),
  (
    RegExp(
      r"^The shelf tag's barcode is already linked to a different product at this chain\.$",
    ),
    (m, t) => t.serverShelfCodeLinkedAtChain,
  ),
  (
    RegExp(
      r"^The shelf tag's barcode is already linked to a different product at this store\.$",
    ),
    (m, t) => t.serverShelfCodeLinkedAtStore,
  ),
  (
    RegExp(r"^No barcode was scanned or read from the photo\.$"),
    (m, t) => t.serverNoBarcode,
  ),
  (
    RegExp(
      r"^Tag and product barcodes differ: (.+?) on the tag, (.+?) on the product\.$",
    ),
    (m, t) => t.serverBarcodesDiffer(m[1]!, m[2]!),
  ),
  (
    RegExp(r"^The product barcode (.+?) is not a valid product barcode\.$"),
    (m, t) => t.serverInvalidProductBarcode(m[1]!),
  ),
  (
    RegExp(
      r"^The barcode (.+?) is not a valid product barcode\. Scan the barcode on the package\.$",
    ),
    (m, t) => t.serverUnknownShelfCode(m[1]!),
  ),
  (
    RegExp(r"^No price was entered or read from the label\.$"),
    (m, t) => t.serverNoPrice,
  ),
  (
    RegExp(r"^The price must be above 0\.$"),
    (m, t) => t.serverPriceNotPositive,
  ),
  (
    RegExp(
      r"^The typed price (.+?) differs from the price on the label, (.+?)\.$",
    ),
    (m, t) => t.serverPriceDiffers(m[1]!, m[2]!),
  ),
  (
    RegExp(r"^No currency was entered or read from the label\.$"),
    (m, t) => t.serverNoCurrency,
  ),
  (
    RegExp(r"^(.+?) is not a known currency code\.$"),
    (m, t) => t.serverUnknownCurrency(m[1]!),
  ),
  (
    RegExp(r"^The currency is (.+?), but prices in this store are in (.+?)\.$"),
    (m, t) => t.serverForeignCurrency(m[1]!, m[2]!),
  ),
  (RegExp(r"^A new product needs a name\.$"), (m, t) => t.serverNeedsName),
  (RegExp(r"^A new product needs a size\.$"), (m, t) => t.serverNeedsSize),
  (RegExp(r"^The size must be above 0\.$"), (m, t) => t.serverSizeNotPositive),
  (RegExp(r"^A new product needs a unit\.$"), (m, t) => t.serverNeedsUnit),
  (
    RegExp(
      r"^This is far from the usual price of about (.+?) (.+?) per (kilogram|litre|piece|unit)\. Check it, and send it again if it is right\.$",
    ),
    (m, t) => t.serverFarFromUsual(m[1]!, m[2]!, m[3]!),
  ),
  (
    RegExp(
      r"^The label's unit price is per (kilogram|litre|piece|unit), but the size is measured per (kilogram|litre|piece|unit)\.$",
    ),
    (m, t) => t.serverUnitMismatch(m[1]!, m[2]!),
  ),
  (
    RegExp(
      r"^Price divided by size is (.+?) per (kilogram|litre|piece|unit), but the label says (.+?)\.$",
    ),
    (m, t) => t.serverUnitPriceMismatch(m[1]!, m[2]!, m[3]!),
  ),
];
