import 'l10n/l10n.dart';

/// The development API, used by debug builds. The default is the host machine
/// seen from an emulator; a phone on USB uses `http://localhost:47318` after
/// `adb reverse`. Override with `--dart-define=API_BASE_URL=...`.
const String localApiUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:47318',
);

/// The deployed API, always used by release builds. Override with
/// `--dart-define=PRODUCTION_API_URL=https://host.example`.
const String productionApiUrl = String.fromEnvironment(
  'PRODUCTION_API_URL',
  defaultValue: 'https://thepricescout.app',
);

/// Which build of the app this is, in the server's form:
/// `1.1.0+504538, built 2026-12-17 08:57 UTC`. Set by the scripts in `deploy-private/` (not in git);
/// empty in a build made without them.
const String appBuild = String.fromEnvironment('APP_BUILD');

const String _apiPath = '/api/v1';

/// [base] with exactly one `/api/v1` on the end, whether or not it was supplied.
String apiRootFrom(String base) {
  var trimmed = base.trim();
  while (trimmed.endsWith('/')) {
    trimmed = trimmed.substring(0, trimmed.length - 1);
  }
  return trimmed.endsWith(_apiPath) ? trimmed : '$trimmed$_apiPath';
}

/// Why [url] must not be used, or null when it is fine.
///
/// Dart's own HTTP stack ignores Android's cleartext policy, so the manifest
/// setting alone does not stop a release build from sending plain HTTP.
String? apiBaseUrlProblem(String url, {required bool allowCleartext}) {
  final uri = Uri.tryParse(url);
  if (uri == null || uri.host.isEmpty) {
    return l10n.meServerAddressInvalid;
  }
  if (uri.scheme == 'https') return null;
  if (uri.scheme == 'http' && allowCleartext) return null;
  return l10n.meServerAddressInsecure;
}
