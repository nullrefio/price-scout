/// The only place that fetches a shop's page. It says who it is, as was
/// decided on 2026-12-17: the phone's own agent, because the request then
/// comes from a real device on a real connection and matches itself. The one
/// exception is Target's search, which only a crawler's agent has rendered:
/// that step says it is one. A refusal is still not worked round: the shop is
/// left alone for a while.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

abstract class RetailPageFetcher {
  /// The page's text, or null when it could not be had. [userAgent] null: the
  /// phone's own.
  Future<String?> fetch(String url, {String? userAgent});
}

/// At most one request every [minInterval], and none for [backOff] after the
/// shop refuses one.
class HttpRetailPageFetcher implements RetailPageFetcher {
  HttpRetailPageFetcher({
    http.Client? client,
    DateTime Function()? clock,
    this.minInterval = const Duration(seconds: 5),
    this.backOff = const Duration(hours: 1),
  }) : _client = client ?? http.Client(),
       _clock = clock ?? DateTime.now;

  /// Googlebot, as target.com answers its crawler-rendered pages to. A normal
  /// agent gets a shell with no results in it.
  static const String targetUserAgent =
      'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)';

  static const Duration timeout = Duration(seconds: 15);
  static const int _maxBytes = 4 * 1024 * 1024;

  final Duration minInterval;
  final Duration backOff;
  final http.Client _client;
  final DateTime Function() _clock;
  DateTime? _last;
  DateTime? _blockedUntil;
  Future<void> _turn = Future.value();

  @override
  Future<String?> fetch(String url, {String? userAgent}) {
    final result = _turn.then((_) => _fetch(url, userAgent));
    _turn = result.then((_) {}, onError: (_) {});
    return result;
  }

  /// The phone's own agent, so the request matches the device it comes from.
  static String deviceUserAgent() {
    final os = Platform.operatingSystem;
    final version = Platform.operatingSystemVersion;
    return 'PriceScout ($os $version)';
  }

  Future<String?> _fetch(String url, String? userAgent) async {
    final blocked = _blockedUntil;
    if (blocked != null && _clock().isBefore(blocked)) return null;
    final last = _last;
    if (last != null) {
      final wait = minInterval - _clock().difference(last);
      if (wait > Duration.zero) await Future<void>.delayed(wait);
    }
    _last = _clock();
    try {
      final request = http.Request('GET', Uri.parse(url))
        ..headers['User-Agent'] = userAgent ?? deviceUserAgent()
        ..headers['Accept'] = 'text/html';
      final response = await _client.send(request).timeout(timeout);
      final bytes = <int>[];
      await for (final chunk in response.stream.timeout(timeout)) {
        bytes.addAll(chunk);
        if (bytes.length > _maxBytes) return null;
      }
      final body = utf8.decode(bytes, allowMalformed: true);
      if (response.statusCode == 403 ||
          response.statusCode == 429 ||
          body.contains('<title>Robot or human?')) {
        _blockedUntil = _clock().add(backOff);
        return null;
      }
      return response.statusCode == 200 ? body : null;
    } catch (_) {
      return null;
    }
  }
}
