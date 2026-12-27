/// Reads a target.com search and item page. String search for fixed keys, not
/// HTML parsing. The search page is only rendered for a crawler's agent, so
/// the fetcher sends the one it was tested with.
library;

import '../../../utils/gtin.dart';
import 'page_result.dart';

/// The DPCI as a tag prints it: three digits, two, four.
String targetPrinted(String dpci) =>
    '${dpci.substring(0, 3)}-${dpci.substring(3, 5)}-${dpci.substring(5)}';

/// The search that lists the item a DPCI stands for.
String targetSearchUrl(String dpci) =>
    'https://www.target.com/s?searchTerm=${Uri.encodeComponent(targetPrinted(dpci))}';

/// The item's own page.
String targetItemUrl(String tcin) => 'https://www.target.com/p/-/A-$tcin';

/// The search as the phone reports it: the listing's own identifier, which is
/// the DPCI as printed beside the TCIN.
String targetEvidence(String dpci, String tcin) =>
    '${targetPrinted(dpci)}-$tcin';

/// What [searchHtml], fetched for the DPCI [dpci] (nine digits), says. The
/// search answers with whatever is nearest when the DPCI is old: only the
/// listing whose identifier is exactly this DPCI's and a TCIN's counts. The
/// listing's own page follows the identifier within the same product.
PageResult parseTargetSearch(String searchHtml, String dpci) {
  final match = RegExp(
    '"value":"${RegExp.escape(targetPrinted(dpci))}-(\\d{6,12})".{0,600}?"url":"(https://www\\.target\\.com/p/[^"]+)"',
    dotAll: true,
  ).firstMatch(searchHtml);
  if (match == null) return PageMissing(targetSearchUrl(dpci));
  final tcin = match.group(1)!;
  final url = match.group(2)!;
  return _isTheItem(url, tcin)
      ? PageFound(tcin, url)
      : PageMissing(targetSearchUrl(dpci));
}

/// What [itemHtml] of the item the search found says. The UPC sits in the
/// page's data however the agent was introduced; the page must carry the TCIN
/// the search named. The evidence is the search's identifier.
PageResult parseTargetItem(
  String itemHtml,
  String dpci,
  String tcin,
  String url,
) {
  if (!_isTheItem(url, tcin) || !_carriesTcin(itemHtml, tcin)) {
    return const PageUnreadable();
  }
  final barcode =
      RegExp('"primary_barcode":"(\\d{12})"').firstMatch(itemHtml)?.group(1) ??
      RegExp('"gtin13":"(\\d{13})"').firstMatch(itemHtml)?.group(1);
  if (barcode == null) return PageMissing(targetSearchUrl(dpci));
  final gtin = isProductCode(barcode) ? normalizeGtin(barcode) : null;
  return gtin == null
      ? PageMissing(targetSearchUrl(dpci))
      : PageFound(gtin, targetEvidence(dpci, tcin));
}

bool _isTheItem(String url, String tcin) =>
    url.contains('/-/A-$tcin') || url.contains('/A-$tcin');

bool _carriesTcin(String html, String tcin) =>
    html.contains('"tcin":"$tcin"') || html.contains('"tcin":$tcin');
