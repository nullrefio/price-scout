import 'dart:async';

import 'package:flutter/foundation.dart';

import '../l10n/l10n.dart';
import '../models/product.dart';
import 'api_client.dart';
import 'inflation_api.dart';
import 'product_catalog.dart';

/// Brings the phone's catalog up to date: each catalog route is paged until it
/// says there is no more, and the cursor after the last page is kept for next
/// time.
class CatalogSync extends ChangeNotifier {
  CatalogSync({
    required InflationApi api,
    required this.catalog,
    DateTime Function()? clock,
    this.pageSize = 1000,
    this.onSynced,
  }) : _api = api,
       _clock = clock ?? DateTime.now;

  /// On return to the app, an older sync is repeated.
  static const Duration staleAfter = Duration(hours: 6);

  final ProductCatalog catalog;
  final int pageSize;

  /// Runs after the catalog routes are read.
  final Future<void> Function()? onSynced;
  final InflationApi _api;
  final DateTime Function() _clock;

  Future<bool>? _running;
  DateTime? _lastSyncedAt;
  String? _lastError;
  bool _loaded = false;

  bool get syncing => _running != null;

  /// UTC. Null when the catalog has never been synced on this phone.
  DateTime? get lastSyncedAt => _lastSyncedAt;

  /// The reason the last sync failed, cleared by a successful one.
  String? get lastError => _lastError;

  Future<void> _load() async {
    if (_loaded) return;
    _lastSyncedAt = await catalog.lastSyncedAt();
    _loaded = true;
    notifyListeners();
  }

  Future<void> syncIfStale() async {
    await _load();
    final last = _lastSyncedAt;
    if (last != null && _clock().toUtc().difference(last) < staleAfter) {
      return;
    }
    await sync();
  }

  /// True when both routes were read to the end. Only one sync runs at a time.
  Future<bool> sync() {
    final running = _running;
    if (running != null) return running;
    final started = _running = _sync().whenComplete(() {
      _running = null;
      notifyListeners();
    });
    notifyListeners();
    return started;
  }

  Future<bool> _sync() async {
    try {
      await _load();
      await _drain(
        start: await catalog.productCursor(),
        fetch: (after) => _api.catalogProducts(after: after, limit: pageSize),
        save: catalog.saveProductPage,
      );
      await _drain(
        start: await catalog.shelfCodeCursor(),
        fetch: (after) => _api.catalogShelfCodes(after: after, limit: pageSize),
        save: catalog.saveShelfCodePage,
      );
      try {
        await _drain(
          start: await catalog.codeBridgeCursor(),
          fetch: (after) =>
              _api.catalogCodeBridges(after: after, limit: pageSize),
          save: catalog.saveCodeBridgePage,
        );
      } on ApiException catch (e) {
        // A server from before shop codes has no such route.
        if (e.status != 404) rethrow;
      }
      await onSynced?.call();
      final now = _clock().toUtc();
      await catalog.setLastSyncedAt(now);
      _lastSyncedAt = now;
      _lastError = null;
      return true;
    } on ApiException catch (e) {
      _lastError = e.message;
    } catch (_) {
      _lastError = l10n.netCatalogFailed;
    }
    return false;
  }

  Future<void> _drain<T>({
    required String? start,
    required Future<CatalogPage<T>> Function(String? after) fetch,
    required Future<void> Function(List<T> items, String? cursor) save,
  }) async {
    var after = start;
    while (true) {
      final page = await fetch(after);
      // A page with no cursor leaves the stored one as it was.
      final cursor = page.cursor ?? after;
      await save(page.items, cursor);
      // A server that says "more" without moving on would loop for ever.
      if (!page.hasMore || cursor == after) return;
      after = cursor;
    }
  }
}
