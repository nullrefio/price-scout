import '../models/product.dart';
import '../models/store.dart';
import '../utils/gtin.dart';
import 'api_client.dart';
import 'inflation_api.dart';
import 'product_catalog.dart';

enum LookupOutcome {
  /// A product was found, on the phone or on the server.
  found,

  /// The server answered that it has no such product.
  unknown,

  /// Not on the phone, and the server could not be asked.
  unavailable,
}

class LookupResult {
  const LookupResult._(this.outcome, {this.product, this.fromServer = false});

  const LookupResult.found(Product product, {bool fromServer = false})
    : this._(LookupOutcome.found, product: product, fromServer: fromServer);

  const LookupResult.unknown() : this._(LookupOutcome.unknown);

  const LookupResult.unavailable() : this._(LookupOutcome.unavailable);

  final LookupOutcome outcome;
  final Product? product;

  /// Whether the answer needed the network.
  final bool fromServer;
}

/// Finds the product for a scanned code: in the phone's catalog first (as a
/// GTIN, then as a shelf code of the store's scope), then, on a miss, on the
/// server. A server hit is kept in the catalog, so the next scan of it needs
/// no network.
class ProductLookup {
  ProductLookup({required ProductCatalog catalog, required InflationApi api})
    : _catalog = catalog,
      _api = api;

  final ProductCatalog _catalog;
  final InflationApi _api;

  Future<LookupResult> lookUp(String code, {StoreRef? store}) async {
    final key = shelfCodeKey(code);
    if (key.isEmpty) return const LookupResult.unknown();
    final scope = store?.shelfCodeScope;

    final gtin = validGtin(key);
    final local =
        (gtin == null ? null : await _catalog.productByGtin(gtin)) ??
        (scope == null ? null : await _catalog.productByShelfCode(scope, key));
    if (local != null) return LookupResult.found(local);

    final Product? product;
    try {
      product = await _api.lookupProduct(key, storeId: store?.storeId);
    } on ApiException {
      return const LookupResult.unavailable();
    } catch (_) {
      // An unreadable reply is no better than none.
      return const LookupResult.unavailable();
    }
    if (product == null) return const LookupResult.unknown();

    final isOwnGtin = gtin != null && normalizeGtin(product.gtin) == gtin;
    try {
      await _catalog.remember(
        product,
        shelfCode: isOwnGtin || scope == null
            ? null
            : ShelfCode(
                code: key,
                scopeKey: scope,
                gtin: product.gtin,
                productId: product.productId,
              ),
      );
    } catch (_) {
      // Keeping a copy is a saving for next time; the answer stands.
    }
    return LookupResult.found(product, fromServer: true);
  }
}
