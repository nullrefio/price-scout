import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/services/api_client.dart';
import 'package:nullref_inflation/services/update_gate.dart';

import 'support/fakes.dart';

void main() {
  late FakeServer server;
  var now = DateTime(2026, 12, 16, 12);

  setUp(() {
    server = FakeServer((r) async => jsonResponse({'items': <Object>[]}));
    now = DateTime(2026, 12, 16, 12);
  });

  UpdateGate gate() => UpdateGate(server.api, level: 1, clock: () => now);

  test('only a level below the minimum blocks; no sign-in is needed', () async {
    final sut = gate();
    await sut.check();
    expect(sut.required, isFalse);
    expect(sut.offered, isFalse);

    server.compatibility = {'minLevel': 2};
    await sut.check();
    expect(sut.required, isTrue);
    expect(server.signIns, 0);
    expect(sut.downloadUrl, 'http://fake.test/app/');
  });

  test('with no signal nothing changes', () async {
    server.offline = true;
    final sut = gate();
    await sut.check();
    expect(sut.required, isFalse);

    server
      ..offline = false
      ..compatibility = {'minLevel': 2};
    await sut.check();
    server.offline = true;
    await sut.check();
    expect(sut.required, isTrue);
  });

  test('a return to the app checks again only after an hour', () async {
    final sut = gate();
    await sut.check();
    now = now.add(const Duration(minutes: 59));
    await sut.checkIfStale();
    expect(server.checks, 1);
    now = now.add(const Duration(minutes: 1));
    await sut.checkIfStale();
    expect(server.checks, 2);
  });

  test('a newer build is offered until put aside', () async {
    server.compatibility = {'minLevel': 1, 'recommendedLevel': 2};
    final sut = gate();
    await sut.check();
    expect(sut.offered, isTrue);
    sut.dismiss();
    await sut.check();
    expect(sut.offered, isFalse);
    expect(sut.required, isFalse);
  });

  test('any call turned away as too old blocks', () async {
    server.handler = (r) async =>
        jsonResponse({'code': 'app_update_required', 'minLevel': 2}, 426);
    final sut = gate();
    server.compatibility = {'minLevel': 2};

    await expectLater(server.api.captures(), throwsA(isA<ApiException>()));
    await pumpEventQueue();

    expect(sut.required, isTrue);
    expect(server.requests.single.headers['X-App-Api-Level'], '1');
  });
}
