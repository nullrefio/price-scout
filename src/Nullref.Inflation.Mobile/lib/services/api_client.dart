import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../api_compat.dart';
import '../l10n/l10n.dart';
import 'identity_store.dart';

/// Any failed call. [status] 0 means no usable answer arrived: no network, a
/// timeout, or a reply that was not the API's JSON.
class ApiException implements Exception {
  const ApiException(this.status, this.message, {this.code, this.reference});

  final int status;
  final String message;

  /// The server's word for what went wrong, or `offline` or `upload_timeout`.
  final String? code;

  /// The server's id for the request, to quote when reporting it.
  final String? reference;

  @override
  String toString() => message;
}

/// JSON over HTTP with a bearer token. This is the only place that handles a
/// 401: it drops the token, signs the device in again and repeats the request
/// once.
class ApiClient {
  ApiClient({
    required this.apiRoot,
    required IdentityStore identities,
    http.Client? httpClient,
    this.configurationProblem,
    this.timeout = const Duration(seconds: 30),
    this.uploadTimeout = const Duration(minutes: 2),
  }) : _identities = identities,
       _http = httpClient ?? http.Client();

  /// The base address including `/api/v1`.
  final String apiRoot;

  /// Set when [apiRoot] must not be used. Every call then fails with it.
  final String? configurationProblem;
  final Duration timeout;
  final Duration uploadTimeout;

  final IdentityStore _identities;
  final http.Client _http;

  /// Told when the server turns this build away as too old.
  void Function()? onUpdateRequired;

  /// Told when a call got no answer from the server.
  void Function()? onUnreachable;

  /// A proxy in front of the server saying that it cannot reach it.
  static bool isGatewayFailure(int status) => status >= 502 && status <= 504;

  String? _token;
  Future<String>? _signingIn;

  Uri _uri(String path, [Map<String, String>? query]) {
    final uri = Uri.parse('$apiRoot/$path');
    return query == null ? uri : uri.replace(queryParameters: query);
  }

  /// A real `Future<void>`: the caller's `catchError((_) {})` returns null,
  /// which a `Future<String>` would reject with an ArgumentError.
  Future<void> ensureSignedIn() async {
    await _authToken();
  }

  Future<String> _authToken() async {
    final token = _token;
    if (token != null) return token;
    return _signingIn ??= _signIn().whenComplete(() => _signingIn = null);
  }

  Future<String> _signIn() async {
    final identity = await _identities.identity();
    final response = await _transmit(
      http.Request('POST', _uri('auth/device'))
        ..headers['Content-Type'] = 'application/json'
        ..body = jsonEncode({
          'deviceId': identity.deviceId,
          'deviceSecret': identity.deviceSecret,
        }),
      timeout,
    );
    if (response.statusCode == 401) {
      throw ApiException(401, l10n.netBadSignIn);
    }
    final json = _decode(response);
    if (json is! Map<String, dynamic> || json['token'] is! String) {
      throw ApiException(0, l10n.netUnexpectedReply);
    }
    return _token = json['token'] as String;
  }

  Future<http.Response> _transmit(
    http.BaseRequest request,
    Duration limit,
  ) async {
    final problem = configurationProblem;
    if (problem != null) throw ApiException(0, problem);
    request.headers[apiLevelHeader] = '$appApiLevel';
    try {
      return await _http
          .send(request)
          .then(http.Response.fromStream)
          .timeout(limit);
    } on TimeoutException {
      onUnreachable?.call();
      throw ApiException(0, l10n.netTimeout, code: 'upload_timeout');
    } catch (_) {
      onUnreachable?.call();
      throw ApiException(0, l10n.netUnreachable, code: 'offline');
    }
  }

  /// [build] is called once per attempt because a sent request cannot be sent
  /// again.
  Future<dynamic> _authorized(
    Future<http.BaseRequest> Function() build, {
    Duration? limit,
  }) async {
    Future<(String, http.Response)> attempt() async {
      final token = await _authToken();
      final request = await build();
      request.headers['Authorization'] = 'Bearer $token';
      return (token, await _transmit(request, limit ?? timeout));
    }

    var (token, response) = await attempt();
    if (response.statusCode == 401) {
      // Another request may already have replaced the stale token.
      if (_token == token) _token = null;
      (token, response) = await attempt();
    }
    return _decode(response);
  }

  dynamic _decode(http.Response response) {
    final status = response.statusCode;
    if (status >= 200 && status < 300) {
      if (response.bodyBytes.isEmpty) return null;
      try {
        return jsonDecode(utf8.decode(response.bodyBytes));
      } on FormatException {
        // A captive portal answers 200 with its own page.
        onUnreachable?.call();
        throw ApiException(0, l10n.netUnexpectedReply);
      }
    }
    if (isGatewayFailure(status)) onUnreachable?.call();
    final body = _errorBody(response);
    if (status == 426 && body?['code'] == updateRequiredCode) {
      onUpdateRequired?.call();
    }
    throw ApiException(
      status,
      _errorMessage(response),
      code: body?['code'] as String?,
      reference: body?['traceId'] as String?,
    );
  }

  static Map<String, dynamic>? _errorBody(http.Response response) {
    try {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      return body is Map<String, dynamic> ? body : null;
    } on FormatException {
      return null;
    }
  }

  static String _errorMessage(http.Response response) {
    final fallback = l10n.netRequestFailed;
    try {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      if (body is! Map<String, dynamic>) return fallback;
      final details = <String>[];
      void collect(Object? value) {
        if (value is String) {
          details.add(value);
        } else if (value is List) {
          value.forEach(collect);
        } else if (value is Map) {
          if (value['errorMessage'] != null) {
            collect(value['errorMessage']);
          } else {
            value.values.forEach(collect);
          }
        }
      }

      if (body['code'] == updateRequiredCode) return l10n.updateBody;
      if (body['code'] == 'server_error') {
        return l10n.netServerProblem;
      }

      collect(body['errors']);
      if (details.isEmpty) {
        collect(body['errorMessage'] ?? body['detail'] ?? body['title']);
      }
      return details.isEmpty ? fallback : details.join(' ');
    } on FormatException {
      return fallback;
    }
  }

  Future<dynamic> get(String path, {Map<String, String>? query}) =>
      _authorized(() async => http.Request('GET', _uri(path, query)));

  /// A read that needs no account.
  Future<dynamic> getPublic(String path) async =>
      _decode(await _transmit(http.Request('GET', _uri(path)), timeout));

  Future<dynamic> delete(String path) =>
      _authorized(() async => http.Request('DELETE', _uri(path)));

  /// Drops the token and takes a new identity, so the next call is a new
  /// account.
  Future<void> startAgain() async {
    await _identities.reset();
    _token = null;
  }

  Future<dynamic> post(String path, Object body) => _json('POST', path, body);

  Future<dynamic> put(String path, Object body) => _json('PUT', path, body);

  Future<dynamic> _json(String method, String path, Object body) => _authorized(
    () async => http.Request(method, _uri(path))
      ..headers['Content-Type'] = 'application/json'
      ..body = jsonEncode(body),
  );

  Future<dynamic> postMultipart(
    String path,
    Map<String, String> fields, {
    Future<http.MultipartFile> Function()? file,
  }) => _authorized(() async {
    final request = http.MultipartRequest('POST', _uri(path))
      ..fields.addAll(fields);
    if (file != null) request.files.add(await file());
    return request;
  }, limit: uploadTimeout);

  void dispose() => _http.close();
}
