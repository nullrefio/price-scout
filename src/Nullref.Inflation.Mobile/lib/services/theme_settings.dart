import 'dart:io';

import 'package:flutter/material.dart';

/// The person's choice of light, dark or the phone's setting, kept in a small
/// file. Until they pick one the app is dark (it is designed dark first).
class ThemeSettings extends ChangeNotifier {
  ThemeSettings(this.file);

  final File file;
  ThemeMode _mode = ThemeMode.dark;

  ThemeMode get mode => _mode;

  Future<void> load() async {
    try {
      _mode = ThemeMode.values.byName((await file.readAsString()).trim());
      notifyListeners();
    } catch (_) {
      // Missing or damaged: stay dark.
    }
  }

  /// The screen changes at once; the file is written after.
  Future<void> select(ThemeMode mode) async {
    if (mode == _mode) return;
    _mode = mode;
    notifyListeners();
    try {
      await file.parent.create(recursive: true);
      await file.writeAsString(mode.name, flush: true);
    } on FileSystemException {
      // The choice still holds until the app is closed.
    }
  }
}
