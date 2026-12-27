import 'dart:io';

import 'package:flutter/foundation.dart';

import '../l10n/l10n.dart';

/// The servers a debug build can talk to. A release build only ever uses
/// [production].
enum Server {
  local,
  production;

  String get label => switch (this) {
    local => l10n.meServerLocal,
    production => l10n.meServerProduction,
  };
}

/// The server in use, kept in a file so that it survives a restart. Changing it
/// rebuilds the app with that server's own sign-in and data.
class ServerChoice extends ChangeNotifier {
  ServerChoice(this._file, {required this.addresses});

  final File _file;
  final Map<Server, String> addresses;
  Server _current = Server.local;

  Server get current => _current;

  String get address => addresses[_current]!;

  Future<void> load() async {
    try {
      if (!await _file.exists()) return;
      final name = (await _file.readAsString()).trim();
      _current = Server.values.asNameMap()[name] ?? Server.local;
    } on FileSystemException {
      // The local server is the safe answer.
    }
  }

  Future<void> select(Server server) async {
    if (server == _current) return;
    _current = server;
    notifyListeners();
    try {
      await _file.writeAsString(server.name);
    } on FileSystemException {
      // The choice still holds until the app is closed.
    }
  }
}
