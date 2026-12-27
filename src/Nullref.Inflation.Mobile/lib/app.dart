import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'features/code_lookup/service/code_lookup_service.dart';
import 'models/queued_capture.dart';
import 'routing/app_router.dart';
import 'screens/update_screen.dart';
import 'services/update_gate.dart';
import 'services/background_uploads.dart';
import 'services/camera_service.dart';
import 'services/device_prefs.dart';
import 'services/capture_queue.dart';
import 'services/catalog_sync.dart';
import 'services/connection_monitor.dart';
import 'services/inflation_api.dart';
import 'services/label_reader.dart';
import 'services/location_service.dart';
import 'services/message_inbox.dart';
import 'services/product_lookup.dart';
import 'services/product_catalog.dart';
import 'services/store_cache.dart';
import 'services/theme_settings.dart';
import 'services/waiting_captures.dart';
import 'l10n/l10n.dart';
import 'services/auto_saved.dart';
import 'services/chosen_store.dart';
import 'services/language_settings.dart';
import 'theme/app_theme.dart';
import 'widgets/language_prompt.dart';
import 'widgets/offline_banner.dart';
import 'widgets/splash_overlay.dart';

/// Wires the services to the screens and keeps the queue moving while the app
/// is open: on start, on return to the app and on a timer. The product catalog
/// is synced on start and on a return to the app once it is stale.
class InflationApp extends StatefulWidget {
  const InflationApp({
    super.key,
    required this.api,
    required this.queue,
    required this.location,
    required this.camera,
    required this.storeCache,
    required this.catalog,
    required this.labelReader,
    required this.themeSettings,
    required this.prefs,
    this.language,
    this.codeLookup,
    this.splash = Duration.zero,
    this.background = const NoBackgroundUploads(),
  });

  final InflationApi api;
  final CaptureQueue queue;
  final LocationService location;
  final CameraService camera;
  final StoreCache storeCache;
  final ProductCatalog catalog;
  final LabelReader labelReader;
  final ThemeSettings themeSettings;
  final DevicePrefs prefs;

  /// English, kept in memory only, when none is given.
  final LanguageSettings? language;

  /// None in tests that have no use for it.
  final CodeLookupService? codeLookup;

  /// Keeps the app running while captures wait to be sent.
  final BackgroundUploads background;

  /// How long the splash is held from the first frame; none when zero.
  final Duration splash;

  @override
  State<InflationApp> createState() => _InflationAppState();
}

