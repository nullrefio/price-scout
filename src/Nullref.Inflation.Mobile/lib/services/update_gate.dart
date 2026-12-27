import 'package:flutter/foundation.dart';

import '../api_compat.dart';
import 'inflation_api.dart';

/// Whether this build may still be used. Only a clear answer from the server
/// blocks: with no signal or no server, nothing changes.
class UpdateGate extends ChangeNotifier {
  UpdateGate(this._api, {this.level = appApiLevel, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now {
    _api.onUpdateRequired = refused;
  }

  static const Duration every = Duration(hours: 1);

  final InflationApi _api;
  final int level;
  final DateTime Function() _clock;

  bool _required = false;
  bool _recommended = false;
  bool _dismissed = false;
  String? _message;
  String? _serverUrl;
  DateTime? _checkedAt;

  bool get required => _required;

  /// A newer build is offered, and the offer has not been put aside.
  bool get offered => _recommended && !_dismissed && !_required;

  String? get message => _message;

  /// The server's own download page, unless it names another secure one.
  String get downloadUrl {
    final named = _serverUrl;
    return named != null && named.startsWith('https://')
        ? named
        : _api.downloadPage;
  }

  Future<void> check() async {
    final Compatibility answer;
    try {
      answer = await _api.compatibility();
    } catch (_) {
      return;
    }
    _checkedAt = _clock();
    _message = answer.message;
    _serverUrl = answer.downloadUrl;
    _required = level < answer.minLevel;
    _recommended = level < (answer.recommendedLevel ?? 0);
    notifyListeners();
  }

  /// For a return to the app: only once an [every] has passed.
  Future<void> checkIfStale() async {
    final last = _checkedAt;
    if (last == null || _clock().difference(last) >= every) await check();
  }

  /// A request was turned away as too old.
  void refused() {
    if (_required) return;
    _required = true;
    notifyListeners();
    // For the message and the address.
    check();
  }

  void dismiss() {
    _dismissed = true;
    notifyListeners();
  }

  /// Debug builds: show what a too old build shows, until the next check.
  void simulate() {
    _required = true;
    notifyListeners();
  }
}
