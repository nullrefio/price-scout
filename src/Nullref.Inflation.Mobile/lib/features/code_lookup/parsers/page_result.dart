/// What a shop's page said about a code, as both parsers return it.
library;

sealed class PageResult {
  const PageResult();
}

/// The page is the item's and carries its UPC.
class PageFound extends PageResult {
  const PageFound(this.gtin, this.url);

  final String gtin;
  final String url;
}

/// The shop answered with a page that gives this item no UPC.
class PageMissing extends PageResult {
  const PageMissing(this.url);

  final String url;
}

/// Blocked, or not a page this knows. Says nothing about the item.
class PageUnreadable extends PageResult {
  const PageUnreadable();
}
