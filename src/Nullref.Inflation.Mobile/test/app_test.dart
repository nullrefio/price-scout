import 'dart:convert';
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nullref_inflation/services/inflation_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:nullref_inflation/utils/formatters.dart';
import 'package:nullref_inflation/config.dart';
import 'package:nullref_inflation/widgets/barcode_icon.dart';
import 'package:nullref_inflation/utils/barcode_detection.dart';
import 'package:nullref_inflation/app.dart';
import 'package:nullref_inflation/models/constants.dart';
import 'package:nullref_inflation/models/capture.dart';
import 'package:nullref_inflation/models/product.dart';
import 'package:nullref_inflation/models/queued_capture.dart';
import 'package:nullref_inflation/models/store.dart';
import 'package:go_router/go_router.dart';
import 'package:nullref_inflation/l10n/l10n.dart';
import 'package:nullref_inflation/routing/app_router.dart';
import 'package:nullref_inflation/screens/profile_screen.dart';
import 'package:nullref_inflation/services/language_settings.dart';
import 'package:nullref_inflation/utils/distance.dart';
import 'package:nullref_inflation/services/batch_camera.dart';
import 'package:nullref_inflation/services/camera_service.dart';
import 'package:nullref_inflation/services/capture_queue.dart';
import 'package:nullref_inflation/services/device_prefs.dart';
import 'package:nullref_inflation/services/update_gate.dart';
import 'package:nullref_inflation/widgets/trend_charts.dart';
import 'package:nullref_inflation/services/label_reader.dart';
import 'package:nullref_inflation/services/location_service.dart';
import 'package:nullref_inflation/services/store_cache.dart';
import 'package:nullref_inflation/services/theme_settings.dart';
import 'package:nullref_inflation/widgets/price_chart.dart';
import 'package:nullref_inflation/services/background_uploads.dart';

import 'support/fakes.dart';

/// Remembers what the app told the background service.
class RecordingBackground implements BackgroundUploads {
  final List<int> told = [];

  @override
  Future<void> pending(int count) async => told.add(count);
}

/// Records what the screens save. Real file work does not complete inside a
/// widget test's fake time; `queue_test.dart` covers it.
class RecordingQueue extends CaptureQueue {
  RecordingQueue(FakeServer server)
    : super(directory: Directory('unused'), api: server.api);

  final List<(StoreRef, CaptureFields)> saved = [];
  final List<File?> photos = [];
  final Map<String, QueuedCapture> queuedNow = {};
  final List<String> keptImages = [];

  /// The file handed back for an id that was kept.
  File? keptFile;

  @override
  Future<void> keepPhoto(String clientCaptureId, List<int> bytes) async {
    keptImages.add(clientCaptureId);
    if (keptFile case final file?) kept[clientCaptureId] = file;
  }

  /// Listed as still on the phone; empty unless a test fills it.
  List<QueuedCapture> unsent = [];

  /// Tells the listeners after a test changed [unsent].
  void changed() => notifyListeners();

  @override
  List<QueuedCapture> get items => unsent;

  final List<String> heldNow = [];
  final List<String> deleted = [];

  @override
  // Only a held capture is still on the phone; the rest count as sent.
  QueuedCapture? item(String clientCaptureId) =>
      heldNow.contains(clientCaptureId) ? queuedNow[clientCaptureId] : null;

  @override
  void hold(String clientCaptureId) => heldNow.add(clientCaptureId);

  @override
  void release(String clientCaptureId) => heldNow.remove(clientCaptureId);

  @override
  Future<void> delete(String clientCaptureId) async {
    queuedNow.remove(clientCaptureId);
    deleted.add(clientCaptureId);
  }

  @override
  Future<QueuedCapture> enqueue({
    required StoreRef store,
    required DateTime observedAt,
    int? utcOffsetMinutes,
    required CaptureFields fields,
    File? photo,
  }) async {
    saved.add((store, fields));
    photos.add(photo);
    final id = saved.length == 1 ? 'x' : 'q${saved.length - 1}';
    return queuedNow[id] = QueuedCapture(
      clientCaptureId: id,
      store: store,
      observedAt: observedAt,
      utcOffsetMinutes: utcOffsetMinutes ?? 0,
      fields: fields,
    );
  }

  @override
  Future<void> flush({bool ignoreBackoff = false}) async {}

  final Map<String, File> kept = {};
  final List<String> forgotten = [];

  @override
  File? keptPhoto(String clientCaptureId) => kept[clientCaptureId];

  @override
  void forgetPhoto(String clientCaptureId) {
    forgotten.add(clientCaptureId);
    kept.remove(clientCaptureId);
  }
}

class MemoryStoreCache extends StoreCache {
  MemoryStoreCache() : super(File('unused'));

  List<Store> stores = [];

  @override
  Future<void> clear() async => stores = [];

  @override
  Future<void> remember(double lat, double lon, List<Store> found) async =>
      stores = found;

  @override
  Future<List<Store>> near(
    double lat,
    double lon, {
    double within = StoreCache.radiusMetres,
  }) async => stores;
}

/// Keeps the choice in memory; `theme_settings_test.dart` covers the file.
class MemoryThemeSettings extends ThemeSettings {
  MemoryThemeSettings() : super(File('unused'));

  ThemeMode _chosen = ThemeMode.dark;

  @override
  ThemeMode get mode => _chosen;

  @override
  Future<void> select(ThemeMode mode) async {
    _chosen = mode;
    notifyListeners();
  }
}

/// Keeps the choices in memory.
class MemoryPrefs extends DevicePrefs {
  MemoryPrefs() : super(File('unused'));

  @override
  Future<void> write() async {}
}

class FakeLocation implements LocationService {
  LocationException? failure;
  GeoPoint position = const GeoPoint(59.4, 24.7);

  @override
  Future<GeoPoint> current() async {
    if (failure != null) throw failure!;
    return position;
  }

  @override
  Future<PlaceGuess?> describe(GeoPoint point) async =>
      const PlaceGuess(city: 'Tallinn', state: 'Harju', countryCode: 'EE');

  @override
  Future<void> openSettings(LocationFix fix) async {}
}

class FakeBatchCamera implements BatchCamera {
  FakeBatchCamera(this.directory);

  final Directory directory;
  int shots = 0;
  bool closed = false;

  @override
  Future<void> open() async {}

  @override
  Widget preview({VoidCallback? onTap}) => GestureDetector(
    key: const Key('batchPreview'),
    behavior: HitTestBehavior.opaque,
    onTap: onTap,
    child: const SizedBox.expand(),
  );

  @override
  Widget tools() => const Text('2.0×', key: Key('zoomLevel'));

  @override
  Future<File> shoot() async =>
      File('${directory.path}/shot${shots++}.jpg')..writeAsBytesSync([1]);

  @override
  Future<void> close() async => closed = true;
}

class FakeCamera implements CameraService {
  late FakeBatchCamera batch = FakeBatchCamera(
    Directory.systemTemp.createTempSync('batch'),
  );

  @override
  BatchCamera batchCamera() => batch;

  /// What the live scanner returns, by the title it was opened with.
  final Map<String, String?> codes = {'Scan the shelf tag': '4740489001544'};
  final List<String> scans = [];
  final List<String> prompts = [];
  File? photo;
  final List<File> discarded = [];

  @override
  Future<String?> scanBarcode(
    BuildContext context, {
    required String title,
    String? hint,
    bool productOnly = false,
  }) async {
    scans.add(title);
    if (hint != null) prompts.add(hint);
    return codes[title];
  }

  /// What the gallery gives, and how often it was asked.
  List<PickedPhoto?> gallery = [];
  int picks = 0;

  @override
  Future<List<PickedPhoto?>> pickPhotos() async {
    picks++;
    return gallery.take(1).toList();
  }

  int photosAsked = 0;

  @override
  Future<File?> takeLabelPhoto() async {
    photosAsked++;
    return photo;
  }

  @override
  Future<void> discardPhoto(File photo) async => discarded.add(photo);
}

class FakeLabelReader implements LabelReader {
  LabelScan scan = const LabelScan();

  /// Set to hold a read until it is completed.
  Completer<LabelScan>? pending;

  @override
  Future<LabelScan> read(File photo) => pending?.future ?? Future.value(scan);
}

