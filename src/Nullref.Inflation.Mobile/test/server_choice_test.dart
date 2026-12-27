import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/services/server_choice.dart';
import 'package:nullref_inflation/widgets/server_toggle.dart';
import 'package:provider/provider.dart';

const addresses = {
  Server.local: 'http://10.0.2.2:47318',
  Server.production: 'https://example.test',
};

void main() {
  late Directory directory;

  setUp(() => directory = Directory.systemTemp.createTempSync('server'));
  tearDown(() => directory.deleteSync(recursive: true));

  ServerChoice choice() =>
      ServerChoice(File('${directory.path}/server.txt'), addresses: addresses);

  test('starts local and keeps the choice', () async {
    final first = choice();
    await first.load();
    expect(first.current, Server.local);

    await first.select(Server.production);
    final second = choice();
    await second.load();

    expect(second.current, Server.production);
    expect(second.address, 'https://example.test');
  });

  test('an unreadable choice means local', () async {
    File('${directory.path}/server.txt').writeAsStringSync('staging');
    final damaged = choice();
    await damaged.load();
    expect(damaged.current, Server.local);
  });

  testWidgets('a release build, with no choice provided, shows no switch', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ServerToggle()));
    expect(find.byType(SegmentedButton<Server>), findsNothing);
  });

  testWidgets('the switch names the server in use', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<ServerChoice?>.value(
        value: choice(),
        child: const MaterialApp(home: Scaffold(body: ServerToggle())),
      ),
    );
    expect(find.text('Debug build: Local server'), findsOneWidget);
    expect(find.text('http://10.0.2.2:47318'), findsOneWidget);
  });
}
