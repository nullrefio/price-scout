import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../models/store.dart';
import '../routing/app_router.dart';
import '../services/api_client.dart';
import '../services/capture_queue.dart';
import '../services/device_prefs.dart';
import '../services/inflation_api.dart';
import '../services/location_service.dart';
import '../services/store_cache.dart';
import '../utils/distance.dart';
import 'barcode_icon.dart';
import 'state_views.dart';
import 'store_offer.dart';

/// The store chosen and where the phone was when it was chosen, so later
/// captures within [StoreChoice.keepWithinMetres] keep it without asking.
class StoreChoice {
  const StoreChoice(this.store, this.at);

  /// How far the phone may move from where the store was chosen before the app
  /// asks again. It is about the phone, not how far away the store is.
  static const double keepWithinMetres = 100;

  final StoreRef store;
  final GeoPoint? at;
}

/// The stores near the phone, nearest first, with a search, a radius and a way
/// to add one. None is chosen until tapped.
class StorePicker extends StatefulWidget {
  const StorePicker({
    super.key,
    required this.onChosen,
    this.onFirstLoad,
    this.embedded = false,
  });

  final ValueChanged<StoreChoice> onChosen;

  /// Told once, when the first look around ends: where the phone is, or null
  /// when that could not be found or the person is already searching.
  final ValueChanged<GeoPoint?>? onFirstLoad;

  /// Inside another scrolling page, rather than filling a screen.
  final bool embedded;

  @override
  State<StorePicker> createState() => StorePickerState();
}

class StorePickerState extends State<StorePicker> {
  /// Which of the unit's radii is chosen.
  int _step = 0;
  DistanceUnit? _unit;
  int get _radius => _unit!.radii[_step];

  /// Debug builds only: the "Undefined" distance. The phone's position is not
  /// used; the search text is "name, city, state or country, country", such as
  /// "walmart, cairo, ga", so a store anywhere can be chosen. The strings here
  /// are English and not in the .arb files because release builds never show
  /// them.
  bool _anywhere = false;
  static const int _anywhereValue = -1;
  final TextEditingController _search = TextEditingController();
  Timer? _typing;

  /// The newest load; an older one that finishes late is dropped.
  int _request = 0;

  GeoPoint? _position;
  LocationException? _locationError;
  String? _serverError;

  /// Null while loading.
  List<OfferedStore>? _stores;

