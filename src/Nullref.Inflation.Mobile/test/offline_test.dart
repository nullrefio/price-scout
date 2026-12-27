import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/l10n/l10n.dart';
import 'package:nullref_inflation/models/capture.dart';
import 'package:nullref_inflation/models/store.dart';
import 'package:nullref_inflation/services/api_client.dart';
import 'package:nullref_inflation/services/capture_queue.dart';
import 'package:nullref_inflation/services/connection_monitor.dart';
import 'package:nullref_inflation/widgets/offline_banner.dart';

import 'support/fakes.dart';

void main() {
  late FakeServer server;
  late ConnectionMonitor monitor;

  setUp(() {
    server = FakeServer((r) async => jsonResponse({'items': <Object>[]}));
    monitor = ConnectionMonitor(server.api);
    server.api.onUnreachable = monitor.check;
  });

  testWidgets('a banner while offline, which blocks nothing and leaves by '
      'itself', (tester) async {
    final directory = Directory.systemTemp.createTempSync('offline');
    addTearDown(() => directory.deleteSync(recursive: true));
    final queue = CaptureQueue(directory: directory, api: server.api);
    var taps = 0;
    await tester.runAsync(
      () => queue.enqueue(
        store: StoreRef.fromStore(Store.fromJson(storeJson)),
        observedAt: DateTime(2026, 12, 17),
        fields: const CaptureFields(),
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: OfflineBanner(
          monitor: monitor,
          queue: queue,
          child: TextButton(
            onPressed: () => taps++,
            child: const Text('under'),
          ),
        ),
      ),
    );
    expect(find.byKey(const Key('offline')), findsNothing);

    server.offline = true;
    await expectLater(server.api.captures(), throwsA(isA<ApiException>()));
    await tester.pump();
    expect(find.textContaining('Cannot connect'), findsOneWidget);
    expect(find.textContaining('Waiting to send: 1'), findsOneWidget);
    await tester.tap(find.text('under'));
    expect(taps, 1);

    server.offline = false;
    await tester.pump(ConnectionMonitor.retryEvery);
    await tester.pump();
    expect(find.byKey(const Key('offline')), findsNothing);
    monitor.dispose();
  });

  test('one failed call with the server answering changes nothing', () async {
    server.handler = (r) async => jsonResponse({'code': 'bad'}, 503);
    await expectLater(server.api.captures(), throwsA(isA<ApiException>()));
    await pumpEventQueue();
    expect(server.checks, 1);
    expect(monitor.offline, isFalse);
    monitor.dispose();
  });
}
