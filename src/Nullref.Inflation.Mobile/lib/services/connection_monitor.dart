import 'dart:async';

import 'package:flutter/foundation.dart';

import 'api_client.dart';
import 'inflation_api.dart';

/// Whether the server can be reached. A call that fails to arrive raises a
/// doubt, which one small question to the server settles, so a single dropped
/// request changes nothing. While offline the question is repeated until the
/// server answers.
class ConnectionMonitor extends ChangeNotifier {
  ConnectionMonitor(this._api);

  static const Duration retryEvery = Duration(seconds: 5);
  static const Duration answerWithin = Duration(seconds: 8);

  final InflationApi _api;

  bool _offline = false;
  bool _checking = false;
  bool _paused = false;
  bool _disposed = false;
  Timer? _timer;

  bool get offline => _offline;

  Future<void> check() async {
    // Also stops the question's own failure from asking again.
    if (_checking || _disposed) return;
    _checking = true;
    var offline = false;
    try {
      await _api.compatibility().timeout(answerWithin);
    } on ApiException catch (e) {
      // Any other status is the server itself answering.
      offline = e.status == 0 || ApiClient.isGatewayFailure(e.status);
    } on TimeoutException {
      offline = true;
    } catch (_) {
      // An answer arrived, though not one that could be read.
    } finally {
      _checking = false;
    }
    if (_disposed) return;
    final changed = offline != _offline;
    _offline = offline;
    _schedule();
    if (changed) notifyListeners();
  }

  /// Nothing is asked while the app is out of sight.
  void pause() {
    _paused = true;
    _schedule();
  }

  void resume() {
    _paused = false;
    if (_offline) unawaited(check());
  }

  void _schedule() {
    _timer?.cancel();
    _timer = _offline && !_paused && !_disposed
        ? Timer(retryEvery, () => unawaited(check()))
        : null;
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
