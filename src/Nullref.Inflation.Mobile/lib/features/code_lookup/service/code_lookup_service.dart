/// Finds the UPC behind the shop code on a tag: the phone's cache first, then
/// the shop's page, once. It runs after the photo is queued and never delays
/// or fails a capture.
library;

import 'dart:async';
import 'dart:io';

import '../../../models/store.dart';
import '../../../services/api_client.dart';
import '../../../services/inflation_api.dart';
import '../../../services/product_catalog.dart';
import '../cache/code_bridge.dart';
import '../fetch/retail_page_fetcher.dart';
import '../parsers/page_result.dart';
import '../parsers/target_parser.dart';
import '../parsers/walmart_parser.dart';
import '../rules/code_rules.dart';

class CodeLookupService {
  CodeLookupService({
    required InflationApi api,
    required this.cache,
    required this.fetcher,
    required this.readText,
    DateTime Function()? clock,
    this.retryAfter = const [
      Duration(seconds: 15),
      Duration(seconds: 45),
      Duration(minutes: 3),
    ],
  }) : _api = api,
       _clock = clock ?? DateTime.now;

  /// A report the server still refuses after this long is given up.
  static const Duration keepPending = Duration(days: 7);

  /// The chain whose scope a key belongs to, as the server names it.
  static const String walmart = 'WALMART';
  static const String target = 'TARGET';

  final ProductCatalog cache;
  final RetailPageFetcher fetcher;

  /// The lines of text on a photo.
  final Future<List<String>> Function(File photo) readText;

  /// The capture itself is usually still on its way when a report is first
  /// sent.
  final List<Duration> retryAfter;

  final InflationApi _api;
  final DateTime Function() _clock;
  final Set<(String, String)> _busy = {};

  /// Reads [photo] and looks up what is new. Never throws.
  Future<void> lookUp({
    required File photo,
    required StoreRef store,
    required String clientCaptureId,
  }) async {
    final scope = store.codeLookupScope;
    final storeId = store.storeId;
    if (scope == null || storeId == null) return;
    final chain = _chainOf(scope);
    if (chain == null) return;
    try {
      // The caller's photo may be deleted as soon as the first await is past.
      final copy = photo.copySync('${photo.path}.lookup.jpg');
      final List<String> lines;
      try {
        lines = await readText(copy);
      } finally {
        await copy.delete();
      }
      final codes = chain == walmart
          ? walmartItemNumbers(lines)
          : targetDpcis(lines);
      for (final code in codes) {
        await lookUpCode(scope, code, storeId, clientCaptureId);
      }
    } catch (_) {
      // The capture goes on as it would have without this.
    }
  }

  /// One code: nothing when it is known, otherwise one fetch and one report.
  Future<void> lookUpCode(
    String scope,
    String code,
    String storeId,
    String clientCaptureId,
  ) async {
    if (!_busy.add((scope, code))) return;
    try {
      final known = await cache.codeBridge(scope, code);
      if (known != null && known.isKnown(_clock())) return;
      final chain = _chainOf(scope);
      if (chain == null) return;
      final (String? gtin, String url) = chain == walmart
          ? await _walmart(code)
          : await _target(code);
      if (url.isEmpty) return;
      final row = CodeBridge(
        scopeKey: scope,
        code: code,
        gtin: gtin,
        fetchedAt: _clock().toUtc(),
        pending: {
          'clientCaptureId': clientCaptureId,
          'storeId': storeId,
          'code': code,
          'gtin': ?gtin,
          'evidence': url,
        },
      );
      await cache.saveCodeBridge(row);
      unawaited(_report(row));
    } finally {
      _busy.remove((scope, code));
    }
  }

  Future<(String?, String)> _walmart(String code) async {
    final html = await fetcher.fetch(walmartItemUrl(code));
    if (html == null) return (null, '');
    return switch (parseWalmartPage(html, code)) {
      PageFound(:final gtin, :final url) => (gtin, url),
      PageMissing(:final url) => (null, url),
      PageUnreadable() => (null, ''),
    };
  }

  /// A Target DPCI needs two pages: the search names the item, the item's own
  /// page carries its UPC. Only the search is rendered for a crawler's agent.
  Future<(String?, String)> _target(String code) async {
    final search = await fetcher.fetch(
      targetSearchUrl(code),
      userAgent: HttpRetailPageFetcher.targetUserAgent,
    );
    if (search == null) return (null, '');
    final found = parseTargetSearch(search, code);
    if (found is! PageFound) {
      return found is PageMissing ? (null, found.url) : (null, '');
    }
    final tcin = found.gtin;
    final html = await fetcher.fetch(targetItemUrl(tcin));
    if (html == null) return (null, '');
    return switch (parseTargetItem(html, code, tcin, found.url)) {
      PageFound(:final gtin, :final url) => (gtin, url),
      PageMissing(:final url) => (null, url),
      PageUnreadable() => (null, ''),
    };
  }

  /// The chain a scope key names, or null when it is not one this knows.
  static String? _chainOf(String scope) {
    final parts = scope.split(':');
    return parts.length == 3 && parts.first == 'chain' ? parts[2] : null;
  }

  /// Sends the reports the server has not had. Never throws.
  Future<void> sendPending() async {
    try {
      for (final row in await cache.pendingCodeBridges()) {
        await _send(row);
      }
    } catch (_) {
      // Tried again at the next sync.
    }
  }

  Future<void> _report(CodeBridge row) async {
    try {
      for (final wait in [Duration.zero, ...retryAfter]) {
        if (wait > Duration.zero) await Future<void>.delayed(wait);
        if (await _send(row)) return;
      }
    } catch (_) {
      // It stays pending.
    }
  }

  /// True when there is nothing left to send.
  Future<bool> _send(CodeBridge row) async {
    final body = row.pending;
    if (body == null) return true;
    try {
      await cache.saveCodeBridge(await _api.reportCodeBridge(body));
      return true;
    } on ApiException catch (e) {
      // 404: the capture has not arrived, or the server is older than this.
      final refused = e.status == 400 || e.status == 422;
      if (!refused &&
          _clock().toUtc().difference(row.fetchedAt) < keepPending) {
        return false;
      }
      // Kept without the report, so the page is not fetched again.
      await cache.saveCodeBridge(
        CodeBridge(
          scopeKey: row.scopeKey,
          code: row.code,
          gtin: row.gtin,
          fetchedAt: row.fetchedAt,
        ),
      );
      return true;
    }
  }
}
