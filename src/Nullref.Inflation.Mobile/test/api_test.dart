import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/models/capture.dart';
import 'package:nullref_inflation/models/constants.dart';
import 'package:nullref_inflation/services/api_client.dart';
import 'package:nullref_inflation/services/identity_store.dart';

import 'support/fakes.dart';

Matcher apiError(int status) =>
    throwsA(isA<ApiException>().having((e) => e.status, 'status', status));

void main() {
  test('the device identity is made once and then reused', () async {
    final store = MemorySecureStore();
    final first = await IdentityStore(store).identity();
    final second = await IdentityStore(store).identity();
    expect(store.writes, 1);
    expect(second.deviceId, first.deviceId);
    expect(second.deviceSecret, first.deviceSecret);
    expect(base64Url.decode(first.deviceSecret), hasLength(32));
  });

  test('signs in once for concurrent calls and sends the token', () async {
    final server = FakeServer((_) async => jsonResponse({'items': []}));
    await Future.wait([server.api.captures(), server.api.products()]);
    expect(server.signIns, 1);
    expect(
      server.requests.map((r) => r.headers['Authorization']),
      everyElement('Bearer token1'),
    );
  });

  test('a 401 signs in again and repeats the request once', () async {
    final server = FakeServer(
      (r) async => r.headers['Authorization'] == 'Bearer token1'
          ? jsonResponse({}, 401)
          : jsonResponse(captureJson()),
    );
    final capture = await server.api.capture('cap-1');
    expect(capture.captureId, 'cap-1');
    expect(server.signIns, 2);
    expect(server.requests, hasLength(2));
  });

  test('a second 401 is reported, not retried for ever', () async {
    final server = FakeServer((_) async => jsonResponse({}, 401));
    await expectLater(server.api.capture('cap-1'), apiError(401));
    expect(server.requests, hasLength(2));
  });

  test('a 200 that is not JSON and a dead network are status 0', () async {
    final server = FakeServer((_) async => jsonResponse('x'));
    server.handler = (_) async => throw const FormatException();
    await expectLater(server.api.capture('a'), apiError(0));
    server.offline = true;
    await expectLater(server.api.capture('a'), apiError(0));
  });

  test('a validation reply becomes its messages', () async {
    final server = FakeServer(
      (_) async => jsonResponse({
        'errors': [
          {'propertyName': 'Price', 'errorMessage': 'Price is too high.'},
        ],
        'title': 'Invalid',
      }, 422),
    );
    await expectLater(
      server.api.capture('a'),
      throwsA(
        isA<ApiException>().having(
          (e) => e.message,
          'message',
          'Price is too high.',
        ),
      ),
    );
  });

  test('a refused address is never called', () async {
    final server = FakeServer((_) async => jsonResponse({}));
    final client = ApiClient(
      apiRoot: 'http://fake.test/api/v1',
      identities: IdentityStore(server.secureStore),
      configurationProblem: 'needs https',
    );
    await expectLater(client.get('capture'), apiError(0));
  });

  test('routes, queries and bodies follow the contract', () async {
    final server = FakeServer((r) async {
      if (r.url.path.contains('lookup')) return lookupResponse();
      if (r.method == 'PUT') return jsonResponse(captureJson());
      return jsonResponse({'items': []});
    });
    await server.api.captures(pageNumber: 2, status: CaptureStatus.needsReview);
    await server.api.nearbyStores(59.4, 24.7);
    expect(await server.api.lookupProduct('00000050457403'), isNull);
    await server.api.updateCapture(
      'cap-1',
      const CaptureFields(price: '2.30', unit: UnitType.gram),
    );

    final [list, nearby, lookup, update] = server.requests;
    expect(list.url.path, '/api/v1/capture');
    expect(list.url.queryParameters, {
      'pageNumber': '2',
      'pageSize': '20',
      'status': 'NeedsReview',
    });
    expect(nearby.method, 'POST');
    expect(nearby.url.query, isEmpty);
    expect(jsonDecode(nearby.body), {'latitude': 59.4, 'longitude': 24.7});
    expect(lookup.url.path, '/api/v1/product/lookup/00000050457403');
    expect(update.url.path, '/api/v1/capture/cap-1');
    final body = jsonDecode(update.body) as Map<String, dynamic>;
    expect(body['price'], 2.3);
    expect(body['unit'], 'Gram');
  });
}
