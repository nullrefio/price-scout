import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:nullref_inflation/models/capture.dart';
import 'package:nullref_inflation/models/constants.dart';
import 'package:nullref_inflation/models/queued_capture.dart';
import 'package:nullref_inflation/models/store.dart';
import 'package:nullref_inflation/services/capture_queue.dart';
import 'package:nullref_inflation/services/waiting_captures.dart';

import 'support/fakes.dart';

const StoreRef knownStore = StoreRef(
  storeId: 'store-1',
  name: 'Selver',
  city: 'Tallinn',
  countryCode: 'EE',
);

const CaptureFields fields = CaptureFields(
  scannedBarcode: '4740489001544',
  price: '2.60',
  currencyCode: 'EUR',
  priceType: PriceType.regular,
);

void main() {
  late Directory directory;
  late FakeServer server;
  late DateTime now;

  CaptureQueue newQueue() =>
      CaptureQueue(directory: directory, api: server.api, clock: () => now);

  Future<http.Response> accept(http.Request request) async =>
      request.url.path.endsWith('/store')
      ? jsonResponse(storeJson, 201)
      : jsonResponse(captureJson(status: 'Pending'), 201);

  Iterable<http.Request> uploads() =>
      server.requests.where((r) => r.url.path.endsWith('/capture'));

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('queue_test');
    server = FakeServer(accept);
    now = DateTime.utc(2026, 12, 14, 12);
  });

  tearDown(() => directory.delete(recursive: true));

  Future<QueuedCapture> add(
    CaptureQueue queue, {
    StoreRef store = knownStore,
    File? photo,
  }) => queue.enqueue(
    store: store,
    observedAt: DateTime.utc(2026, 12, 14, 11, 5),
    fields: fields,
    photo: photo,
  );

  Future<File> photoFile() =>
      File('${directory.path}/picked').writeAsBytes([0xff, 0xd8, 0xff, 0xd9]);

  test('a kept photo is gone after 7 days', () async {
    final kept = Directory('${directory.path}/kept')..createSync();
    File photo(String name, int days) => File('${kept.path}/$name.jpg')
      ..writeAsBytesSync([1])
      ..setLastModifiedSync(now.subtract(Duration(days: days)));
    final old = photo('old', 8);
    final recent = photo('recent', 6);

    await newQueue().load();

    expect(old.existsSync(), isFalse);
    expect(recent.existsSync(), isTrue);
  });

  test('uploads the contract fields and the photo, then forgets it', () async {
    final queue = newQueue();
    final item = await add(queue, photo: await photoFile());
    await queue.flush();

    final request = uploads().single;
    expect(formField(request, 'clientCaptureId'), item.clientCaptureId);
    expect(formField(request, 'storeId'), 'store-1');
    expect(formField(request, 'observedAt'), '2026-12-14T11:05:00');
    expect(formField(request, 'utcOffsetMinutes'), isNotNull);
    expect(formField(request, 'price'), '2.60');
    expect(formField(request, 'priceType'), 'Regular');
    expect(formField(request, 'name'), isNull);
    final body = latin1.decode(request.bodyBytes);
    expect(body, contains('name="photo"'));
    expect(body, contains('content-type: image/jpeg'));

    expect(queue.items, isEmpty);
    expect(queue.uploadedCount, 1);
    expect(
      directory.listSync().whereType<File>().map(
        (e) => e.uri.pathSegments.last,
      ),
      ['picked'],
    );
    // The phone keeps its copy until the price is verified or recorded.
    final kept = queue.keptPhoto(item.clientCaptureId)!;
    expect(kept.readAsBytesSync(), [0xff, 0xd8, 0xff, 0xd9]);
    queue.forgetPhoto(item.clientCaptureId);
    expect(kept.existsSync(), isFalse);
  });

  test('survives offline and a restart, and reuses the client id', () async {
    server.offline = true;
    final queue = newQueue();
    final item = await add(queue, photo: await photoFile());
    await queue.flush();
    expect(queue.items.single.attempts, 1);
    expect(queue.items.single.state, QueueState.waiting);

    server.offline = false;
    final restarted = newQueue();
    await restarted.load();
    expect(restarted.items.single.clientCaptureId, item.clientCaptureId);

    // Backed off, so not yet due.
    await restarted.flush();
    expect(uploads(), isEmpty);

    now = now.add(const Duration(minutes: 1));
    await restarted.flush();
    expect(
      formField(uploads().single, 'clientCaptureId'),
      item.clientCaptureId,
    );
    expect(restarted.items, isEmpty);
  });

  test('a server error or captive portal keeps the capture', () async {
    final queue = newQueue();
    server.handler = (_) async => jsonResponse({}, 500);
    await add(queue);
    await queue.flush();
    server.handler = (_) async =>
        http.Response('<html>Wi-Fi login</html>', 200);
    await queue.flush(ignoreBackoff: true);
    server.handler = (_) async => jsonResponse({'unexpected': true});
    await queue.flush(ignoreBackoff: true);
    expect(queue.items.single.attempts, 3);
    expect(queue.items.single.state, QueueState.waiting);
  });

  test('a refusal is kept as failed until edited or retried', () async {
    server.handler = (_) async =>
        jsonResponse({'errorMessage': 'Unknown currency.'}, 422);
    final queue = newQueue();
    final item = await add(queue);
    await queue.flush();
    expect(queue.items.single.state, QueueState.failed);
    expect(queue.items.single.lastError, 'Unknown currency.');

    await queue.flush(ignoreBackoff: true);
    expect(uploads(), hasLength(1));

    server.handler = accept;
    await queue.retry(item.clientCaptureId);
    expect(queue.items, isEmpty);
  });

  test('creates an added store before its capture, only once', () async {
    final draft = StoreRef.fromDraft(
      const StoreDraft(
        name: 'New shop',
        latitude: 59.4,
        longitude: 24.7,
        countryCode: 'EE',
        city: 'Tallinn',
      ),
    );
    server.handler = (r) async => r.url.path.endsWith('/store')
        ? jsonResponse(storeJson, 201)
        : jsonResponse({}, 500);
    final queue = newQueue();
    await add(queue, store: draft);
    await queue.flush();
    expect(queue.items.single.store.storeId, 'store-1');

    server.handler = accept;
    await queue.flush(ignoreBackoff: true);
    expect(
      server.requests.where((r) => r.url.path.endsWith('/store')),
      hasLength(1),
    );
    expect(formField(uploads().last, 'storeId'), 'store-1');
    expect(queue.items, isEmpty);
  });

  test('overlapping flushes send each capture once', () async {
    final gate = Completer<void>();
    server.handler = (r) async {
      await gate.future;
      return accept(r);
    };
    final queue = newQueue();
    final item = await add(queue);
    final first = queue.flush();
    final second = queue.flush(ignoreBackoff: true);
    while (!queue.isUploading(item.clientCaptureId)) {
      await Future<void>.delayed(const Duration(milliseconds: 1));
    }
    // Not while it is on the wire.
    await queue.delete(item.clientCaptureId);
    expect(queue.items, hasLength(1));
    gate.complete();
    await Future.wait([first, second]);
    expect(uploads(), hasLength(1));
    expect(queue.items, isEmpty);
  });

  test('up to three captures are on the wire at once, and all arrive', () async {
    final gate = Completer<void>();
    var onTheWire = 0;
    var most = 0;
    server.handler = (r) async {
      if (r.url.path.endsWith('/capture')) {
        most = max(most, ++onTheWire);
        await gate.future;
        onTheWire--;
      }
      return accept(r);
    };
    final queue = newQueue();
    for (var i = 0; i < 5; i++) {
      await add(queue);
    }
    final flushed = queue.flush();
    while (onTheWire < CaptureQueue.parallelUploads) {
      await Future<void>.delayed(const Duration(milliseconds: 1));
    }
    // Three are waiting on the server and the other two have not started.
    expect(uploads(), hasLength(CaptureQueue.parallelUploads));
    gate.complete();
    await flushed;
    expect(most, CaptureQueue.parallelUploads);
    expect(uploads(), hasLength(5));
    expect(queue.items, isEmpty);
  });

  test(
    'a missing photo fails that capture instead of sending without it',
    () async {
      final queue = newQueue();
      final item = await add(queue, photo: await photoFile());
      File('${directory.path}/${item.photoFileName}').deleteSync();
      await queue.flush();
      expect(uploads(), isEmpty);
      expect(queue.items.single.state, QueueState.failed);
    },
  );

  test('a capture being edited is not sent until released', () async {
    final queue = newQueue();
    final item = await add(queue);
    queue.hold(item.clientCaptureId);
    await queue.flush();
    expect(uploads(), isEmpty);
    expect(await queue.edit(item.clientCaptureId, fields), isTrue);
    queue.release(item.clientCaptureId);
    await queue.flush();
    expect(uploads(), hasLength(1));
    expect(await queue.edit(item.clientCaptureId, fields), isFalse);
  });

  test(
    'delete removes the files; a damaged file is left and counted',
    () async {
      File('${directory.path}/broken.json').writeAsStringSync('{');
      final queue = newQueue();
      await queue.load();
      expect(queue.unreadableCount, 1);
      final item = await add(queue);
      await queue.delete(item.clientCaptureId);
      expect(queue.items, isEmpty);
      expect(directory.listSync(), hasLength(1));
    },
  );

  test('each tag cut from one photo gets the phone\'s copy of it', () async {
    final queue = newQueue();
    await queue.keepPhoto('source', [1, 2, 3]);
    server.handler = (r) async => jsonResponse({
      'items': [
        {
          ...captureJson(captureId: 'cap-2', status: 'AwaitingVerification'),
          'clientCaptureId': 'second-tag',
          'photoClientCaptureId': 'source',
        },
      ],
    });

    await WaitingCaptures(server.api, queue: queue).refresh();
    queue.forgetPhoto('source');

    expect(queue.keptPhoto('second-tag')!.readAsBytesSync(), [1, 2, 3]);
  });

  test(
    'a tag whose place is known is shown alone, cut from the photo',
    () async {
      final queue = newQueue();
      // 200 x 100, red on the left half and blue on the right.
      final photo = img.Image(width: 200, height: 100);
      img.fill(photo, color: img.ColorRgb8(0, 0, 255));
      img.fillRect(
        photo,
        x1: 0,
        y1: 0,
        x2: 99,
        y2: 99,
        color: img.ColorRgb8(255, 0, 0),
      );
      await queue.keepPhoto('source', img.encodeJpg(photo, quality: 100));
      server.handler = (r) async => jsonResponse({
        'items': [
          {
            ...captureJson(captureId: 'cap-1', status: 'AwaitingVerification'),
            'clientCaptureId': 'source',
            'photoBox': {'x': 0.0, 'y': 0.0, 'width': 0.25, 'height': 1.0},
          },
          {
            ...captureJson(captureId: 'cap-2', status: 'AwaitingVerification'),
            'clientCaptureId': 'second-tag',
            'photoClientCaptureId': 'source',
            'photoBox': {'x': 0.75, 'y': 0.0, 'width': 0.25, 'height': 1.0},
          },
        ],
      });

      await WaitingCaptures(server.api, queue: queue).refresh();

      final first = img.decodeImage(
        queue.keptPhoto('source')!.readAsBytesSync(),
      )!;
      final second = img.decodeImage(
        queue.keptPhoto('second-tag')!.readAsBytesSync(),
      )!;
      // A quarter of the width and a little around it, not the whole 200 x 100.
      expect(first.width, inInclusiveRange(50, 60));
      expect(second.width, inInclusiveRange(50, 60));
      expect(first.height, 100);
      expect(first.getPixel(5, 50).r, greaterThan(200));
      expect(second.getPixel(second.width - 5, 50).b, greaterThan(200));
      // The whole photo is still there for the other tags.
      expect(
        img.decodeImage(queue.keptSource('source')!.readAsBytesSync())!.width,
        200,
      );

      queue.forgetPhoto('second-tag');
      expect(queue.keptPhoto('second-tag'), isNull);
    },
  );
}
