import 'package:flutter/foundation.dart';

import '../models/store.dart';

/// The store being scanned in, once the person has chosen it. Kept only while
/// the app runs: nothing is picked for them, though the busiest stores
/// around are offered once.
class ChosenStore extends ChangeNotifier {
  StoreRef? _store;

  StoreRef? get store => _store;

  bool _offered = false;

  /// True the first time only: stores are offered once per start of
  /// the app, whatever the answer.
  bool takeOffer() {
    if (_offered) return false;
    return _offered = true;
  }

  set store(StoreRef? value) {
    _store = value;
    notifyListeners();
  }
}
