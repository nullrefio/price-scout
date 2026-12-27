import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/queued_capture.dart';
import '../routing/app_router.dart';
import '../models/store.dart';
import '../services/inflation_api.dart';
import '../services/location_service.dart';
import '../services/store_cache.dart';
import '../services/capture_queue.dart';
import '../services/chosen_store.dart';
import '../services/device_prefs.dart';
import '../services/waiting_captures.dart';
import '../theme/app_theme.dart';
import '../widgets/step_strip.dart';
import '../widgets/store_offer.dart';
import '../widgets/store_picker.dart';

/// The first tab: choose the store, take photos, check the prices.
class CaptureScreen extends StatefulWidget {
  const CaptureScreen({super.key});

  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  /// Whether this tab was the one in front when last built.
  bool _inFront = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Tabs and routes out of sight have their tickers turned off.
    final inFront = TickerMode.of(context);
    if (inFront && !_inFront) {
      unawaited(context.read<WaitingCaptures>().refresh());
    }
    _inFront = inFront;
  }

  final GlobalKey<StorePickerState> _picker = GlobalKey<StorePickerState>();

  /// The stores offered on opening: at most this many, this close.
  static const int _offerCount = 5;
  static const double _offerMetres = 1000;

  /// Offers the most scanned stores around when the app has just opened. Only a
  /// tap chooses one; anything else leaves the list to choose from.
  Future<void> _offer(GeoPoint? at) async {
    final chosen = context.read<ChosenStore>();
    if (!chosen.takeOffer() || at == null) return;
    final stores = await _busiestNear(at);
    // Not over another tab or screen the person has gone on to.
    if (stores.isEmpty || !mounted || !_inFront || chosen.store != null) return;
    final store = await showStoreOffer(context, stores);
    if (store == null || !mounted || chosen.store != null) return;
    _choose(StoreChoice(store, at));
  }

  /// Most scanned first, then nearest. Empty when there are none to offer.
  Future<List<OfferedStore>> _busiestNear(GeoPoint at) async {
    final api = context.read<InflationApi>();
    final cache = context.read<StoreCache>();
    final unit = context.read<DevicePrefs>().distanceUnit;
    final words = context.l10n;
    try {
      final found = await api.nearbyStores(
        at.latitude,
        at.longitude,
        radiusMetres: _offerMetres.round(),
        mostScannedFirst: true,
      );
      return [
        for (final s in found.take(_offerCount))
          (
            store: StoreRef.fromStore(s),
            address: s.addressLine,
            detail: [
              if (s.addressLine == null) s.city,
              if (s.distanceMetres != null)
                unit.format(words, s.distanceMetres!),
            ].join(' · '),
          ),
      ];
    } catch (_) {
      // Offline: the stores seen here before, which come nearest first.
      try {
        final seen = await cache.near(
          at.latitude,
          at.longitude,
          within: _offerMetres,
        );
        final ranked = seen.indexed.toList()
          ..sort((a, b) {
            final byScans = b.$2.scanCount.compareTo(a.$2.scanCount);
            return byScans != 0 ? byScans : a.$1.compareTo(b.$1);
          });
        return [
          for (final (_, s) in ranked.take(_offerCount))
            (
              store: StoreRef.fromStore(s),
              address: s.addressLine,
              detail: words.storeSeenBefore(s.city),
            ),
        ];
      } catch (_) {
        return [];
      }
    }
  }

  /// The person's own tap, never merely the nearest: with shops side by side
  /// that is often the wrong one.
  void _choose(StoreChoice choice) {
    context.read<ChosenStore>().store = choice.store;
    final at = choice.at;
    if (at != null) {
      unawaited(context.read<DevicePrefs>().rememberStore(choice.store, at));
    }
  }

  Future<void> _start(StoreRef store, {bool gallery = false}) =>
      context.push<Object>(
        gallery ? '${AppRoutes.batch}?gallery=1' : AppRoutes.batch,
        extra: store,
      );

  Future<void> _refresh() async {
    unawaited(context.read<CaptureQueue>().flush(ignoreBackoff: true));
    await Future.wait([
      context.read<WaitingCaptures>().refresh(),
      ?_picker.currentState?.reload(),
    ]);
  }

  Widget _card(List<Widget> children, {Key? key}) => Padding(
    padding: const EdgeInsets.only(bottom: AppTheme.space3),
    child: Card(
      key: key,
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ),
  );

  /// A card under a heading.
  Widget _section(String title, List<Widget> children, {Key? key}) =>
      _card(key: key, [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: AppTheme.space2),
        ...children,
      ]);

  /// Step 1, once done: what was chosen, and the way back.
  Widget _chosen(StoreRef store) => Padding(
    padding: const EdgeInsets.only(bottom: AppTheme.space3),
    child: Card(
      key: const Key('chosenStore'),
      child: ListTile(
        leading: Icon(
          Icons.check_circle,
          color: AppTheme.award(Theme.of(context).brightness, 0),
        ),
        title: Text(store.name),
        subtitle: Text('${store.city}, ${store.countryCode}'),
        trailing: TextButton(
          key: const Key('changeStore'),
          onPressed: () => context.read<ChosenStore>().store = null,
          child: Text(context.l10n.commonChange),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final store = context.watch<ChosenStore>().store;
    final uploads = context.watch<DevicePrefs>().allowUploads;
    final toCheck = context.watch<WaitingCaptures>().items.length;
    final onPhone = context.watch<CaptureQueue>().items;
    final failed = onPhone.where((i) => i.state == QueueState.failed).length;
    final sending = onPhone.length - failed;
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppTheme.space4),
            children: [
              StepStrip(
                labels: [
                  context.l10n.camStripStore,
                  context.l10n.camStripPhoto,
                  context.l10n.camStripCheck,
                ],
                current: store == null
                    ? 0
                    : toCheck > 0
                    ? 2
                    : 1,
              ),
              const SizedBox(height: AppTheme.space4),
              if (store == null)
                _section(context.l10n.camWhere, key: const Key('whereStep'), [
                  Text(context.l10n.camStepStore),
                  StorePicker(
                    key: _picker,
                    embedded: true,
                    onChosen: _choose,
                    onFirstLoad: _offer,
                  ),
                ])
              else ...[
                _chosen(store),
                _card(key: const Key('photoStep'), [
                  FilledButton.icon(
                    key: const Key('takePhoto'),
                    onPressed: () => _start(store),
                    icon: const Icon(Icons.document_scanner),
                    label: Text(context.l10n.camStepPhotograph),
                  ),
                  if (uploads) ...[
                    const SizedBox(height: AppTheme.space3),
                    OutlinedButton.icon(
                      key: const Key('gallery'),
                      onPressed: () => _start(store, gallery: true),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: Text(context.l10n.camChooseFromGallery),
                    ),
                  ],
                ]),
              ],
              if (toCheck > 0)
                _section(context.l10n.camStepCheck, key: const Key('toCheck'), [
                  Text(
                    context.l10n.checkPricesToCheck(toCheck),
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppTheme.space3),
                  FilledButton(
                    key: const Key('check'),
                    onPressed: () => context.push(AppRoutes.batchReview),
                    child: Text(context.l10n.camCheckLink),
                  ),
                ]),
              if (sending > 0) Text(context.l10n.checkStillSending(sending)),
              if (failed > 0)
                TextButton(
                  key: const Key('notSent'),
                  onPressed: () => context.push(AppRoutes.history),
                  child: Text(context.l10n.camNotSent(failed)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
