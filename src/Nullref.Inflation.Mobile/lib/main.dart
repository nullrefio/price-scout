import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'config.dart';
import 'features/code_lookup/fetch/retail_page_fetcher.dart';
import 'features/code_lookup/service/code_lookup_service.dart';
import 'services/background_uploads.dart';
import 'services/api_client.dart';
import 'services/camera_service.dart';
import 'services/capture_queue.dart';
import 'services/device_prefs.dart';
import 'services/identity_store.dart';
import 'services/inflation_api.dart';
import 'services/language_settings.dart';
import 'services/label_reader.dart';
import 'services/location_service.dart';
import 'services/product_catalog.dart';
import 'services/server_choice.dart';
import 'services/store_cache.dart';
import 'services/theme_settings.dart';
import 'widgets/splash_overlay.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final Directory support = await getApplicationSupportDirectory();

  // Read before the first frame so a chosen theme does not flash the other.
  final themeSettings = ThemeSettings(File('${support.path}/theme.txt'));
  await themeSettings.load();
  final language = LanguageSettings(File('${support.path}/language.txt'));
  await language.load();

  if (!kDebugMode) {
    // A release build has one server and no switch.
    runApp(
      await _buildApp(
        directory: support,
        address: productionApiUrl,
        identityKey: IdentityStore.storageKey,
        themeSettings: themeSettings,
        language: language,
      ),
    );
    return;
  }

  final choice = ServerChoice(
    File('${support.path}/server.txt'),
    addresses: {Server.local: localApiUrl, Server.production: productionApiUrl},
  );
  await choice.load();
  runApp(
    _DebugRoot(
      choice: choice,
      support: support,
      themeSettings: themeSettings,
      language: language,
    ),
  );
}

/// The app wired to one server. Everything it stores is under [directory] and
/// [identityKey], so servers never share an account, a queue or a catalog.
Future<Widget> _buildApp({
  required Directory directory,
  required String address,
  required String identityKey,
  required ThemeSettings themeSettings,
  required LanguageSettings language,
}) async {
  await directory.create(recursive: true);
  final apiRoot = apiRootFrom(address);
  final client = ApiClient(
    apiRoot: apiRoot,
    identities: IdentityStore(FlutterSecureStore(), key: identityKey),
    configurationProblem: apiBaseUrlProblem(
      apiRoot,
      allowCleartext: kDebugMode,
    ),
  );
  final api = InflationApi(client);
  final queue = CaptureQueue(
    directory: Directory('${directory.path}/queue'),
    api: api,
  );
  await queue.load();
  final prefs = DevicePrefs(
    File('${directory.path}/prefs.json'),
    region: PlatformDispatcher.instance.locale.countryCode,
  );
  await prefs.load();

  // Registers the device on first launch. With no network the first call that
  // needs a token signs in instead.
  unawaited(client.ensureSignedIn().catchError((Object _) {}));

  final catalog = SqliteProductCatalog('${directory.path}/catalog.db');

  return InflationApp(
    key: ValueKey(address),
    api: api,
    queue: queue,
    location: DeviceLocationService(),
    camera: DeviceCameraService(),
    storeCache: StoreCache(File('${directory.path}/stores.json')),
    catalog: catalog,
    codeLookup: CodeLookupService(
      api: api,
      cache: catalog,
      fetcher: HttpRetailPageFetcher(),
      readText: (photo) async => [
        for (final line in await DeviceLabelReader.recognizeText(photo))
          line.text,
      ],
    ),
    labelReader: DeviceLabelReader(),
    themeSettings: themeSettings,
    prefs: prefs,
    language: language,
    splash: kMinSplashDuration,
    background: ForegroundServiceUploads(),
  );
}

/// Debug builds only: rebuilds the app when the server is switched. Each
/// server's app is built once and reused, so two queues never work on the same
/// files.
class _DebugRoot extends StatefulWidget {
  const _DebugRoot({
    required this.choice,
    required this.support,
    required this.themeSettings,
    required this.language,
  });

  final ServerChoice choice;
  final Directory support;
  final ThemeSettings themeSettings;
  final LanguageSettings language;

  @override
  State<_DebugRoot> createState() => _DebugRootState();
}

class _DebugRootState extends State<_DebugRoot> {
  final Map<Server, Future<Widget>> _apps = {};

  Future<Widget> _app(Server server) => _apps[server] ??= _buildApp(
    // The local server keeps the places a debug build has always used.
    directory: server == Server.local
        ? widget.support
        : Directory('${widget.support.path}/${server.name}'),
    address: widget.choice.addresses[server]!,
    identityKey: server == Server.local
        ? IdentityStore.storageKey
        : '${IdentityStore.storageKey}.${server.name}',
    themeSettings: widget.themeSettings,
    language: widget.language,
  );

  @override
  Widget build(BuildContext context) =>
      ChangeNotifierProvider<ServerChoice?>.value(
        value: widget.choice,
        child: ListenableBuilder(
          listenable: widget.choice,
          builder: (context, _) {
            final server = widget.choice.current;
            return FutureBuilder<Widget>(
              key: ValueKey(server),
              future: _app(server),
              builder: (context, snapshot) =>
                  snapshot.data ?? const SizedBox.shrink(),
            );
          },
        ),
      );
}