void main() {
  var trendsAnswer = trendsJson();
  setUp(() => trendsAnswer = trendsJson());
  late FakeServer server;
  late RecordingQueue queue;
  late FakeLocation location;
  late MemoryStoreCache cache;
  late MemoryCatalog catalog;
  late FakeCamera camera;
  late FakeLabelReader reader;
  late List<Map<String, dynamic>> nearby;
  late MemoryThemeSettings theme;
  late MemoryPrefs prefs;

  setUp(() {
    nearby = [storeJson];
    theme = MemoryThemeSettings();
    prefs = MemoryPrefs();
    server = FakeServer((r) async {
      final path = r.url.path;
      if (path.endsWith('/store/nearby')) {
        return jsonResponse({'items': nearby}, 201);
      }
      if (path.endsWith('/store')) {
        final body = jsonDecode(r.body) as Map<String, dynamic>;
        return jsonResponse({
          ...storeJson,
          'storeId': 'store-new',
          'name': body['name'],
        }, 201);
      }
      if (path.contains('/product/lookup/')) return lookupResponse();
      if (path.endsWith('/scan-session')) {
        return jsonResponse({
          'items': [
            {
              'scanSessionId': 's1',
              'storeName': 'Selver',
              'startedAt': '2026-12-14T12:00:00',
              'endedAt': '2026-12-14T12:18:00',
              'scanCount': 5,
            },
          ],
          'totalPages': 1,
        });
      }
      if (path.endsWith('/profile')) {
        return jsonResponse({
          'contributorId': 'c1',
          'signedUpAt': '2026-12-14T12:00:00',
          'captureCount': 12,
          'acceptedCount': 9,
          'needsReviewCount': 2,
          'pendingCount': 1,
          'productCount': 7,
          'storeCount': 3,
          'sessionCount': 4,
          'sessionScanCount': 10,
          'scanningMinutes': 65,
          'scansThisWeek': 3,
          'weekStreak': 2,
        });
      }
      if (path.endsWith('/trends/overview')) {
        return jsonResponse(trendsAnswer);
      }
      if (path.endsWith('/profile/price-change')) {
        return jsonResponse({
          'items': [
            {
              'productId': 'p1',
              'name': 'EGGS',
              'countryCode': 'EE',
              'currencyCode': 'EUR',
              'unit': 'Piece',
              'firstMonth': '2026-10-01',
              'firstUnitPrice': 0.4,
              'firstPackSize': 10,
              'latestMonth': '2026-12-01',
              'latestUnitPrice': 0.5,
              'latestPackSize': 6,
              'changePercent': 25,
            },
          ],
          'medianChangePercent': 25,
        });
      }
      return jsonResponse({'items': <Object>[]});
    });
    queue = RecordingQueue(server);
    location = FakeLocation();
    cache = MemoryStoreCache();
    catalog = MemoryCatalog();
    camera = FakeCamera();
    reader = FakeLabelReader();
  });

  /// The stores offered on opening are turned down, unless [keepPrompt].
  Future<void> start(
    WidgetTester tester, {
    LanguageSettings? language,
    bool keepPrompt = false,
    BackgroundUploads? background,
  }) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      InflationApp(
        api: server.api,
        queue: queue,
        location: location,
        camera: camera,
        storeCache: cache,
        catalog: catalog,
        labelReader: reader,
        themeSettings: theme,
        prefs: prefs,
        language: language,
        background: background ?? const NoBackgroundUploads(),
      ),
    );
    await tester.pumpAndSettle();
    final none = find.byKey(const Key('offerNone'));
    if (!keepPrompt && none.evaluate().isNotEmpty) {
      await tester.tap(none);
      await tester.pumpAndSettle();
    }
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  /// Below the fold on the default screen.
  Future<void> openAdvanced(WidgetTester tester) async {
    await tester.ensureVisible(find.text('Advanced'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Advanced');
  }

  Future<void> advanced(WidgetTester tester, String entry) async {
    await tapText(tester, 'Profile');
    await openAdvanced(tester);
    await tester.ensureVisible(find.text(entry));
    await tester.pumpAndSettle();
    await tapText(tester, entry);
  }

  /// Straight there: these servers answer every path with captures, which the
  /// Profile tab cannot read.
  Future<void> openHistory(WidgetTester tester) async {
    unawaited(
      tester.element(find.byType(NavigationBar)).push(AppRoutes.history),
    );
    await tester.pumpAndSettle();
  }

  /// The store on the Add screen, if none is chosen yet, then Take photo. With
  /// no [store] the screen is left at step 1.
  Future<void> openCamera(
    WidgetTester tester, {
    String? store = 'Selver',
  }) async {
    if (store == null) return;
    if (find.byKey(const Key('takePhoto')).evaluate().isEmpty) {
      await tapText(tester, store);
    }
    await tester.tap(find.byKey(const Key('takePhoto')));
    await tester.pumpAndSettle();
  }

  testWidgets('three tabs; the technical items are under Me, Advanced', (
    tester,
  ) async {
    await start(tester);
    for (final tab in ['Scan', 'Products', 'Profile']) {
      expect(find.widgetWithText(NavigationBar, tab), findsOneWidget);
    }
    expect(find.textContaining('Today'), findsNothing);

    // Tall enough for Details to be built below an open Advanced.
    tester.view.physicalSize = const Size(1080, 6000);
    await tapText(tester, 'Profile');
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Appearance'), findsNothing);
    await tapText(tester, 'Advanced');
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Privacy and terms'), findsOneWidget);

    expect(find.text('14 Dec 2026'), findsNothing);
    await tapText(tester, 'Details');
    expect(find.text('14 Dec 2026'), findsOneWidget);
    expect(find.widgetWithText(Card, 'Scans sent'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(
      find.text('12 of 50 scans. 38 to go to Bargain Hunter.'),
      findsOneWidget,
    );
    expect(find.text('Inflation Oracle'), findsOneWidget);
  });

  testWidgets('the profile opens the privacy and terms text', (tester) async {
    await start(tester);
    await advanced(tester, 'Privacy and terms');

    expect(find.text('Who you are'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Store data'), 200);
    expect(find.text('Terms of use'), findsOneWidget);
  });

  testWidgets('Our goal sits above Privacy and opens its page', (tester) async {
    await start(tester);
    await tapText(tester, 'Profile');
    await openAdvanced(tester);

    await tester.ensureVisible(find.text('Our goal'));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('Our goal')).dy,
      lessThan(tester.getTopLeft(find.text('Privacy and terms')).dy),
    );
    await tapText(tester, 'Our goal');

    expect(find.text('An open record of what things really cost'), findsOne);
  });

  testWidgets('Trends shows the index, and a touch picks a month', (
    tester,
  ) async {
    await start(tester);
    await tapText(tester, 'Products');
    await tapText(tester, 'Trends');

    expect(find.text('+3.7%'), findsOneWidget);
    expect(find.text('December 2026: 106.9'), findsOneWidget);
    await tester.tapAt(
      tester.getTopLeft(find.byType(IndexChart)) + const Offset(41, 90),
    );
    await tester.pumpAndSettle();
    // Twelve months back from the latest.
    expect(find.text('December 2025: 103.3'), findsOneWidget);

    await tapText(tester, 'All');
    expect(find.text('December 2026: 106.9'), findsOneWidget);
    await tapText(tester, 'Bakery');
    expect(find.text('+5.6%'), findsOneWidget);
  });

  testWidgets('Trends shows movers, smaller packs, chains and sales', (
    tester,
  ) async {
    await start(tester);
    await tapText(tester, 'Products');
    await tapText(tester, 'Trends');

    expect(find.text('Meadow Lane Grape Jelly'), findsOneWidget);
    expect(find.text('-15.2%'), findsOneWidget);
    expect(find.text('Products that got smaller this year: 6'), findsOneWidget);
    expect(find.text('500 g → 450 g'), findsNWidgets(5));
    expect(find.text('+11.1% per kg'), findsNWidgets(5));
    await tester.ensureVisible(find.text('Show all'));
    await tapText(tester, 'Show all');
    expect(find.text('500 g → 450 g'), findsNWidgets(6));
    expect(find.text('11.7% cheaper'), findsOneWidget);
    expect(find.text('21.4% dearer'), findsOneWidget);
    expect(find.text('8.1%'), findsOneWidget);
  });

  testWidgets('Trends says so when there are too few prices', (tester) async {
    trendsAnswer = {
      'item': {'countryCode': '', 'currencyCode': ''},
    };
    await start(tester);
    await tapText(tester, 'Products');
    await tapText(tester, 'Trends');

    expect(
      find.textContaining('Not enough prices yet for this chart.'),
      findsNWidgets(4),
    );
    expect(find.text('No smaller packs found.'), findsOneWidget);
  });

  testWidgets('Trends in Products shows how scanned prices moved', (
    tester,
  ) async {
    await start(tester);
    await tapText(tester, 'Products');
    await tapText(tester, 'Trends');

    expect(find.text('+25%'), findsNWidgets(2));
    expect(find.textContaining('The pack got smaller.'), findsOneWidget);
  });

  testWidgets('the profile shows the streak and asks before deleting', (
    tester,
  ) async {
    await start(tester);
    await tapText(tester, 'Profile');
    expect(find.text('2 week streak'), findsOneWidget);
    expect(find.text('3 of 10 scans this week.'), findsOneWidget);

    // Tucked away: not visible until Advanced is opened.
    expect(find.text('Delete my data'), findsNothing);
    await openAdvanced(tester);
    await tester.ensureVisible(find.text('Delete my data'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Delete my data');
    await tapText(tester, 'Cancel');

    expect(server.requests.where((r) => r.method == 'DELETE'), isEmpty);

    final signInsBefore = server.signIns;
    final deviceBefore = server.secureStore.values.values.single;
    await tester.ensureVisible(find.text('Delete my data'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Delete my data');
    await tapText(tester, 'Delete');

    expect(server.requests.where((r) => r.method == 'DELETE'), hasLength(1));
    expect(server.secureStore.values.values.single, isNot(deviceBefore));
    expect(server.signIns, greaterThan(signInsBefore));
    expect(find.text('Your data has been deleted.'), findsOneWidget);
  });

  testWidgets('Change asks first, then takes a new device ID', (tester) async {
    InflationApi.unlimitedIdChange = false;
    addTearDown(() => InflationApi.unlimitedIdChange = kDebugMode);
    final inner = server.handler;
    server.handler = (r) async => r.url.path.endsWith('/profile/change-id')
        ? http.Response('', 204)
        : inner(r);
    await start(tester);
    await tapText(tester, 'Profile');
    await openAdvanced(tester);
    await tester.ensureVisible(find.byKey(const Key('changeId')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('changeId')));
    await tester.pumpAndSettle();
    expect(find.textContaining('same as creating a new account'), findsOne);
    await tapText(tester, 'Cancel');
    expect(
      server.requests.where((r) => r.url.path.endsWith('/profile/change-id')),
      isEmpty,
    );

    final deviceBefore = server.secureStore.values.values.single;
    await tester.tap(find.byKey(const Key('changeId')));
    await tester.pumpAndSettle();
    await tapText(tester, 'Change ID');

    expect(
      server.requests.where((r) => r.url.path.endsWith('/profile/change-id')),
      hasLength(1),
    );
    expect(server.secureStore.values.values.single, isNot(deviceBefore));
    expect(find.text('You now have a new device ID.'), findsOneWidget);
  });

  testWidgets('Change in a debug build sends no request and still changes', (
    tester,
  ) async {
    InflationApi.unlimitedIdChange = true;
    addTearDown(() => InflationApi.unlimitedIdChange = kDebugMode);
    await start(tester);
    await tapText(tester, 'Profile');
    await openAdvanced(tester);
    await tester.ensureVisible(find.byKey(const Key('changeId')));
    await tester.pumpAndSettle();
    final deviceBefore = server.secureStore.values.values.single;

    await tester.tap(find.byKey(const Key('changeId')));
    await tester.pumpAndSettle();
    await tapText(tester, 'Change ID');

    expect(
      server.requests.where((r) => r.url.path.endsWith('/profile/change-id')),
      isEmpty,
    );
    expect(server.secureStore.values.values.single, isNot(deviceBefore));
    expect(find.text('You now have a new device ID.'), findsOneWidget);
  });

  testWidgets('Change keeps the ID when the account is under a day old', (
    tester,
  ) async {
    InflationApi.unlimitedIdChange = false;
    addTearDown(() => InflationApi.unlimitedIdChange = kDebugMode);
    final inner = server.handler;
    server.handler = (r) async => r.url.path.endsWith('/profile/change-id')
        ? jsonResponse({
            'code': 'id_change_limited',
            'message': 'This ID was made less than a day ago.',
          }, 429)
        : inner(r);
    await start(tester);
    await tapText(tester, 'Profile');
    await openAdvanced(tester);
    await tester.ensureVisible(find.byKey(const Key('changeId')));
    await tester.pumpAndSettle();
    final deviceBefore = server.secureStore.values.values.single;

    await tester.tap(find.byKey(const Key('changeId')));
    await tester.pumpAndSettle();
    await tapText(tester, 'Change ID');

    expect(server.secureStore.values.values.single, deviceBefore);
    expect(
      find.text('You can change your ID once a day. Try again later.'),
      findsOneWidget,
    );
  });

  testWidgets('Advanced lists scan sessions with scans and time', (
    tester,
  ) async {
    await start(tester);
    await advanced(tester, 'Scan sessions');

    expect(find.text('Selver'), findsOneWidget);
    expect(find.text('5 scans'), findsOneWidget);
    expect(find.textContaining('18 min'), findsOneWidget);
  });

  testWidgets('choosing light in Appearance changes the theme', (tester) async {
    await start(tester);
    await advanced(tester, 'Appearance');

    final context = tester.element(find.text('Theme'));
    expect(Theme.of(context).brightness, Brightness.dark);

    await tapText(tester, 'Light');

    expect(theme.mode, ThemeMode.light);
    expect(Theme.of(context).brightness, Brightness.light);
  });

  testWidgets('the store list starts at 1 km and can be widened and searched', (
    tester,
  ) async {
    await start(tester);
    await openCamera(tester, store: null);
    Map<String, dynamic> lastSearch() =>
        jsonDecode(
              server.requests
                  .lastWhere((r) => r.url.path.endsWith('/store/nearby'))
                  .body,
            )
            as Map<String, dynamic>;
    expect(lastSearch()['radiusMetres'], 1000);
    expect(lastSearch().containsKey('search'), isFalse);

    await tester.tap(find.byKey(const Key('radius')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('5 km').last);
    await tester.pumpAndSettle();
    expect(lastSearch()['radiusMetres'], 5000);

    nearby = [];
    await tester.enterText(find.byKey(const Key('storeSearch')), 'corner');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(lastSearch()['search'], 'corner');
    expect(find.text('No store with that name within 5 km.'), findsOneWidget);
    expect(find.text('Add a store'), findsOneWidget);
  });

  testWidgets(
    'debug: the Undefined distance searches stores by text anywhere',
    (tester) async {
      await start(tester);
      await openCamera(tester, store: null);
      Map<String, dynamic> lastSearch() =>
          jsonDecode(
                server.requests
                    .lastWhere((r) => r.url.path.endsWith('/store/nearby'))
                    .body,
              )
              as Map<String, dynamic>;

      await tester.tap(find.byKey(const Key('radius')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Undefined').last);
      await tester.pumpAndSettle();
      // Nothing is asked until there is text.
      expect(
        find.textContaining('Type name, city, state or country'),
        findsOneWidget,
      );

      await tester.enterText(
        find.byKey(const Key('storeSearch')),
        'walmart, cairo, ga',
      );
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(lastSearch()['anywhere'], true);
      expect(lastSearch()['search'], 'walmart, cairo, ga');
      expect(find.text(storeJson['name'] as String), findsOneWidget);

      // Going back to a distance looks around the phone again.
      await tester.tap(find.byKey(const Key('radius')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('1 km').last);
      await tester.pumpAndSettle();
      expect(lastSearch().containsKey('anywhere'), isFalse);
      expect(lastSearch()['radiusMetres'], 1000);
    },
  );

  testWidgets('no store within 1 km offers to add one, without leaving Add', (
    tester,
  ) async {
    nearby = [];
    await start(tester);
    await openCamera(tester, store: null);

    expect(find.byKey(const Key('storeName')), findsNothing);
    await tapText(tester, 'Add a store');
    expect(find.byKey(const Key('storeName')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('storeName')), 'Corner shop');
    await tester.tap(find.widgetWithText(FilledButton, 'Add store'));
    await tester.pumpAndSettle();
    expect(find.text('Corner shop'), findsOneWidget);
  });

  testWidgets('offline, offers remembered stores and accepts a new one', (
    tester,
  ) async {
    cache.stores = [Store.fromJson(storeJson)];
    server.offline = true;
    await start(tester);

    await openCamera(tester, store: null);
    expect(
      find.text('Could not connect. Check your signal and try again.'),
      findsOneWidget,
    );
    expect(find.textContaining('seen here before'), findsOneWidget);

    await tapText(tester, 'Add a store');
    expect(find.widgetWithText(TextFormField, 'Tallinn'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('storeName')), 'Corner shop');
    await tester.tap(find.widgetWithText(FilledButton, 'Add store'));
    await tester.pumpAndSettle();
    expect(find.text('Corner shop'), findsOneWidget);
  });

  testWidgets('a location failure is explained, with a way to settings', (
    tester,
  ) async {
    location.failure = const LocationException(
      'Location is turned off.',
      fix: LocationFix.locationSettings,
    );
    await start(tester);
    await openCamera(tester, store: null);
    expect(find.text('Location is turned off.'), findsOneWidget);
    expect(find.text('Open settings'), findsOneWidget);
  });

  testWidgets('History shows empty, then error with no made-up rows', (
    tester,
  ) async {
    await start(tester);
    await openHistory(tester);
    expect(find.text('Nothing here yet.'), findsOneWidget);

    server.offline = true;
    await tester.fling(
      find.text('Nothing here yet.'),
      const Offset(0, 900),
      2000,
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Could not connect. Check your signal and try again.'),
      findsOneWidget,
    );
    expect(find.text('Nothing here yet.'), findsNothing);
  });

  testWidgets('a NeedsReview capture is verified from History', (tester) async {
    server.handler = (r) async => r.url.path.endsWith('/capture')
        ? jsonResponse({
            'items': [captureJson()],
          })
        : jsonResponse(captureJson());
    await start(tester);
    await openHistory(tester);
    await tapText(tester, 'Verify');
    await tester.enterText(find.byKey(const Key('name')), 'Kanamunad');
    await tapText(tester, 'Verify');

    final put = server.requests.singleWhere((r) => r.method == 'PUT');
    expect(put.url.path, '/api/v1/capture/cap-1');
    expect(put.body, contains('"name":"Kanamunad"'));
    expect(put.body, contains('"price":2.6'));
    expect(find.text('History'), findsOneWidget);
  });

  testWidgets('a held capture is shown in History and verified as read', (
    tester,
  ) async {
    final held = {
      ...captureJson(status: 'AwaitingVerification'),
      'name': 'Kanamunad',
      'nameEn': 'Chicken eggs',
      'nameEnIsMachine': true,
      'reviewReasons': <String>[],
    };
    server.handler = (r) async => r.url.path.endsWith('/capture')
        ? jsonResponse({
            'items': [held],
          })
        : jsonResponse(held);
    await start(tester);
    await openHistory(tester);
    expect(
      find.byKey(const ValueKey('status-AwaitingVerification')),
      findsOneWidget,
    );
    await tapText(tester, 'Verify');
    expect(find.textContaining('Translated by machine'), findsNothing);
    await tapText(tester, 'Verify');

    final put = server.requests.singleWhere((r) => r.method == 'PUT');
    expect(put.body, contains('"name":"Kanamunad"'));
    expect(put.body, contains('"nameEn":"Chicken eggs"'));
    expect(put.body, contains('"quantity":6'));
  });

  testWidgets('a held capture is discarded from History, after asking', (
    tester,
  ) async {
    var gone = false;
    server.handler = (r) async {
      if (r.method == 'DELETE') {
        gone = true;
        return http.Response('', 204);
      }
      return jsonResponse({
        'items': [if (!gone) captureJson()],
      });
    };
    await start(tester);
    await openHistory(tester);
    await tapText(tester, 'Discard');
    await tapText(tester, 'Keep');
    expect(server.requests.where((r) => r.method == 'DELETE'), isEmpty);

    await tapText(tester, 'Discard');
    await tester.tap(find.widgetWithText(TextButton, 'Discard').last);
    await tester.pumpAndSettle();

    final delete = server.requests.singleWhere((r) => r.method == 'DELETE');
    expect(delete.url.path, '/api/v1/capture/cap-1');
    expect(find.text('Nothing here yet.'), findsOneWidget);
  });

  testWidgets('the Verify screen can discard the capture', (tester) async {
    var gone = false;
    server.handler = (r) async {
      if (r.method == 'DELETE') {
        gone = true;
        return http.Response('', 204);
      }
      return r.url.path.endsWith('/capture')
          ? jsonResponse({
              'items': [if (!gone) captureJson()],
            })
          : jsonResponse(captureJson());
    };
    await start(tester);
    await openHistory(tester);
    await tapText(tester, 'Verify');
    await tapText(tester, 'Discard');
    await tester.tap(find.widgetWithText(TextButton, 'Discard').last);
    await tester.pumpAndSettle();

    expect(server.requests.where((r) => r.method == 'DELETE'), hasLength(1));
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Nothing here yet.'), findsOneWidget);
  });

  group('the card on Add follows the server', () {
    late bool waits;

    setUp(() {
      waits = true;
      server.handler = (r) async {
        if (r.url.path.endsWith('/store/nearby')) {
          return jsonResponse({
            'items': [storeJson],
          }, 201);
        }
        if (r.method == 'DELETE') {
          waits = false;
          return http.Response('', 204);
        }
        if (r.method == 'PUT') waits = false;
        final held = captureJson(status: 'AwaitingVerification');
        return r.url.path.endsWith('/capture')
            ? jsonResponse({
                'items': [if (waits) held],
              })
            : jsonResponse(held);
      };
    });

    final card = find.text('1 price to check');

    /// Back to the first tab from the History screen.
    Future<void> home(WidgetTester tester) async {
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tapText(tester, 'Scan');
    }

    testWidgets('verifying in History clears it', (tester) async {
      await start(tester);
      expect(card, findsOneWidget);

      await openHistory(tester);
      await tapText(tester, 'Verify');
      await tapText(tester, 'Verify');
      await home(tester);

      expect(card, findsNothing);
    });

    testWidgets('discarding in History clears it', (tester) async {
      await start(tester);
      await openHistory(tester);
      await tapText(tester, 'Discard');
      await tester.tap(find.widgetWithText(TextButton, 'Discard').last);
      await tester.pumpAndSettle();
      await home(tester);

      expect(card, findsNothing);
    });
  });

  testWidgets('a verified price stays in History, with nothing left to do', (
    tester,
  ) async {
    var verified = false;
    server.handler = (r) async {
      if (r.method == 'PUT') verified = true;
      final one = captureJson(
        status: verified ? 'Accepted' : 'AwaitingVerification',
      );
      final status = r.url.queryParameters['status'];
      return r.url.path.endsWith('/capture')
          ? jsonResponse({
              'items': [if (status == null || status == one['status']) one],
            })
          : jsonResponse(one);
    };
    await start(tester);
    expect(find.text('1 price to check'), findsOneWidget);
    await openHistory(tester);
    // Offered even for one.
    expect(find.byKey(const Key('acceptAll')), findsOneWidget);
    await tapText(tester, 'Verify');
    await tapText(tester, 'Verify');

    expect(find.byKey(const ValueKey('capture-cap-1')), findsOneWidget);
    expect(find.text('Verify'), findsNothing);
    expect(find.byKey(const Key('acceptAll')), findsNothing);
  });

  /// Which of the three steps the strip shows as in hand, from 1.
  int step(WidgetTester tester) => [1, 2, 3].singleWhere(
    (i) => tester
        .widget<Semantics>(find.byKey(Key('step$i')))
        .properties
        .selected!,
  );

  group('the stores offered on opening', () {
    /// Seven stores, as the server orders them when asked by scans.
    void serveRanked() {
      final others = server.handler;
      server.handler = (r) async {
        if (!r.url.path.endsWith('/store/nearby')) return others(r);
        return jsonResponse({
          'items': [
            for (var i = 1; i <= 7; i++)
              {...storeJson, 'storeId': 'store-$i', 'name': 'Shop $i'},
          ],
        }, 201);
      };
    }

    testWidgets('the top five within 1 km, and a tap chooses one', (
      tester,
    ) async {
      serveRanked();
      await start(tester, keepPrompt: true);
      expect(find.text('Which store are you at?'), findsOneWidget);
      expect(find.byKey(const Key('offer4')), findsOneWidget);
      expect(find.byKey(const Key('offer5')), findsNothing);
      final asked =
          jsonDecode(
                server.requests
                    .lastWhere((r) => r.url.path.endsWith('/store/nearby'))
                    .body,
              )
              as Map<String, dynamic>;
      expect(asked['mostScannedFirst'], isTrue);
      expect(asked['radiusMetres'], 1000);

      await tester.tap(find.byKey(const Key('offer1')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('takePhoto')), findsOneWidget);
      expect(prefs.lastStore?.store.name, 'Shop 2');
    });

    testWidgets('None of these leaves the list, and it is not asked again', (
      tester,
    ) async {
      await start(tester, keepPrompt: true);
      await tapText(tester, 'None of these');
      expect(find.text('Where are you?'), findsOneWidget);
      expect(find.byKey(const Key('takePhoto')), findsNothing);

      await tapText(tester, 'Selver');
      await tester.tap(find.byKey(const Key('changeStore')));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('offline, remembered stores come most scanned first', (
      tester,
    ) async {
      cache.stores = [
        Store.fromJson(storeJson),
        Store.fromJson({
          ...storeJson,
          'storeId': 'store-2',
          'name': 'Busy',
          'scanCount': 9,
        }),
      ];
      server.offline = true;
      await start(tester, keepPrompt: true);
      expect(
        find.descendant(
          of: find.byKey(const Key('offer0')),
          matching: find.text('Busy'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('nothing is asked with no store near', (tester) async {
      nearby = [];
      await start(tester, keepPrompt: true);
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Where are you?'), findsOneWidget);
    });

    testWidgets('nothing is asked with no position', (tester) async {
      location.failure = const LocationException('Location is turned off.');
      await start(tester, keepPrompt: true);
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Where are you?'), findsOneWidget);
    });
  });

  testWidgets('step 1 is the store, none picked beforehand; then the photo', (
    tester,
  ) async {
    await prefs.rememberStore(
      StoreRef.fromStore(Store.fromJson(storeJson)),
      location.position,
    );
    await start(tester);
    expect(find.text('Where are you?'), findsOneWidget);
    expect(find.byKey(const Key('takePhoto')), findsNothing);
    expect(step(tester), 1);

    await tapText(tester, 'Selver');
    expect(find.text('Where are you?'), findsNothing);
    expect(find.byKey(const Key('chosenStore')), findsOneWidget);
    expect(step(tester), 2);
    expect(find.text('Scan price tags'), findsOneWidget);
    // An ordinary button, not a hero one.
    expect(tester.getSize(find.byKey(const Key('takePhoto'))).height, 48);

    // The choice holds for the next photo.
    await openCamera(tester);
    // The store is named there; changing it is the previous screen's job.
    expect(find.text('Selver'), findsOneWidget);
    expect(find.text('Change'), findsNothing);
    await tapText(tester, 'Done');
    expect(find.byKey(const Key('takePhoto')), findsOneWidget);

    await tester.tap(find.byKey(const Key('changeStore')));
    await tester.pumpAndSettle();
    expect(find.text('Where are you?'), findsOneWidget);
    expect(step(tester), 1);
  });

  testWidgets('with prices waiting the strip is at step 3', (tester) async {
    final others = server.handler;
    server.handler = (r) async => r.url.path.endsWith('/capture')
        ? jsonResponse({
            'items': [captureJson(status: 'AwaitingVerification')],
          })
        : others(r);
    await start(tester);
    expect(step(tester), 1);
    await tapText(tester, 'Selver');
    expect(step(tester), 3);
    await tester.tap(find.byKey(const Key('check')));
    await tester.pumpAndSettle();
    expect(find.text('Check prices'), findsOneWidget);
  });

  testWidgets('languages are listed by their English names', (tester) async {
    expect(
      LanguageSettings.englishNames.values,
      orderedEquals([...LanguageSettings.englishNames.values]..sort()),
    );
    expect(LanguageSettings.names.keys, LanguageSettings.englishNames.keys);
    await start(tester);
    await tapText(tester, 'Profile');
    await tester.tap(find.byKey(const Key('language')));
    await tester.pumpAndSettle();
    double top(String code) =>
        tester.getTopLeft(find.byKey(Key('language-$code'))).dy;
    expect(top('nl'), lessThan(top('en')));
    expect(top('en'), lessThan(top('et')));
    expect(find.text('Dutch'), findsOneWidget);
  });

  testWidgets('uploads are off until allowed in Me', (tester) async {
    await start(tester);
    await tapText(tester, 'Selver');
    expect(find.byKey(const Key('gallery')), findsNothing);
    await openCamera(tester);
    expect(find.byKey(const Key('gallery')), findsNothing);
    await tapText(tester, 'Done');
    await tapText(tester, 'Profile');
    await tester.tap(find.byKey(const Key('allowUploads')));
    await tester.pumpAndSettle();
    expect(prefs.allowUploads, isTrue);
    await tapText(tester, 'Scan');
    expect(find.byKey(const Key('gallery')), findsOneWidget);
    await openCamera(tester);
    expect(find.byKey(const Key('gallery')), findsOneWidget);
  });

  testWidgets('tapping the picture takes the photo', (tester) async {
    await start(tester);
    await openCamera(tester);
    await tester.tap(find.byKey(const Key('batchPreview')));
    await tester.pumpAndSettle();
    expect(find.text('1 photo'), findsOneWidget);
  });

  testWidgets('portrait: the zoom level is in the top strip, right aligned', (
    tester,
  ) async {
    await start(tester);
    await openCamera(tester);
    final bar = tester.getRect(find.byType(AppBar));
    final zoom = tester.getRect(find.byKey(const Key('zoomLevel')));
    expect(bar.contains(zoom.center), isTrue);
    expect(zoom.right, greaterThan(bar.width / 2));
  });

  testWidgets('landscape: the picture fills the left, the buttons the right', (
    tester,
  ) async {
    await start(tester);
    await openCamera(tester);
    tester.view.physicalSize = const Size(2000, 900);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpAndSettle();
    final size = tester.view.physicalSize / tester.view.devicePixelRatio;
    final shutter = tester.getRect(find.byKey(const Key('shutter')));
    expect(shutter.left, greaterThan(size.width / 2));
    expect(find.byType(AppBar), findsNothing);
    // The zoom level stays with the store name, in the column.
    expect(
      tester.getRect(find.byKey(const Key('zoomLevel'))).left,
      greaterThan(size.width / 2),
    );
    expect(find.byKey(const Key('undo')), findsOneWidget);
    expect(find.byKey(const Key('batchDone')), findsOneWidget);
  });

  testWidgets('auto verify is on for a new install, and a change is kept', (
    tester,
  ) async {
    await start(tester);
    expect(prefs.autoVerify, isTrue);
    await tapText(tester, 'Profile');
    await tester.tap(find.byKey(const Key('autoVerify')));
    await tester.pumpAndSettle();
    expect(prefs.autoVerify, isFalse);
  });

  test(
    'auto verify: new install on, older saved file without it stays off',
    () async {
      final dir = Directory.systemTemp.createTempSync();
      final file = File('${dir.path}/prefs.json');
      expect((DevicePrefs(file)..load()).autoVerify, isTrue);
      await file.writeAsString('{"allowUploads":true}');
      final old = DevicePrefs(file);
      await old.load();
      expect(old.autoVerify, isFalse);
    },
  );

  testWidgets('Debugging is off until switched on in Profile', (tester) async {
    await start(tester);
    expect(prefs.debugging, isFalse);
    await tapText(tester, 'Profile');
    await tester.ensureVisible(find.byKey(const Key('debugging')));
    await tester.tap(find.byKey(const Key('debugging')));
    await tester.pumpAndSettle();
    expect(prefs.debugging, isTrue);
  });

  testWidgets('Read electronic tag tile shows only with Debugging on', (
    tester,
  ) async {
    await start(tester);
    await tapText(tester, 'Profile');
    expect(find.byKey(const Key('readNfcTag')), findsNothing);
    await tester.ensureVisible(find.byKey(const Key('debugging')));
    await tester.tap(find.byKey(const Key('debugging')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('readNfcTag')), findsOneWidget);
    for (final k in ['scanBluetooth', 'scanWifi', 'wirelessReport']) {
      expect(find.byKey(Key(k)), findsOneWidget);
    }
    await tester.tap(find.byKey(const Key('debugging')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('readNfcTag')), findsNothing);
    for (final k in ['scanBluetooth', 'scanWifi', 'wirelessReport']) {
      expect(find.byKey(Key(k)), findsNothing);
    }
  });

  for (final on in [true, false]) {
    testWidgets('after Done, what was saved by itself (auto verify $on)', (
      tester,
    ) async {
      await prefs.setAutoVerify(on);
      List<String> ids() => [...queue.queuedNow.keys];
      server.handler = (r) async {
        final path = r.url.path;
        if (path.endsWith('/store/nearby')) {
          return jsonResponse({
            'items': [storeJson],
          }, 201);
        }
        if (path.endsWith('/capture')) {
          final status = r.url.queryParameters['status'];
          return jsonResponse({
            'items': [
              if (ids().length == 2 && status == 'Accepted')
                {
                  ...captureJson(captureId: 'saved', status: 'Accepted'),
                  'clientCaptureId': ids()[0],
                  'verifiedAutomatically': on,
                },
              if (ids().length == 2 && status == 'AwaitingVerification')
                {
                  ...captureJson(
                    captureId: 'held',
                    status: 'AwaitingVerification',
                  ),
                  'clientCaptureId': ids()[1],
                },
            ],
          });
        }
        return jsonResponse({'items': <Object>[]});
      };
      reader.scan = const LabelScan();
      await start(tester);
      await openCamera(tester);
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byKey(const Key('shutter')));
        await tester.pumpAndSettle();
      }
      await tapText(tester, 'Done');
      // Soon enough that the message, which goes by itself, is still up.
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      expect(ids(), hasLength(2));
      for (final (_, fields) in queue.saved) {
        expect(fields.autoVerify, on);
        expect(fields.toFormFields()['autoVerify'], on ? 'true' : null);
      }
      expect(
        find.descendant(
          of: find.byKey(const Key('autoSummary')),
          matching: find.text('1 price saved, 1 needs a look'),
          matchRoot: true,
        ),
        on ? findsOneWidget : findsNothing,
      );
      expect(
        find.byKey(const Key('autoToast')),
        on ? findsOneWidget : findsNothing,
      );
    });
  }

  testWidgets('all saved by itself is said once, and offers Scan again', (
    tester,
  ) async {
    await prefs.setAutoVerify(true);
    List<String> ids() => [...queue.queuedNow.keys];
    server.handler = (r) async {
      if (r.url.path.endsWith('/store/nearby')) {
        return jsonResponse({
          'items': [storeJson],
        }, 201);
      }
      if (r.url.path.endsWith('/capture')) {
        return jsonResponse({
          'items': [
            if (ids().length == 2 &&
                r.url.queryParameters['status'] == 'Accepted')
              for (var i = 0; i < 2; i++)
                {
                  ...captureJson(captureId: 'saved$i', status: 'Accepted'),
                  'clientCaptureId': ids()[i],
                  'verifiedAutomatically': true,
                },
          ],
        });
      }
      return jsonResponse({'items': <Object>[]});
    };
    reader.scan = const LabelScan();
    await start(tester);
    await openCamera(tester);
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.byKey(const Key('shutter')));
      await tester.pumpAndSettle();
    }
    await tapText(tester, 'Done');
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('All done. 2 prices saved.'), findsOneWidget);
    expect(find.byKey(const Key('autoToast')), findsOneWidget);
    expect(find.text('2 prices saved'), findsOneWidget);

    // It goes by itself, and later looks do not bring it back.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('autoToast')), findsNothing);

    await tester.tap(find.byKey(const Key('backToScan')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('allDone')), findsNothing);
  });

  testWidgets('sent captures show a status icon and a legend explains it', (
    tester,
  ) async {
    server.handler = (r) async {
      if (r.url.path.endsWith('/capture')) {
        return jsonResponse({
          'items': [
            captureJson(captureId: 'a', status: 'Accepted'),
            captureJson(captureId: 'b', status: 'Rejected'),
          ],
        });
      }
      return jsonResponse({'items': <Object>[]});
    };
    await start(tester);
    final router = GoRouter.of(tester.element(find.byType(NavigationBar)));
    unawaited(router.push(AppRoutes.sentCaptures));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('status-Accepted')), findsOneWidget);
    expect(find.byKey(const ValueKey('status-Rejected')), findsOneWidget);
    // No pill with words on the card itself.
    expect(find.byType(Chip), findsNothing);

    await tester.tap(find.byKey(const Key('sentLegend')));
    await tester.pumpAndSettle();
    for (final status in CaptureStatus.values) {
      expect(find.text(status.label), findsOneWidget, reason: status.wire);
    }
    await tapText(tester, 'Done');
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('a build too old shows only the update screen', (tester) async {
    server.compatibility = {'minLevel': 2};
    await start(tester);
    expect(find.text('Update required'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    server.compatibility = {'minLevel': 1};
    await tester.tap(find.byKey(const Key('checkAgain')));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('the hourly check blocks a build that has since aged', (
    tester,
  ) async {
    await start(tester);
    expect(server.checks, 1);
    server.compatibility = {'minLevel': 2};
    await tester.pump(const Duration(hours: 1));
    await tester.pumpAndSettle();
    expect(server.checks, 2);
    expect(find.byKey(const Key('update')), findsOneWidget);
  });

  testWidgets('an update that is only offered can be put aside', (
    tester,
  ) async {
    server.compatibility = {'minLevel': 1, 'recommendedLevel': 2};
    await start(tester);
    expect(find.byKey(const Key('updateOffer')), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    await tapText(tester, 'Later');
    expect(find.byKey(const Key('updateOffer')), findsNothing);
  });

  testWidgets('Verify shows the phone copy, then goes on to the next one', (
    tester,
  ) async {
    final done = <String>{};
    Map<String, dynamic> held(String id) => {
      ...captureJson(captureId: id, status: 'AwaitingVerification'),
      'clientCaptureId': 'client-$id',
      'reviewReasons': <String>[],
    };
    server.handler = (r) async {
      final id = r.url.pathSegments.last;
      if (r.method == 'PUT' || r.method == 'DELETE') {
        done.add(id);
        return r.method == 'DELETE'
            ? http.Response('', 204)
            : jsonResponse(held(id));
      }
      if (id != 'capture') return jsonResponse(held(id));
      return jsonResponse({
        'items': [
          for (final each in ['a', 'b'])
            if (!done.contains(each)) held(each),
        ],
      });
    };
    queue.kept['client-a'] = File('a.jpg');
    await start(tester);
    await openHistory(tester);
    await tester.tap(find.text('Verify').first);
    await tester.pumpAndSettle();

    expect(find.text('Next of 2: 1'), findsOneWidget);
    expect(find.byKey(const Key('photo')), findsOneWidget);

    // The photo can be saved to the phone only with Debugging on.
    expect(find.byKey(const Key('savePhoto')), findsNothing);
    final asked = <Object?>[];
    const channel = MethodChannel('inflation/photos');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      asked.add(call.arguments);
      return true;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    await prefs.setDebugging(true);
    await tester.pump();
    await tester.tap(find.byKey(const Key('savePhoto')));
    await tester.pumpAndSettle();
    expect(asked, [
      {'path': 'a.jpg', 'name': 'price-scout-a.jpg'},
    ]);
    expect(find.text('Photo saved to Pictures/Price Scout.'), findsOneWidget);
    // The message covers the Verify button until it goes.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('verify')));
    await tester.pumpAndSettle();

    expect(find.text('Next of 2: 2'), findsOneWidget);
    expect(find.byKey(const Key('photo')), findsNothing);
    expect(queue.forgotten, contains('client-a'));

    await tapText(tester, 'Discard');
    await tester.tap(find.widgetWithText(TextButton, 'Discard').last);
    await tester.pumpAndSettle();

    expect(find.text('History'), findsOneWidget);
    expect(done, {'a', 'b'});
    expect(queue.forgotten, containsAll(['client-a', 'client-b']));
  });

  testWidgets('Verify marks what to check and claims nothing without a sign', (
    tester,
  ) async {
    final held = {
      ...captureJson(status: 'AwaitingVerification'),
      'name': 'Kanamunad',
      'reviewReasons': <String>[],
      'fieldChecks': {'name': 'confident', 'price': 'check'},
    };
    server.handler = (r) async => r.url.path.endsWith('/capture')
        ? jsonResponse({
            'items': [held],
          })
        : jsonResponse(held);
    await start(tester);
    await openHistory(tester);
    await tapText(tester, 'Verify');

    // The price was doubted; no English name or brand is normal, and the
    // size, unit, currency and barcode say nothing either way.
    expect(find.text('1 field to check'), findsOneWidget);
    expect(find.text('Check'), findsOneWidget);
    expect(find.text('Not read'), findsNWidgets(2));
    expect(find.bySemanticsLabel('Read from the photo'), findsWidgets);

    await tester.enterText(find.byKey(const Key('price')), '2,70');
    await tester.pumpAndSettle();
    expect(find.text('1 field to check'), findsNothing);
  });

  testWidgets('Verify will not record a price without a product code', (
    tester,
  ) async {
    final held = {
      ...captureJson(status: 'AwaitingVerification'),
      'scannedBarcode': '2012345678903',
      'name': 'Kanamunad',
      'reviewReasons': <String>[],
    };
    server.handler = (r) async => r.url.path.endsWith('/capture')
        ? jsonResponse({
            'items': [held],
          })
        : jsonResponse(held);
    await start(tester);
    await openHistory(tester);
    await tapText(tester, 'Verify');
    await tester.tap(find.byKey(const Key('verify')));
    await tester.pumpAndSettle();

    expect(find.textContaining('to verify this price'), findsOneWidget);
    expect(find.byKey(const Key('noProductCode')), findsOneWidget);
    expect(server.requests.where((r) => r.method == 'PUT'), isEmpty);

    camera.codes['Scan the product barcode'] = '4740489001544';
    await tapText(tester, 'Scan product barcode');
    expect(find.text('Scan product barcode'), findsNothing);
    expect(find.widgetWithText(TextFormField, '4740489001544'), findsOneWidget);
  });

  testWidgets('miles chosen on Profile rule the store finder', (tester) async {
    await start(tester);
    Map<String, dynamic> lastSearch() =>
        jsonDecode(
              server.requests
                  .lastWhere((r) => r.url.path.endsWith('/store/nearby'))
                  .body,
            )
            as Map<String, dynamic>;
    expect(lastSearch()['radiusMetres'], 1000);
    await tester.tap(find.byKey(const Key('radius')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('5 km').last);
    await tester.pumpAndSettle();

    await tapText(tester, 'Profile');
    await tester.tap(find.byKey(const Key('distanceUnit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('unit-miles')));
    await tester.pumpAndSettle();
    await tapText(tester, 'Scan');

    // The like choice in the other list, asked for in metres.
    expect(prefs.distanceUnit, DistanceUnit.miles);
    expect(lastSearch()['radiusMetres'], 4828);
    expect(find.text('3 mi'), findsOneWidget);
    expect(find.textContaining(' ft'), findsWidgets);
    expect(find.textContaining(' km'), findsNothing);
  });

  group('languages', () {
    testWidgets('English until another is chosen on Me', (tester) async {
      final language = LanguageSettings();
      await start(tester, language: language);
      expect(language.locale.languageCode, 'en');
      expect(find.text('Where are you?'), findsOneWidget);
      // The tab says where you are; no header repeats it.
      expect(find.byType(AppBar), findsNothing);

      await tapText(tester, 'Profile');
      expect(find.byType(AppBar), findsNothing);
      await tester.tap(find.byKey(const Key('language')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('language-de')));
      await tester.pumpAndSettle();

      expect(language.locale.languageCode, 'de');
      final german = lookupAppLocalizations(const Locale('de'));
      expect(find.text(german.meLanguage), findsOneWidget);
      expect(find.text('Language'), findsNothing);
    });

    test('the phone\'s language is suggested when the app has it', () {
      expect(LanguageSettings.suggestFor(const [Locale('de', 'AT')]), 'de');
      // The first one the app has, in the person's order.
      expect(
        LanguageSettings.suggestFor(const [Locale('ja'), Locale('et', 'EE')]),
        'et',
      );
      expect(LanguageSettings.suggestFor(const [Locale('nn', 'NO')]), 'nb');
      expect(LanguageSettings.suggestFor(const [Locale('ja')]), 'en');
      expect(LanguageSettings.suggestFor(const []), 'en');
    });

    test('only a first launch with a file asks', () async {
      final folder = Directory.systemTemp.createTempSync('language');
      addTearDown(() => folder.deleteSync(recursive: true));
      final file = File('${folder.path}/language.txt');

      final first = LanguageSettings(file);
      await first.load();
      expect(first.needsChoice, isTrue);
      await first.confirm('en');
      expect(first.needsChoice, isFalse);
      expect(file.readAsStringSync(), 'en');

      final again = LanguageSettings(file);
      await again.load();
      expect(again.needsChoice, isFalse);

      final memory = LanguageSettings();
      await memory.load().catchError((Object _) {});
      expect(memory.needsChoice, isFalse);
    });

    testWidgets('the first launch asks and keeps the answer', (tester) async {
      final folder = Directory.systemTemp.createTempSync('language');
      addTearDown(() => folder.deleteSync(recursive: true));
      final file = File('${folder.path}/language.txt');
      final language = LanguageSettings(file);
      await tester.runAsync(language.load);
      await start(tester, language: language, keepPrompt: true);

      expect(find.byKey(const Key('language-prompt')), findsOneWidget);
      // All the languages are listed.
      expect(find.byKey(const Key('language-de')), findsOneWidget);
      await tester.tap(find.byKey(const Key('language-de')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('language-prompt')), findsNothing);
      expect(language.locale.languageCode, 'de');
      expect(language.needsChoice, isFalse);
    });

    test('the choice is kept', () async {
      final folder = Directory.systemTemp.createTempSync('language');
      addTearDown(() => folder.deleteSync(recursive: true));
      final file = File('${folder.path}/language.txt');
      await LanguageSettings(file).select('fi');
      final again = LanguageSettings(file);
      await again.load();
      expect(again.locale.languageCode, 'fi');
      await again.select('en');
    });

    for (final code in LanguageSettings.names.keys) {
      testWidgets('$code fits a narrow phone with large text', (tester) async {
        final language = LanguageSettings();
        await language.select(code);
        await prefs.setAllowUploads(true);
        final others = server.handler;
        server.handler = (r) async {
          final path = r.url.path;
          if (path.endsWith('/store/nearby')) {
            return jsonResponse({
              'items': [storeJson],
            }, 201);
          }
          if (path.contains('/profile') ||
              path.contains('/trends') ||
              path.endsWith('/scan-session')) {
            return others(r);
          }
          final held = captureJson(status: 'AwaitingVerification');
          return path.endsWith('/capture')
              ? jsonResponse({
                  'items': [held],
                })
              : jsonResponse(held);
        };
        await start(tester, language: language, keepPrompt: true);
        tester.view.physicalSize = const Size(720, 1480);
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpAndSettle();
        // The stores offered on opening have to fit too.
        await tester.tap(find.byKey(const Key('offerNone')));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull, reason: '$code step 1');
        final gate = tester
            .element(find.byType(NavigationBar))
            .read<UpdateGate>();
        server.compatibility = {'minLevel': 1, 'recommendedLevel': 2};
        await gate.check();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$code update offer');
        server.compatibility = {'minLevel': 9};
        await gate.check();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$code update screen');
        server.compatibility = {'minLevel': 1};
        await gate.check();
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.text('Selver'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.ensureVisible(find.text('Selver'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Selver'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$code step 2');
        final router = GoRouter.of(tester.element(find.byType(NavigationBar)));
        final store = StoreRef.fromStore(Store.fromJson(storeJson));
        for (final (route, extra) in <(String, Object?)>[
          (AppRoutes.batch, store),
          (AppRoutes.batchReview, null),
          (AppRoutes.fix('cap-1'), null),
          (AppRoutes.history, null),
          (AppRoutes.appearance, null),
          (AppRoutes.privacy, null),
          (AppRoutes.sessions, null),
          (AppRoutes.sentCaptures, null),
          (AppRoutes.addStore, const GeoPoint(59.4, 24.7)),
        ]) {
          unawaited(router.push(route, extra: extra));
          await tester.pumpAndSettle();
          if (route == AppRoutes.batch) {
            // The whole row: sharing it, a long label is cut off.
            expect(
              tester.getSize(find.byKey(const Key('shutter'))).width,
              328,
              reason: '$code shutter',
            );
          }
          expect(tester.takeException(), isNull, reason: '$code $route');
          router.pop();
          await tester.pumpAndSettle();
        }
        expect(tester.takeException(), isNull, reason: '$code home');
        for (final tab in [AppRoutes.products, AppRoutes.profile]) {
          router.go(tab);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: '$code $tab');
        }
        // Every trends card, with a category chosen and the legend shown.
        router.go(AppRoutes.products);
        await tester.pumpAndSettle();
        await tester.tap(
          find.text(lookupAppLocalizations(Locale(code)).productTrends),
        );
        await tester.pumpAndSettle();
        final bakery = find.text(
          lookupAppLocalizations(Locale(code)).catBakery,
        );
        await tester.ensureVisible(bakery);
        await tester.pumpAndSettle();
        await tester.tap(bakery);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$code trends');
        router.go(AppRoutes.profile);
        await tester.pumpAndSettle();
        // Me, with everything opened, and the language list.
        final table = lookupAppLocalizations(Locale(code));
        final page = find
            .descendant(
              of: find.byType(ProfileScreen),
              matching: find.byType(Scrollable),
            )
            .first;
        Future<void> show(Finder finder, double delta) async {
          await tester.scrollUntilVisible(finder, delta, scrollable: page);
          await tester.ensureVisible(finder);
          await tester.pumpAndSettle();
        }

        await show(find.text(table.meAdvanced), 100);
        await tester.tap(find.text(table.meAdvanced));
        await tester.pumpAndSettle();
        await tester.drag(page, const Offset(0, -3000));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$code advanced');
        await show(find.byKey(const Key('language')), -100);
        await tester.tap(find.byKey(const Key('language')));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$code languages');
        await tester.tapAt(const Offset(10, 10));
        await tester.pumpAndSettle();
        await language.select('en');
      });
    }
  });

  group('batch mode', () {
    Map<String, dynamic> held(String id, int hour, {bool doubted = false}) => {
      ...captureJson(captureId: id, status: 'AwaitingVerification'),
      'name': 'Item $id',
      'observedAt': '2026-12-14T1$hour:00:00',
      'reviewReasons': <String>[],
      'fieldChecks': {if (doubted) 'price': 'check'},
    };

    Future<void> openBatch(WidgetTester tester) async {
      await start(tester);
      await openCamera(tester);
    }

    Future<void> shoot(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('shutter')));
      await tester.pumpAndSettle();
    }

    setUp(() {
      server.handler = (r) async {
        if (r.url.path.endsWith('/store/nearby')) {
          return jsonResponse({
            'items': [storeJson],
          }, 201);
        }
        return jsonResponse({'items': <Object>[]});
      };
      reader.scan = const LabelScan();
    });

    testWidgets('instructions show until they are dismissed, for good', (
      tester,
    ) async {
      await openBatch(tester);
      expect(find.byKey(const Key('batchHint')), findsOneWidget);
      expect(find.text('Upload'), findsNothing);

      await tapText(tester, 'Got it');
      expect(find.byKey(const Key('batchHint')), findsNothing);
      expect(prefs.batchHintSeen, isTrue);

      await tapText(tester, 'Done');
      await openCamera(tester);
      expect(find.byKey(const Key('batchHint')), findsNothing);
    });

    testWidgets('the three buttons are one height, Undo outlined', (
      tester,
    ) async {
      await openBatch(tester);
      await shoot(tester);
      for (final key in ['undo', 'shutter', 'batchDone']) {
        expect(tester.getSize(find.byKey(Key(key))).height, 48, reason: key);
      }
      final undo = tester.getCenter(find.byKey(const Key('undo'))).dx;
      final done = tester.getCenter(find.byKey(const Key('batchDone'))).dx;
      expect(undo, lessThan(done));
      final material = tester.widget<Material>(
        find
            .descendant(
              of: find.byKey(const Key('undo')),
              matching: find.byType(Material),
            )
            .first,
      );
      expect((material.shape! as OutlinedBorder).side.width, 1.5);
    });

    testWidgets('each shot is saved; the counter and Undo last follow', (
      tester,
    ) async {
      await openBatch(tester);
      await shoot(tester);
      await shoot(tester);
      reader.scan = const LabelScan();
      await shoot(tester);

      expect(find.text('3 photos'), findsOneWidget);
      expect(find.textContaining('needs a look'), findsNothing);
      expect(queue.saved.map((s) => s.$2.price), [null, null, null]);
      expect(queue.saved.first.$2.currencyCode, isNull);
      expect(queue.photos, everyElement(isNotNull));
      // All but the newest have been let go.
      expect(queue.heldNow, ['q2']);

      await tapText(tester, 'Undo last');
      expect(find.text('2 photos'), findsOneWidget);
      expect(queue.deleted, ['q2']);

      await tester.tap(find.byKey(const Key('batchDone')));
      await tester.pumpAndSettle();
      expect(find.text('Check prices'), findsOneWidget);
      expect(queue.heldNow, isEmpty);
      expect(camera.batch.closed, isTrue);
    });

    testWidgets('Done shows it is working while shots are still being read, '
        'and a second tap does nothing', (tester) async {
      await openBatch(tester);
      reader.pending = Completer<LabelScan>();
      await tester.tap(find.byKey(const Key('shutter')));
      await tester.pump();
      await tester.pump();

      await tester.tap(find.byKey(const Key('batchDone')));
      await tester.pump();
      expect(find.byKey(const Key('batchWorking')), findsOneWidget);
      // None of the one shot has been read yet.
      expect(find.text('0 / 1'), findsOneWidget);
      expect(find.text('Check prices'), findsNothing);
      final done = tester.widget<FilledButton>(
        find.byKey(const Key('batchDone')),
      );
      expect(done.onPressed, isNull);
      // Greyed out: tapping again is ignored.
      await tester.tap(find.byKey(const Key('batchDone')), warnIfMissed: false);
      await tester.pump();
      expect(find.byKey(const Key('batchWorking')), findsOneWidget);

      reader.pending!.complete(const LabelScan());
      await tester.pumpAndSettle();
      expect(find.text('Check prices'), findsOneWidget);
    });

    testWidgets('the background service is told how many captures wait', (
      tester,
    ) async {
      final background = RecordingBackground();
      await start(tester, background: background);
      expect(background.told, [0]);

      queue.unsent = [
        QueuedCapture(
          clientCaptureId: 'w1',
          store: StoreRef.fromStore(Store.fromJson(storeJson)),
          observedAt: DateTime(2026, 12, 18),
          utcOffsetMinutes: 0,
          fields: const CaptureFields(),
        ),
      ];
      queue.changed();
      await tester.pump();
      expect(background.told, [0, 1]);

      queue.unsent = [];
      queue.changed();
      await tester.pump();
      expect(background.told, [0, 1, 0]);
    });

    testWidgets('no Accept all button while the Ready queue is empty', (
      tester,
    ) async {
      final waiting = [held('amber', 2, doubted: true)];
      server.handler = (r) async {
        final path = r.url.path;
        if (path.endsWith('/capture')) {
          return jsonResponse({'items': waiting});
        }
        return jsonResponse(held(path.split('/').last, 2, doubted: true));
      };
      await start(tester);
      unawaited(
        tester.element(find.byType(NavigationBar)).push(AppRoutes.batchReview),
      );
      await tester.pumpAndSettle();

      expect(find.text('Need a look (1)'), findsOneWidget);
      expect(find.byKey(const Key('reviewAmber')), findsOneWidget);
      expect(find.byKey(const Key('verifyAll')), findsNothing);
    });

    testWidgets(
      'price discrepancies have their own list; Dismiss all clears it',
      (tester) async {
        Map<String, dynamic> off(String id, int hour) => {
          ...held(id, hour),
          'status': 'NeedsReview',
          'reviewReasons': [
            'Price divided by size is 5.75 per kilogram, but the label says 6.10.',
          ],
          'fieldChecks': {'price': 'check', 'size': 'check'},
        };
        final waiting = [
          off('d1', 1),
          off('d2', 2),
          held('amber', 3, doubted: true),
        ];
        server.handler = (r) async {
          final path = r.url.path;
          final id = path.split('/').last;
          if (r.method == 'DELETE') {
            waiting.removeWhere((c) => c['captureId'] == id);
            return http.Response('', 204);
          }
          if (path.endsWith('/capture')) {
            return jsonResponse({'items': waiting});
          }
          return jsonResponse(waiting.firstWhere((c) => c['captureId'] == id));
        };
        await start(tester);
        unawaited(
          tester
              .element(find.byType(NavigationBar))
              .push(AppRoutes.batchReview),
        );
        await tester.pumpAndSettle();

        expect(find.text('Need a look (1)'), findsOneWidget);
        expect(find.text('Price discrepancy (2)'), findsOneWidget);

        await tester.tap(find.byKey(const Key('dismissDiscrepancy')));
        await tester.pumpAndSettle();
        expect(find.text('Dismiss all (2)?'), findsOneWidget);
        expect(server.requests.where((r) => r.method == 'DELETE'), isEmpty);
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('Dismiss all'),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          server.requests
              .where((r) => r.method == 'DELETE')
              .map((r) => r.url.path.split('/').last),
          ['d1', 'd2'],
        );
        expect(find.textContaining('Price discrepancy'), findsNothing);
        // The other list is untouched.
        expect(find.text('Need a look (1)'), findsOneWidget);
      },
    );

    testWidgets('Verify all clean sends the clean ones and leaves the rest', (
      tester,
    ) async {
      final waiting = [
        held('c', 3),
        held('amber', 2, doubted: true),
        held('a', 1),
      ];
      server.handler = (r) async {
        final path = r.url.path;
        if (r.method == 'PUT') {
          final id = path.split('/').last;
          waiting.removeWhere((c) => c['captureId'] == id);
          return jsonResponse(held(id, 1));
        }
        if (path.endsWith('/capture')) {
          return jsonResponse({'items': waiting});
        }
        final id = path.split('/').last;
        return jsonResponse(held(id, 2, doubted: id == 'amber'));
      };
      await start(tester);
      unawaited(
        tester.element(find.byType(NavigationBar)).push(AppRoutes.batchReview),
      );
      await tester.pumpAndSettle();

      expect(find.text('Need a look (1)'), findsOneWidget);
      expect(find.text('Ready (2)'), findsOneWidget);
      double top(String name) => tester.getTopLeft(find.text(name)).dy;
      expect(top('Item amber'), lessThan(top('Item a')));
      expect(top('Item a'), lessThan(top('Item c')));

      await tester.tap(find.byKey(const Key('verifyAll')));
      await tester.pumpAndSettle();
      // Nothing goes until the count and what stays behind are seen.
      expect(find.text('Accept 2 prices?'), findsOneWidget);
      expect(
        find.text('1 stay in the list: price to check (1).'),
        findsOneWidget,
      );
      expect(server.requests.where((r) => r.method == 'PUT'), isEmpty);
      await tester.tap(find.byKey(const Key('confirmAccept')));
      await tester.pumpAndSettle();
      expect(find.text('Accepted 2, 1 needs a look'), findsOneWidget);
      expect(
        server.requests
            .where((r) => r.method == 'PUT')
            .map((r) => r.url.path.split('/').last),
        ['a', 'c'],
      );
      expect(find.text('Item a'), findsNothing);

      await tester.tap(find.byKey(const Key('reviewAmber')));
      await tester.pumpAndSettle();
      expect(find.text('1 field to check'), findsOneWidget);
    });

    testWidgets('Accept all takes those beyond the first page too', (
      tester,
    ) async {
      final waiting = [for (var i = 0; i < 105; i++) held('p$i', i % 10)];
      server.handler = (r) async {
        final path = r.url.path;
        if (r.method == 'PUT') {
          final id = path.split('/').last;
          waiting.removeWhere((c) => c['captureId'] == id);
          return jsonResponse(held(id, 1));
        }
        if (path.endsWith('/capture')) {
          final query = r.url.queryParameters;
          if (query['status'] != 'AwaitingVerification') {
            return jsonResponse({'items': []});
          }
          final size = int.parse(query['pageSize']!);
          final page = int.parse(query['pageNumber']!);
          return jsonResponse({
            'items': waiting.skip((page - 1) * size).take(size).toList(),
            'totalPages': (waiting.length / size).ceil(),
          });
        }
        return jsonResponse(held(path.split('/').last, 2));
      };
      await start(tester);
      unawaited(
        tester.element(find.byType(NavigationBar)).push(AppRoutes.batchReview),
      );
      await tester.pumpAndSettle();

      expect(find.text('Ready (105)'), findsOneWidget);
      await tester.tap(find.byKey(const Key('verifyAll')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirmAccept')));
      await tester.pumpAndSettle();

      expect(server.requests.where((r) => r.method == 'PUT'), hasLength(105));
      expect(waiting, isEmpty);
    });

    testWidgets('a photo holds its place while sent and read', (tester) async {
      queue.unsent = [
        QueuedCapture(
          clientCaptureId: 'q',
          store: StoreRef.fromJson({
            'storeId': 's',
            'name': 'Shop',
            'city': 'Tartu',
            'countryCode': 'EE',
          }),
          observedAt: DateTime.utc(2026, 12, 14, 10),
          utcOffsetMinutes: 0,
          fields: const CaptureFields(),
        ),
      ];
      server.handler = (r) async {
        final pending = r.url.queryParameters.values.contains('Pending');
        return jsonResponse({
          'items': [
            if (pending)
              {
                ...captureJson(captureId: 'p', status: 'Pending'),
                'clientCaptureId': 'client-p',
              },
          ],
        });
      };
      await start(tester);
      unawaited(
        tester.element(find.byType(NavigationBar)).push(AppRoutes.batchReview),
      );
      // The spinners never settle.
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('Not ready yet (2)'), findsOneWidget);
      expect(find.byKey(const ValueKey('processing-q')), findsOneWidget);
      expect(find.byKey(const ValueKey('processing-client-p')), findsOneWidget);
      expect(find.textContaining('Nothing to check'), findsNothing);
    });
  });

  testWidgets('shows a trend as separate series', (tester) async {
    server.handler = (r) async {
      if (r.url.path.endsWith('/price-summary')) {
        return jsonResponse({
          'items': [
            for (final (country, currency) in [('EE', 'EUR'), ('SE', 'SEK')])
              {
                'countryCode': country,
                'currencyCode': currency,
                'unit': 'Kilogram',
                'latestObservedAt': '2026-12-14T12:00:00',
                'observationCount': 1,
                'storeCount': 1,
                'medianUnitPrice': 5.75,
                'lowestUnitPrice': 5.75,
                'highestUnitPrice': 5.75,
                'areas': <Object>[],
              },
          ],
        });
      }
      if (r.url.path.endsWith('/price-trend')) {
        return jsonResponse({
          'items': [
            for (final (country, currency) in [('EE', 'EUR'), ('SE', 'SEK')])
              {
                'month': '2026-12-01',
                'countryCode': country,
                'currencyCode': currency,
                'unit': 'Kilogram',
                'medianUnitPrice': 5.75,
                'observationCount': 1,
                'packSize': 0.5,
              },
          ],
        });
      }
      return jsonResponse({
        'items': [
          {'productId': 'p1', 'gtin': '06438207011873', 'name': 'Margarine'},
        ],
      });
    };
    await start(tester);
    await tapText(tester, 'Products');
    await tapText(tester, 'Margarine');
    expect(find.text('EE · EUR'), findsOneWidget);
    expect(find.text('SE · SEK'), findsOneWidget);
  });

  group('look up a product', () {
    Map<String, dynamic> summary({int count = 6}) => {
      'countryCode': 'EE',
      'currencyCode': 'EUR',
      'unit': 'Kilogram',
      'latestObservedAt': DateTime.now().toUtc().toIso8601String().substring(
        0,
        19,
      ),
      'observationCount': count,
      'storeCount': 3,
      'medianUnitPrice': 5.75,
      'lowestUnitPrice': 5.1,
      'highestUnitPrice': 6.4,
      'areas': [
        {
          'area': 'Harju',
          'observationCount': count,
          'storeCount': 3,
          'medianUnitPrice': 5.75,
        },
      ],
    };

    Map<String, dynamic> month(int m) => {
      'month': '2026-$m-01'.replaceAll('-1-', '-01-'),
      'countryCode': 'EE',
      'currencyCode': 'EUR',
      'unit': 'Kilogram',
      'medianUnitPrice': 5.0 + m / 10,
      'observationCount': 2,
      'packSize': 0.5,
    };

    void serve({
      required List<Map<String, dynamic>> summaries,
      int months = 2,
    }) {
      server.handler = (r) async {
        if (r.url.path.contains('/product/lookup/')) {
          return lookupResponse();
        }
        if (r.url.path.endsWith('/price-summary')) {
          return jsonResponse({'items': summaries});
        }
        if (r.url.path.endsWith('/price-trend')) {
          return jsonResponse({
            'items': [for (var m = 10; m < 10 + months; m++) month(m)],
          });
        }
        return jsonResponse({'items': <Object>[]});
      };
    }

    Future<void> scan(WidgetTester tester) async {
      camera.codes['Scan a product'] = '6438207011873';
      await start(tester);
      await tapText(tester, 'Products');
      final button = find.byKey(const Key('scanProduct'));
      expect(find.byTooltip('Scan a product'), findsOneWidget);
      expect(tester.getSize(button).height, greaterThanOrEqualTo(48));
      expect(find.byType(FloatingActionButton), findsNothing);
      await tester.tap(button);
      await tester.pumpAndSettle();
    }

    testWidgets('a scanned product shows its price, regions and chart', (
      tester,
    ) async {
      catalog.add(Product.fromJson(margarineJson));
      serve(summaries: [summary()]);
      await scan(tester);

      expect(camera.scans, contains('Scan a product'));
      expect(find.text('5.75 EUR per kg'), findsOneWidget);
      expect(find.text('Harju'), findsOneWidget);
      expect(find.byType(PriceChart), findsOneWidget);
      expect(find.textContaining('Only'), findsNothing);
    });

    testWidgets('little data is said to be little', (tester) async {
      catalog.add(Product.fromJson(margarineJson));
      serve(summaries: [summary(count: 1)], months: 1);
      await scan(tester);

      expect(
        find.text('Only one price so far, so it may not be typical.'),
        findsOneWidget,
      );
      expect(
        find.textContaining('needs prices from two different'),
        findsOneWidget,
      );
      expect(find.byType(PriceChart), findsNothing);
    });

    testWidgets('a product with no prices says how to add one', (tester) async {
      catalog.add(Product.fromJson(margarineJson));
      serve(summaries: []);
      await scan(tester);

      expect(find.textContaining('No prices recorded'), findsOneWidget);
    });
    testWidgets('an unknown barcode says no one has recorded it', (
      tester,
    ) async {
      serve(summaries: []);
      await scan(tester);

      expect(
        find.textContaining('No one has recorded this product'),
        findsOneWidget,
      );
    });
  });

  testWidgets('pulling down on Products reads the same search again', (
    tester,
  ) async {
    var name = 'Old name';
    server.handler = (r) async => r.url.path.endsWith('/product')
        ? jsonResponse({
            'items': [
              {...margarineJson, 'name': name},
            ],
          })
        : jsonResponse({'items': <Object>[]});
    await start(tester);
    await tapText(tester, 'Products');
    await tester.enterText(find.byType(TextField), 'mar');
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Old name'), findsOneWidget);

    name = 'New name';
    final before = server.requests.length;
    await tester.fling(find.text('Old name'), const Offset(0, 900), 2000);
    await tester.pumpAndSettle();

    expect(find.text('New name'), findsOneWidget);
    expect(find.text('Old name'), findsNothing);
    final reload = server.requests
        .skip(before)
        .singleWhere((r) => r.url.path.endsWith('/v1/product'));
    expect(reload.url.queryParameters['search'], 'mar');
    expect(reload.url.queryParameters['pageNumber'], '1');
  });

  testWidgets('products refreshes the list by pulling down', (tester) async {
    var failing = false;
    server.handler = (r) async {
      if (r.url.path.endsWith('/catalog/product')) {
        if (failing) return jsonResponse({'title': 'Server down'}, 503);
        return jsonResponse({
          'items': [margarineJson],
          'cursor': 'c1',
          'hasMore': false,
        });
      }
      return jsonResponse({'items': <Object>[]});
    };
    await start(tester);
    expect(catalog.products, hasLength(1));
    await tapText(tester, 'Products');
    // Nothing to say about an up-to-date list.
    expect(find.textContaining('Updated '), findsNothing);

    failing = true;
    // Pulling the list down is the one way to refresh by hand, short as it is.
    await tester.fling(find.byType(ListView).last, const Offset(0, 500), 1000);
    await tester.pumpAndSettle();
    expect(
      find.text('Could not update the product list. Server down'),
      findsOneWidget,
    );
    expect(catalog.productCursorValue, 'c1');
  });

  Future<List<Map<String, dynamic>>> openDrink(
    WidgetTester tester, {
    num? deposit,
    String? productBarcode,
  }) async {
    final sent = <Map<String, dynamic>>[];
    final held = {
      ...captureJson(status: 'AwaitingVerification'),
      'scannedBarcode': '5000112683059',
      'productBarcode': productBarcode,
      'price': 1.35,
      'depositAmount': deposit,
      'name': 'Sprite',
      'unitPriceLabel': null,
      'reviewReasons': <String>[],
    };
    server.handler = (r) async {
      if (r.method == 'PUT') {
        sent.add(jsonDecode(r.body) as Map<String, dynamic>);
        return jsonResponse(held);
      }
      if (r.url.pathSegments.last != 'capture') return jsonResponse(held);
      return jsonResponse({
        'items': [if (sent.isEmpty) held],
      });
    };
    await start(tester);
    await openHistory(tester);
    await tester.tap(find.text('Verify').first);
    await tester.pumpAndSettle();
    return sent;
  }

  testWidgets('Verify shows the deposit and what is paid at the till', (
    tester,
  ) async {
    final sent = await openDrink(tester, deposit: 0.1);

    expect(find.text('At the checkout: 1.45 EUR'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('deposit')), '');
    await tester.tap(find.byKey(const Key('verify')));
    await tester.pumpAndSettle();

    expect(sent.single['depositAmount'], 0);
    expect(sent.single['price'], 1.35);
  });

  testWidgets('Verify offers to add a deposit that was not read', (
    tester,
  ) async {
    final sent = await openDrink(tester);

    expect(find.byKey(const Key('deposit')), findsNothing);
    await tapText(tester, 'Add deposit');
    await tester.enterText(find.byKey(const Key('deposit')), '0,10');
    await tester.tap(find.byKey(const Key('verify')));
    await tester.pumpAndSettle();

    expect(sent.single['depositAmount'], 0.1);
  });

  for (final (choice, code) in [
    ('Use the tag\'s code', '5000112683059'),
    ('Use the product\'s code', '5000112694895'),
  ]) {
    testWidgets('differing barcodes block Verify until chosen: $choice', (
      tester,
    ) async {
      final sent = await openDrink(tester, productBarcode: '5000112694895');

      expect(
        find.text(
          'The barcodes on the tag and on the product are different. '
          'Which is right?',
        ),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('verify')));
      await tester.pumpAndSettle();
      expect(sent, isEmpty);

      await tapText(tester, choice);
      expect(find.byKey(const Key('barcodeChoice')), findsNothing);
      await tester.tap(find.byKey(const Key('verify')));
      await tester.pumpAndSettle();

      expect(sent.single['productBarcode'], code);
      expect(sent.single['scannedBarcode'], '5000112683059');
    });
  }

  testWidgets('a store whose tags carry the product barcode has the icon', (
    tester,
  ) async {
    nearby = [
      {...storeJson, 'name': 'Rimi', 'tagBarcodeIsProductCode': true},
      {...storeJson, 'storeId': 's-no', 'tagBarcodeIsProductCode': false},
      {...storeJson, 'storeId': 's-unknown', 'name': 'Coop'},
    ];
    await start(tester);

    final icon = find.byType(BarcodeIcon);
    expect(icon, findsOneWidget);
    expect(
      find.descendant(
        of: find.widgetWithText(ListTile, 'Rimi'),
        matching: icon,
      ),
      findsOneWidget,
    );
    expect(
      find.byTooltip('Price tags show the product barcode'),
      findsOneWidget,
    );
  });

  for (final (verified, code) in [
    (true, '4740489001544'),
    (true, '2012345678903'),
    (false, '4740489001544'),
  ]) {
    testWidgets('after a tag photo at a store verified=$verified with $code, '
        'nothing more is asked', (tester) async {
      nearby = [
        {...storeJson, 'tagBarcodeIsProductCode': verified},
      ];
      reader.scan = LabelScan(shelfCode: code);
      await start(tester);
      await openCamera(tester);
      await tester.tap(find.byKey(const Key('shutter')));
      await tester.pumpAndSettle();

      expect(camera.scans, isEmpty);
    });
  }

  for (final (verified, source) in [
    (true, 'From the price tag'),
    (false, 'Scanned from the product'),
  ]) {
    testWidgets('Verify says where the code came from: $source', (
      tester,
    ) async {
      final held = {
        ...captureJson(status: 'AwaitingVerification'),
        'productGtin': '04740489001544',
        'tagBarcodeIsProductCode': verified,
        'name': 'Eggs',
        'reviewReasons': <String>[],
      };
      server.handler = (r) async => r.url.pathSegments.last == 'capture'
          ? jsonResponse({
              'items': [held],
            })
          : jsonResponse(held);
      await start(tester);
      await openHistory(tester);
      await tester.tap(find.text('Verify').first);
      await tester.pumpAndSettle();

      expect(find.text(source), findsOneWidget);
    });
  }

  group('accept all on the list', () {
    Map<String, dynamic> item(String id, {bool trusted = false}) => {
      ...captureJson(captureId: id, status: 'AwaitingVerification'),
      'clientCaptureId': 'client-$id',
      'name': 'Item $id',
      'reviewReasons': <String>[],
      // A machine translation is always marked, and is no reason to stop.
      'fieldChecks': {'nameEn': 'check'},
      'tagBarcodeIsProductCode': trusted,
      'productGtin': trusted ? '04740489001544' : null,
    };

    Future<List<http.Request>> open(
      WidgetTester tester,
      List<Map<String, dynamic>> waiting, {
      String? refuse,
    }) async {
      server.handler = (r) async {
        final id = r.url.pathSegments.last;
        if (r.method == 'PUT') {
          if (id == refuse) {
            return jsonResponse({'errorMessage': 'Already recorded.'}, 409);
          }
          waiting.removeWhere((c) => c['captureId'] == id);
          return jsonResponse(item(id));
        }
        return jsonResponse({'items': waiting});
      };
      await start(tester);
      await openHistory(tester);
      await tester.tap(find.byKey(const Key('acceptAll')));
      await tester.pumpAndSettle();
      return server.requests;
    }

    testWidgets('can be cancelled', (tester) async {
      final requests = await open(tester, [item('a'), item('b')]);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(requests.where((r) => r.method == 'PUT'), isEmpty);
    });

    testWidgets('does not send a trusted tag code as one from the package', (
      tester,
    ) async {
      final requests = await open(tester, [
        item('a', trusted: true),
        item('b', trusted: true),
      ]);
      await tester.tap(find.byKey(const Key('confirmAccept')));
      await tester.pumpAndSettle();

      for (final put in requests.where((r) => r.method == 'PUT')) {
        final body = jsonDecode(put.body) as Map<String, dynamic>;
        expect(body['scannedBarcode'], '4740489001544');
        expect(body['productBarcode'], isNull);
      }
      expect(find.text('Accepted 2'), findsOneWidget);
    });

    testWidgets('names the one the server refused', (tester) async {
      await open(tester, [item('a'), item('b')], refuse: 'b');
      await tester.tap(find.byKey(const Key('confirmAccept')));
      await tester.pumpAndSettle();

      expect(find.text('Accepted 1, 1 failed'), findsOneWidget);
      expect(find.textContaining('Item b: Already recorded.'), findsOneWidget);
    });
  });

  group('use shelf code', () {
    Future<List<Map<String, dynamic>>> openVerify(
      WidgetTester tester, {
      required String shelf,
      String? product,
    }) async {
      final held = {
        ...captureJson(status: 'AwaitingVerification'),
        'scannedBarcode': shelf,
        'productBarcode': product,
        'name': 'Eggs',
        'reviewReasons': <String>[],
      };
      final sent = <Map<String, dynamic>>[];
      server.handler = (r) async {
        if (r.method == 'PUT') {
          sent.add(jsonDecode(r.body) as Map<String, dynamic>);
        }
        return r.url.pathSegments.last == 'capture'
            ? jsonResponse({
                'items': [held],
              })
            : jsonResponse(held);
      };
      await start(tester);
      await openHistory(tester);
      await tester.tap(find.text('Verify').first);
      await tester.pumpAndSettle();
      return sent;
    }

    testWidgets('copies the code, which is then verified', (tester) async {
      final sent = await openVerify(tester, shelf: '4740489001544');
      final link = find.byKey(const Key('useShelfCode'));
      expect(find.text('Same as on the tag: 4740489001544'), findsOneWidget);
      await tester.ensureVisible(link);
      expect(tester.getSize(link).height, greaterThanOrEqualTo(48));

      await tester.tap(link);
      await tester.pump();

      expect(link, findsNothing);
      expect(find.text('Copied from the price tag'), findsOneWidget);
      await tester.tap(find.byKey(const Key('verify')));
      await tester.pumpAndSettle();
      expect(sent.single['productBarcode'], '4740489001544');
    });

    for (final (why, shelf, product) in [
      ('the shop\'s own number', '2012345678903', null),
      ('a wrong check digit', '4740489001545', null),
      ('a product code already there', '4740489001544', '4740489001544'),
    ]) {
      testWidgets('is not offered for $why', (tester) async {
        await openVerify(tester, shelf: shelf, product: product);

        expect(find.byKey(const Key('useShelfCode')), findsNothing);
      });
    }
  });

  group('a trusted tag code on Verify', () {
    const tag = '5000112694765';

    Future<List<Map<String, dynamic>>> openVerify(
      WidgetTester tester, {
      String? scanned = tag,
    }) async {
      final held = {
        ...captureJson(status: 'AwaitingVerification'),
        'scannedBarcode': scanned,
        'productBarcode': null,
        'productGtin': scanned == tag ? '0$tag' : null,
        'tagBarcodeIsProductCode': true,
        'name': 'Cola',
        'price': 1.5,
        'currencyCode': 'EUR',
        'reviewReasons': <String>[],
      };
      final sent = <Map<String, dynamic>>[];
      server.handler = (r) async {
        if (r.method == 'PUT') {
          sent.add(jsonDecode(r.body) as Map<String, dynamic>);
        }
        return r.url.pathSegments.last == 'capture'
            ? jsonResponse({
                'items': [held],
              })
            : jsonResponse(held);
      };
      await start(tester);
      await openHistory(tester);
      await tester.tap(find.text('Verify').first);
      await tester.pumpAndSettle();
      return sent;
    }

    String field(WidgetTester tester, String key) =>
        tester.widget<TextFormField>(find.byKey(Key(key))).controller!.text;

    Future<void> verify(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('verify')));
      await tester.pumpAndSettle();
    }

    testWidgets('fills the product barcode, and is not sent as one read from '
        'the package', (tester) async {
      final sent = await openVerify(tester);

      expect(field(tester, 'productBarcode'), tag);
      expect(find.text('From the price tag'), findsOneWidget);
      await verify(tester);

      expect(sent.single['scannedBarcode'], tag);
      expect(sent.single['productBarcode'], isNull);
    });

    testWidgets('gives way to a corrected shelf code', (tester) async {
      await openVerify(tester);

      await tester.enterText(find.byKey(const Key('barcode')), '4740489001544');
      await tester.pump();

      expect(field(tester, 'productBarcode'), '4740489001544');
    });

    testWidgets('can be typed over, and what was typed is sent', (
      tester,
    ) async {
      final sent = await openVerify(tester);

      await tester.enterText(
        find.byKey(const Key('productBarcode')),
        '4740489001544',
      );
      await tester.pump();
      // Two real codes that differ wait for a choice.
      await tester.tap(find.text("Use the product's code"));
      await tester.pump();
      await verify(tester);

      expect(sent.single['productBarcode'], '4740489001544');
    });

    for (final (code, why) in [
      (null, 'No barcode number was read from the tag.'),
      ('2012345678903', 'is the shop’s own'),
      ('5000112694760', 'is not a complete barcode'),
    ]) {
      testWidgets('that cannot be used says why: $why', (tester) async {
        await openVerify(tester, scanned: code);

        expect(field(tester, 'productBarcode'), isEmpty);
        expect(
          tester.widget<Text>(find.byKey(const Key('noProductCode'))).data,
          contains(why),
        );
      });
    }
  });

  group('choosing from the gallery', () {
    PickedPhoto picked({DateTime? takenAt, int? offset}) => PickedPhoto(
      File('${Directory.systemTemp.createTempSync('up').path}/a.jpg')
        ..writeAsBytesSync([1]),
      takenAt: takenAt,
      utcOffsetMinutes: offset,
    );

    Future<void> choose(WidgetTester tester) async {
      await prefs.setAllowUploads(true);
      await start(tester);
      await tapText(tester, 'Selver');
      await tester.tap(find.byKey(const Key('gallery')));
      await tester.pumpAndSettle();
    }

    testWidgets('a picked image is counted and keeps its own time', (
      tester,
    ) async {
      final takenAt = DateTime.utc(2026, 12, 12, 12, 5);
      camera.gallery = [picked(takenAt: takenAt, offset: 120)];
      reader.scan = LabelScan(shelfCode: '4740489001544');
      await choose(tester);

      expect(find.text('1 photo'), findsOneWidget);
      final saved = queue.queuedNow.values.single;
      expect((saved.observedAt, saved.utcOffsetMinutes), (takenAt, 120));
      expect(saved.fields.uploadMode, 'upload');
    });

    testWidgets('Done after a picked image opens the review', (tester) async {
      camera.gallery = [
        picked(takenAt: DateTime.utc(2026, 12, 12), offset: 120),
      ];
      reader.scan = LabelScan(shelfCode: '4740489001544');
      await choose(tester);

      await tester.tap(find.byKey(const Key('batchDone')));
      await tester.pumpAndSettle();

      expect(find.text('Check prices'), findsOneWidget);
      expect(queue.heldNow, isEmpty);
    });

    testWidgets('a cancelled pick adds nothing', (tester) async {
      await choose(tester);

      expect(camera.picks, 1);
      expect(find.text('0 photos'), findsOneWidget);
    });

    testWidgets('a file that is no picture says so', (tester) async {
      camera.gallery = [null];
      await choose(tester);

      expect(
        find.text('That file could not be read as a picture.'),
        findsOneWidget,
      );
    });
  });

  /// A capture the server could not price, opened on Verify.
  Future<void> openUnpriced(WidgetTester tester) async {
    final held = {
      ...captureJson(status: 'NeedsReview'),
      'price': null,
      'currencyCode': null,
      'storeCountryCode': 'EE',
      'productGtin': '04740489001544',
      'name': 'Eggs',
      'nameEn': 'Eggs',
      'nameEnIsMachine': true,
      'reviewReasons': ['No price was entered or read from the label.'],
    };
    server.handler = (r) async => r.url.pathSegments.last == 'capture'
        ? jsonResponse({
            'items': [held],
          })
        : jsonResponse(held);
    await start(tester);
    await openHistory(tester);
    await tester.tap(find.text('Verify').first);
    await tester.pumpAndSettle();
  }

  testWidgets('Verify will not accept a capture with no price', (tester) async {
    await openUnpriced(tester);

    // Suggested from the store's country.
    expect(find.widgetWithText(TextFormField, 'EUR'), findsOneWidget);
    await tapText(tester, 'Verify');
    expect(server.requests.where((r) => r.method == 'PUT'), isEmpty);
    expect(find.text('Verify price'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('price')), '1,35');
    await tapText(tester, 'Verify');
    final put = server.requests.singleWhere((r) => r.method == 'PUT');
    expect(put.body, contains('"price":1.35'));
    expect(put.body, contains('"currencyCode":"EUR"'));
  });

  testWidgets('an English label has one name box, and it sets both names', (
    tester,
  ) async {
    final held = {
      ...captureJson(status: 'NeedsReview'),
      'productGtin': '04740489001544',
      'name': 'Dark chocolate',
      'nameEn': 'Dark chocolate',
      'nameEnIsMachine': true,
      'nameLanguage': 'en',
      'fieldChecks': {'nameEn': 'check'},
    };
    server.handler = (r) async => r.url.pathSegments.last == 'capture'
        ? jsonResponse({
            'items': [held],
          })
        : jsonResponse(held);
    await start(tester);
    await openHistory(tester);
    await tester.tap(find.text('Verify').first);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('nameEn')), findsNothing);
    expect(find.byKey(const Key('toCheck')), findsNothing);
    expect(
      tester.getSize(find.byKey(const Key('name'))).width,
      tester.getSize(find.byKey(const Key('barcode'))).width,
    );

    await tester.enterText(
      find.byKey(const Key('name')),
      'Dark chocolate pear',
    );
    await tapText(tester, 'Verify');
    final put = server.requests.singleWhere((r) => r.method == 'PUT');
    expect(put.body, contains('"nameEn":"Dark chocolate pear"'));
  });

  testWidgets('the name box on Verify grows to show the whole name', (
    tester,
  ) async {
    await openUnpriced(tester);
    final field = find.byKey(const Key('name'));
    final short = tester.getSize(field).height;

    await tester.enterText(field, List.filled(12, 'chocolate').join(' '));
    await tester.pumpAndSettle();

    final scroll = tester.state<ScrollableState>(
      find.descendant(of: field, matching: find.byType(Scrollable)),
    );
    expect(tester.getSize(field).height, greaterThan(short));
    // Nothing is left to scroll to inside the box.
    expect(scroll.position.maxScrollExtent, 0);
  });

  testWidgets('a long server build is laid out across a narrow phone', (
    tester,
  ) async {
    const build = '1.0.0-preview.12+b16be18, built 2026-12-16 08:56 UTC';
    final others = server.handler;
    server.handler = (r) async => r.url.pathSegments.last == 'version'
        ? jsonResponse({'build': build})
        : others(r);
    await start(tester);
    tester.view.physicalSize = const Size(720, 4000);
    await tester.pumpAndSettle();
    await tapText(tester, 'Profile');
    await openAdvanced(tester);

    final value = find.byKey(const Key('serverBuild'));
    expect(tester.widget<Text>(value).data, 'b16be18 · 16 Dec 08:56 UTC');
    final size = tester.getSize(value);
    expect(size.width, greaterThan(size.height * 4));
    // A test run has no APP_BUILD unless one is passed to it.
    expect(
      tester.widget<Text>(find.byKey(const Key('appBuild'))).data,
      appBuild.isEmpty ? 'unknown' : shortBuild(appBuild),
    );
  });

  testWidgets('a capture sends every decoded barcode', (tester) async {
    reader.scan = const LabelScan(
      shelfCode: '4740489001544',
      detected: [DetectedCode('4740489001544', 'ean13')],
    );
    await start(tester);
    await openCamera(tester);
    await tester.tap(find.byKey(const Key('shutter')));
    await tester.pumpAndSettle();

    expect(
      queue.saved.single.$2.detectedBarcodes,
      contains('"value":"4740489001544"'),
    );
  });

  /// A capture whose tag and can carried the same code.
  Map<String, dynamic> matched() => {
    ...captureJson(),
    'scannedBarcode': '5000112694765',
    'productBarcode': '5000112694765',
    'tagBarcodeSource': 'Decoded',
    'productBarcodeSource': 'PrintedDigits',
    'barcodesMatch': true,
    'tagBarcodeEvidence':
        'Rimi: tag barcode matched the product (3 of 5 needed).',
  };

  Future<void> openMatched(WidgetTester tester) async {
    server.handler = (r) async => r.url.pathSegments.last == 'capture'
        ? jsonResponse({
            'items': [matched()],
          })
        : jsonResponse(matched());
    await start(tester);
    await openHistory(tester);
    await tester.tap(find.text('Verify').first);
    await tester.pumpAndSettle();
  }

  testWidgets('Verify says where each barcode came from and that they match', (
    tester,
  ) async {
    await openMatched(tester);
    await tester.ensureVisible(find.byKey(const Key('barcodesMatch')));

    expect(find.textContaining('Read from the photo'), findsOneWidget);
    expect(find.textContaining('Read from the printed digits'), findsOneWidget);
    expect(find.byKey(const Key('barcodesMatch')), findsOneWidget);
    // What the server has learnt about the chain is not the shopper's concern.
    expect(find.textContaining('3 of 5 needed'), findsNothing);
    expect(find.byKey(const Key('codeSource')), findsNothing);

    // Once changed, neither note speaks for the new value.
    await tester.enterText(
      find.byKey(const Key('productBarcode')),
      '4006381333931',
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('barcodesMatch')), findsNothing);
    expect(find.textContaining('Read from the printed digits'), findsNothing);
  });
}
