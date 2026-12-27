import 'dart:async';

import 'package:flutter/foundation.dart';

import 'inflation_api.dart';

/// Whether the administrator has answered. The server is asked when the app
/// starts and then once an hour while it stays open, and nowhere else: the
/// Messages screen reads the conversation itself when it is opened. A failed
/// check says nothing and leaves the last answer.
class MessageInbox extends ChangeNotifier {
  MessageInbox(this._api);

  /// How often an open app asks.
  static const Duration every = Duration(hours: 1);

  final InflationApi _api;
  Timer? _timer;
  int _unread = 0;

  /// Replies the person has not opened yet.
  int get unread => _unread;

  /// Asks now, and again every [every] until [dispose].
  void start() {
    unawaited(check());
    _timer ??= Timer.periodic(every, (_) => unawaited(check()));
  }

  Future<void> check() async {
    try {
      setUnread((await _api.messages()).unreadCount);
    } catch (_) {
      // Offline, or a server without messages yet: nothing to tell.
    }
  }

  /// What the Messages screen found or did.
  void setUnread(int count) {
    if (count == _unread) return;
    _unread = count;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