class _InflationAppState extends State<InflationApp>
    with WidgetsBindingObserver {
  static const Duration _retryEvery = Duration(seconds: 30);

  late final GoRouter _router = buildRouter();
  late final LanguageSettings _language = widget.language ?? LanguageSettings();
  late final CatalogSync _catalogSync = CatalogSync(
    api: widget.api,
    catalog: widget.catalog,
    onSynced: widget.codeLookup?.sendPending,
  );
  late final WaitingCaptures _waiting = WaitingCaptures(
    widget.api,
    queue: widget.queue,
  );
  late final AutoSaved _autoSaved = AutoSaved(widget.api, widget.queue);
  late final ProductLookup _lookup = ProductLookup(
    catalog: widget.catalog,
    api: widget.api,
  );
  late final UpdateGate _gate = UpdateGate(widget.api);
  late final MessageInbox _inbox = MessageInbox(widget.api);
  late final ConnectionMonitor _connection = ConnectionMonitor(widget.api);
  Timer? _timer;

  /// The catalog is read again once a day while the app stays open.
  Timer? _daily;
  Timer? _checks;

  @override
  void initState() {
    super.initState();
    // The table outlives any one app: take this one's language.
    l10n = lookupAppLocalizations(_language.locale);
    _language.addListener(_rebuildAll);
    WidgetsBinding.instance.addObserver(this);
    _gate.addListener(_afterCheck);
    widget.queue.addListener(_tellBackground);
    _tellBackground();
    // Before the first call, so that a failed one is heard.
    _connection.addListener(_afterConnection);
    widget.api.onUnreachable = () => unawaited(_connection.check());
    // Not waited for: a slow network must not hold up the start.
    unawaited(_gate.check());
    // Replies are looked for now and once an hour, never on return to the app.
    _inbox.start();
    _startChecking();
    _startRetrying();
    _flush(ignoreBackoff: true);
    unawaited(_catalogSync.sync());
    _daily = Timer.periodic(
      const Duration(days: 1),
      (_) => unawaited(_catalogSync.sync()),
    );
  }

  bool _wasRequired = false;

  /// Captures still to send; one the server refused waits for the person.
  int get _toSend =>
      widget.queue.items.where((x) => x.state == QueueState.waiting).length;

  int _told = -1;

  void _tellBackground() {
    final count = _toSend;
    if (count == _told) return;
    _told = count;
    unawaited(widget.background.pending(count));
  }

  void _afterCheck() {
    // What waited while the build was refused goes now.
    if (_wasRequired && !_gate.required) _flush(ignoreBackoff: true);
    _wasRequired = _gate.required;
  }

  bool _wasOffline = false;

  void _afterConnection() {
    // What could not be fetched or sent goes now.
    if (_wasOffline && !_connection.offline) {
      _flush(ignoreBackoff: true);
      unawaited(_gate.check());
      unawaited(_catalogSync.sync());
    }
    _wasOffline = _connection.offline;
  }

  void _startChecking() => _checks ??= Timer.periodic(
    UpdateGate.every,
    (_) => unawaited(_gate.check()),
  );

  void _startRetrying() =>
      _timer ??= Timer.periodic(_retryEvery, (_) => _flush());

  void _flush({bool ignoreBackoff = false}) {
    if (_gate.required) return;
    unawaited(widget.queue.flush(ignoreBackoff: ignoreBackoff));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // With captures waiting, the background service keeps the app running and
    // the retry timer goes on; with none, nothing is sent while out of sight.
    if (state == AppLifecycleState.paused) {
      if (_toSend > 0) return;
      _timer?.cancel();
      _timer = null;
      _checks?.cancel();
      _checks = null;
      _connection.pause();
      return;
    }
    if (state != AppLifecycleState.resumed) return;
    _connection.resume();
    unawaited(_gate.checkIfStale());
    _startChecking();
    _startRetrying();
    _flush(ignoreBackoff: true);
    unawaited(_catalogSync.syncIfStale());
  }

  /// Some words are looked up outside any widget, so a new language redraws
  /// everything, not only what listens to [Localizations].
  void _rebuildAll() {
    void visit(Element element) {
      element.markNeedsBuild();
      element.visitChildren(visit);
    }

    (context as Element).visitChildren(visit);
  }

  @override
  void dispose() {
    _language.removeListener(_rebuildAll);
    WidgetsBinding.instance.removeObserver(this);
    widget.queue.removeListener(_tellBackground);
    _timer?.cancel();
    _checks?.cancel();
    _daily?.cancel();
    _gate.dispose();
    _inbox.dispose();
    widget.api.onUnreachable = null;
    _connection.dispose();
    _router.dispose();
    _catalogSync.dispose();
    _waiting.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      Provider<InflationApi>.value(value: widget.api),
      Provider<CodeLookupService?>.value(value: widget.codeLookup),
      Provider<LocationService>.value(value: widget.location),
      Provider<CameraService>.value(value: widget.camera),
      Provider<StoreCache>.value(value: widget.storeCache),
      Provider<ProductCatalog>.value(value: widget.catalog),
      Provider<LabelReader>.value(value: widget.labelReader),
      ChangeNotifierProvider<CatalogSync>.value(value: _catalogSync),
      ChangeNotifierProvider<CaptureQueue>.value(value: widget.queue),
      ChangeNotifierProvider<WaitingCaptures>.value(value: _waiting),
      ChangeNotifierProvider<DevicePrefs>.value(value: widget.prefs),
      ChangeNotifierProvider<ThemeSettings>.value(value: widget.themeSettings),
      ChangeNotifierProvider<LanguageSettings>.value(value: _language),
      ChangeNotifierProvider<ChosenStore>(create: (_) => ChosenStore()),
      ChangeNotifierProvider<AutoSaved>.value(value: _autoSaved),
      Provider<ProductLookup>.value(value: _lookup),
      ChangeNotifierProvider<UpdateGate>.value(value: _gate),
      ChangeNotifierProvider<MessageInbox>.value(value: _inbox),
    ],
    child: ListenableBuilder(
      listenable: Listenable.merge([widget.themeSettings, _language]),
      builder: (context, _) => MaterialApp.router(
        title: 'Price Scout',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: widget.themeSettings.mode,
        locale: _language.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: [
          for (final locale in AppLocalizations.supportedLocales)
            LanguageSettings.localeFor(locale.languageCode),
        ],
        routerConfig: _router,
        builder: (context, child) => SplashOverlay(
          hold: widget.splash,
          child: LanguagePrompt(
            settings: _language,
            child: OfflineBanner(
              monitor: _connection,
              queue: widget.queue,
              child: UpdateOverlay(gate: _gate, child: child!),
            ),
          ),
        ),
      ),
    ),
  );
}