  /// The first load, and again when the person changes the unit of distance.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final unit = Provider.of<DevicePrefs>(context).distanceUnit;
    if (unit == _unit) return;
    _unit = unit;
    _load();
  }

  /// Looks again from where the phone is now.
  Future<void> reload() => _load();

  @override
  void dispose() {
    _typing?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String _) {
    _typing?.cancel();
    _typing = Timer(const Duration(milliseconds: 400), _load);
  }

  Future<void> _load() async {
    final request = ++_request;
    if (_anywhere) return _loadAnywhere(request);
    final radius = _radius;
    final unit = _unit!;
    final search = _search.text.trim();
    final wanted = search.toLowerCase();
    final location = context.read<LocationService>();
    final api = context.read<InflationApi>();
    final cache = context.read<StoreCache>();
    final queue = context.read<CaptureQueue>();
    setState(() {
      _locationError = null;
      _serverError = null;
      _stores = null;
    });

    final GeoPoint position;
    try {
      position = await location.current();
    } on LocationException catch (e) {
      if (mounted) setState(() => _locationError = e);
      _report(request, null);
      return;
    } catch (_) {
      _report(request, null);
      if (mounted) {
        setState(
          () => _locationError = LocationException(
            context.l10n.storePositionFailed,
          ),
        );
      }
      return;
    }

    var stores = <OfferedStore>[];
    String? serverError;
    try {
      final nearby = await api.nearbyStores(
        position.latitude,
        position.longitude,
        radiusMetres: radius,
        search: search,
      );
      stores = [
        for (final s in nearby)
          (
            store: StoreRef.fromStore(s),
            address: s.addressLine,
            detail: [
              if (s.addressLine == null) s.city,
              if (s.distanceMetres != null)
                unit.format(l10n, s.distanceMetres!),
            ].join(' · '),
          ),
      ];
      try {
        await cache.remember(position.latitude, position.longitude, nearby);
      } catch (_) {
        // Losing the offline copy must not hide the list just fetched.
      }
    } catch (e) {
      serverError = e is ApiException ? e.message : l10n.storeLoadFailed;
      final remembered = await cache.near(
        position.latitude,
        position.longitude,
        within: radius.toDouble(),
      );
      stores = [
        for (final s in remembered)
          if (s.name.toLowerCase().contains(wanted))
            (
              store: StoreRef.fromStore(s),
              address: s.addressLine,
              detail: l10n.storeSeenBefore(s.city),
            ),
      ];
    }

    // Stores added on this phone that the server does not have yet.
    final names = stores.map((s) => s.store.name.toLowerCase()).toSet();
    for (final item in queue.items) {
      final draft = item.store.draft;
      if (item.store.storeId != null || draft == null) continue;
      final metres = metresBetween(
        position.latitude,
        position.longitude,
        draft.latitude,
        draft.longitude,
      );
      if (metres <= radius &&
          draft.name.toLowerCase().contains(wanted) &&
          names.add(draft.name.toLowerCase())) {
        stores.add((
          store: item.store,
          address: null,
          detail: l10n.storeAddedHere(draft.city),
        ));
      }
    }

    if (!mounted || request != _request) return;
    setState(() {
      _position = position;
      _serverError = serverError;
      _stores = stores;
    });
    _report(request, search.isEmpty ? position : null);
    // Nothing known here: go straight to naming the new store, once.
    // Not after a search or a wider look: the person is still looking.
    if (!widget.embedded &&
        stores.isEmpty &&
        serverError == null &&
        search.isEmpty &&
        _step == 0 &&
        !_offeredAdd) {
      _offeredAdd = true;
      await _addStore();
    }
  }

  /// Debug only. Finds stores by the typed text alone, wherever they are. No
  /// position, no offline copy and no drafts: it is for looking at stores in
  /// other countries from where the phone is.
  Future<void> _loadAnywhere(int request) async {
    final search = _search.text.trim();
    final api = context.read<InflationApi>();
    setState(() {
      _locationError = null;
      _serverError = null;
      _stores = search.isEmpty ? [] : null;
    });
    if (search.isEmpty) return;
    var stores = <OfferedStore>[];
    String? serverError;
    try {
      final found = await api.nearbyStores(
        0,
        0,
        search: search,
        anywhere: true,
      );
      stores = [
        for (final s in found)
          (
            store: StoreRef.fromStore(s),
            address: s.addressLine,
            detail: [
              if (s.addressLine == null) s.city,
              ?s.state,
              s.countryCode,
            ].join(' · '),
          ),
      ];
    } catch (e) {
      serverError = e is ApiException ? e.message : l10n.storeLoadFailed;
    }
    if (!mounted || request != _request) return;
    setState(() {
      _serverError = serverError;
      _stores = stores;
    });
    _report(request, null);
  }

  bool _offeredAdd = false;
  bool _reported = false;

  void _report(int request, GeoPoint? position) {
    if (_reported || !mounted || request != _request) return;
    _reported = true;
    widget.onFirstLoad?.call(position);
  }

  void _choose(StoreRef store) =>
      widget.onChosen(StoreChoice(store, _position));

  Future<void> _addStore() async {
    final store = await context.push<StoreRef>(
      AppRoutes.addStore,
      extra: _position,
    );
    if (store != null && mounted) _choose(store);
  }

  @override
  Widget build(BuildContext context) {
    final filters = [if (_locationError == null) _filters()];
    if (!widget.embedded) {
      return Column(
        children: [
          ...filters,
          Expanded(child: _body()),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [...filters, _body()],
    );
  }

  Widget _filters() => Padding(
    padding: EdgeInsets.fromLTRB(
      widget.embedded ? 0 : AppTheme.space4,
      AppTheme.space2,
      widget.embedded ? 0 : AppTheme.space4,
      0,
    ),
    child: Row(
      children: [
        Expanded(
          child: TextField(
            key: const Key('storeSearch'),
            controller: _search,
            decoration: InputDecoration(
              labelText: context.l10n.storeName,
              hintText: _anywhere ? 'name, city, state or country' : null,
              prefixIcon: const Icon(Icons.search),
            ),
            onChanged: _onSearch,
          ),
        ),
        const SizedBox(width: AppTheme.space3),
        SizedBox(
          key: ValueKey(_unit),
          width: 112,
          child: DropdownButtonFormField<int>(
            key: const Key('radius'),
            initialValue: _anywhere ? _anywhereValue : _radius,
            isExpanded: true,
            decoration: InputDecoration(labelText: context.l10n.storeWithin),
            items: [
              for (final metres in _unit!.radii)
                DropdownMenuItem(
                  value: metres,
                  child: Text(_unit!.radiusLabel(context.l10n, metres)),
                ),
              if (kDebugMode)
                const DropdownMenuItem(
                  value: _anywhereValue,
                  child: Text('Undefined'),
                ),
            ],
            onChanged: (value) {
              if (value == null) return;
              if (value == _anywhereValue) {
                if (_anywhere) return;
                _anywhere = true;
              } else {
                if (!_anywhere && value == _radius) return;
                _anywhere = false;
                _step = _unit!.radii.indexOf(value);
              }
              _load();
            },
          ),
        ),
      ],
    ),
  );

  Widget _body() {
    final locationError = _locationError;
    if (locationError != null) {
      final fix = locationError.fix;
      return ErrorView(
        message: locationError.message,
        onRetry: _load,
        actionLabel: fix == LocationFix.none
            ? null
            : context.l10n.storeOpenSettings,
        onAction: () => context.read<LocationService>().openSettings(fix),
      );
    }
    final stores = _stores;
    if (stores == null) {
      return LoadingView(label: context.l10n.storeFinding);
    }
    final children = [
      if (_serverError != null)
        InlineAlert(message: _serverError!, onRetry: _load),
      if (stores.isEmpty)
        EmptyView(
          icon: Icons.storefront,
          message: _anywhere
              ? 'Type name, city, state or country, for example "walmart, cairo, ga".'
              : _search.text.trim().isNotEmpty
              ? context.l10n.storeNoNameMatch(
                  _unit!.radiusLabel(context.l10n, _radius),
                )
              : _serverError == null
              ? context.l10n.storeNoneKnown(
                  _unit!.radiusLabel(context.l10n, _radius),
                )
              : context.l10n.storeNoneRemembered,
        ),
      for (final entry in stores)
        Padding(
          padding: const EdgeInsets.only(bottom: AppTheme.space2),
          child: Card(
            child: ListTile(
              leading: const Icon(Icons.storefront),
              title: Text(entry.store.name),
              subtitle: storeSubtitle(entry.address, entry.detail),
              isThreeLine: entry.address != null && entry.detail.isNotEmpty,
              // The tags here carry the product's barcode, so no scan of the
              // product is needed. Unknown (null) shows nothing.
              trailing: entry.store.tagBarcodeIsProductCode == true
                  ? Tooltip(
                      message: context.l10n.storeTagBarcode,
                      child: BarcodeIcon(
                        semanticLabel: context.l10n.storeTagBarcode,
                      ),
                    )
                  : null,
              onTap: () => _choose(entry.store),
            ),
          ),
        ),
      const SizedBox(height: AppTheme.space3),
      OutlinedButton.icon(
        onPressed: _addStore,
        icon: const Icon(Icons.add_business),
        label: Text(context.l10n.storeAddTitle),
      ),
    ];
    if (!widget.embedded) {
      return ListView(padding: const EdgeInsets.all(16), children: children);
    }
    return Padding(
      padding: const EdgeInsets.only(top: AppTheme.space3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}
