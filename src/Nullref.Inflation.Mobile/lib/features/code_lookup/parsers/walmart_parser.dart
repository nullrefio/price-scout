/// Reads a walmart.com item page. String search for two fixed keys, not HTML
/// parsing.
library;

import '../../../utils/gtin.dart';
import 'page_result.dart';

final RegExp _canonical = RegExp(r'"canonicalUrl":"(/ip/[^"?#]*)');
final RegExp _upc = RegExp(r'"upc":"([0-9]{8,14})"');

String walmartItemUrl(String itemId) => 'https://www.walmart.com/ip/$itemId';

/// What [html], fetched for [itemId], says. A delisted item answers with
/// another product's page, so the page's own address must end with the item.
PageResult parseWalmartPage(String html, String itemId) {
  final path = _canonical.firstMatch(html)?.group(1);
  if (path == null) return const PageUnreadable();
  final asked = walmartItemUrl(itemId);
  if (!path.endsWith('/$itemId')) return PageMissing(asked);
  final url = 'https://www.walmart.com$path';
  final upc = _upc.firstMatch(html)?.group(1);
  final gtin = upc != null && isProductCode(upc) ? normalizeGtin(upc) : null;
  return gtin == null ? PageMissing(url) : PageFound(gtin, url);
}
