import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import 'gtin.dart';

/// The fields where a doubt is worth opening the price for. A translation or a
/// brand is not among them.
Map<String, String> get _majorFields => {
  'price': l10n.checkFlagPrice,
  'currency': l10n.checkFlagCurrency,
  'deposit': l10n.checkFlagDeposit,
  'size': l10n.checkFlagSize,
  'unit': l10n.checkFlagUnit,
  'name': l10n.checkFlagName,
};

/// The server's reason on every shelf item. A trusted tag code answers it.
const _needsScan = "Scan the product's barcode.";

/// Why this capture should be looked at before it is verified, or empty when
/// it can be accepted as it stands.
List<String> majorFlags(Capture c) {
  final trustedCode =
      c.tagBarcodeIsProductCode && isProductCode(c.scannedBarcode ?? '');
  final reasons = [
    for (final reason in c.reviewReasons)
      if (!(reason == _needsScan && trustedCode)) reason,
  ];
  final unknownProduct = c.productId == null;
  return [
    if (!c.status.waitsForContributor) l10n.checkFlagNotReady,
    if (needsProductBarcode(c) ||
        c.reviewReasons.contains(_needsScan) && !trustedCode)
      l10n.checkFlagProductBarcode,
    if (barcodesDiffer(c.scannedBarcode, c.productBarcode))
      l10n.checkFlagBarcodesDiffer,
    if (c.price == null) l10n.checkFlagNoPrice,
    if ((c.currencyCode ?? '').isEmpty) l10n.checkFlagNoCurrency,
    if (unknownProduct && (c.name ?? '').isEmpty) l10n.checkFlagNoName,
    if (unknownProduct && (c.quantity == null || c.unit == UnitType.unknown))
      l10n.checkFlagNoSize,
    for (final MapEntry(:key, :value) in _majorFields.entries)
      if (c.fieldChecks[key] == 'check') value,
    if (reasons.any((r) => r != _needsScan)) l10n.checkFlagReview,
  ];
}

bool isClean(Capture c) => majorFlags(c).isEmpty;

/// What [majorFlags] found, said as a sentence to show next to the capture.
/// The server's own reasons are shown separately, so "please check" is left
/// out. Empty when there is nothing to say.
String lookReason(Capture c) {
  final flags = majorFlags(c).where((f) => f != l10n.checkFlagReview).toList();
  if (flags.isEmpty) return '';
  final text = flags.join(', ');
  return text[0].toUpperCase() + text.substring(1);
}

/// The server's reason when the price divided by the size is not the unit
/// price printed on the tag.
const _discrepancy = 'Price divided by size is';

bool _isDiscrepancyReason(String reason) => reason.startsWith(_discrepancy);

/// The one thing wrong is that the price per kilogram, litre or piece worked
/// out from the price and size does not match the tag's own unit price. The
/// price and size marks come from that same sum. Anything else wrong with the
/// capture keeps it in the "need a look" list.
bool isPriceDiscrepancy(Capture c) {
  if (!c.reviewReasons.any(_isDiscrepancyReason)) return false;
  final others = c.reviewReasons.where(
    (r) => !_isDiscrepancyReason(r) && r != _needsScan,
  );
  if (others.isNotEmpty) return false;
  final explained = {
    l10n.checkFlagPrice,
    l10n.checkFlagSize,
    l10n.checkFlagReview,
  };
  return majorFlags(c).every(explained.contains);
}

/// Nothing on the capture says which product this is.
bool needsProductBarcode(Capture c) =>
    c.productGtin == null &&
    !isProductCode(c.productBarcode ?? '') &&
    !isProductCode(c.scannedBarcode ?? '');

/// In the order they were photographed: the clean ones, the price
/// discrepancies, then the others.
({List<Capture> clean, List<Capture> discrepancy, List<Capture> amber})
splitForReview(Iterable<Capture> waiting) {
  final ordered = waiting.toList()
    ..sort((a, b) => a.observedAt.compareTo(b.observedAt));
  final clean = ordered.where(isClean).toList();
  final rest = ordered.where((c) => !isClean(c)).toList();
  return (
    clean: clean,
    discrepancy: rest.where(isPriceDiscrepancy).toList(),
    amber: rest.where((c) => !isPriceDiscrepancy(c)).toList(),
  );
}
