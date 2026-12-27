import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/product.dart';
import '../routing/app_router.dart';
import '../services/api_client.dart';
import '../services/camera_service.dart';
import '../services/catalog_sync.dart';
import '../services/device_prefs.dart';
import '../services/inflation_api.dart';
import '../services/product_lookup.dart';
import '../utils/formatters.dart';
import '../widgets/state_views.dart';
import '../widgets/trends_view.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final List<Product> _products = [];
  Timer? _debounce;
  String _search = '';
  int _page = 0;
  bool _hasMore = false;
  bool _loading = false;
  String? _error;

  /// The second half of the switch: how the person's own prices have moved.
  bool _trends = false;

  /// Replies to an earlier search are dropped.
  int _request = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_searchFor(''));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 400),
      () => unawaited(_searchFor(text.trim())),
    );
  }

  Future<void> _searchFor(String text) {
    setState(() {
      _search = text;
      _products.clear();
      _page = 0;
      _hasMore = false;
    });
    return _loadPage();
  }

  /// Pulling down reads the current search again from its first page, and
  /// brings the phone's own product list up to date beside it.
  Future<void> _refresh() {
    unawaited(context.read<CatalogSync>().sync());
    return _loadPage(fresh: true);
  }

  /// The next page, or with [fresh] the first one in place of what is shown,
  /// which stays on screen until the new one has arrived.
  Future<void> _loadPage({bool fresh = false}) async {
    final api = context.read<InflationApi>();
    final request = ++_request;
    final page = fresh ? 1 : _page + 1;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await api.products(pageNumber: page, search: _search);
      if (!mounted || request != _request) return;
      setState(() {
        if (fresh) _products.clear();
        _products.addAll(result.items);
        _page = page;
        _hasMore = result.hasMore;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || request != _request) return;
      setState(() {
        _error = e is ApiException ? e.message : context.l10n.productReadFailed;
        _loading = false;
      });
    }
  }

  bool _looking = false;

  /// Scans a product's barcode with the live scanner and shows its prices.
  Future<void> _scan() async {
    final camera = context.read<CameraService>();
    final lookup = context.read<ProductLookup>();
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final code = await camera.scanBarcode(
      context,
      title: context.l10n.productScan,
    );
    if (code == null || !mounted) return;
    setState(() => _looking = true);
    final result = await lookup.lookUp(code);
    if (!mounted) return;
    setState(() => _looking = false);
    switch (result.outcome) {
      case LookupOutcome.found:
        final product = result.product!;
        unawaited(
          router.push(AppRoutes.trend(product.productId), extra: product),
        );
      case LookupOutcome.unknown:
        messenger.showSnackBar(
          SnackBar(content: Text(context.l10n.productUnknown)),
        );
      case LookupOutcome.unavailable:
        messenger.showSnackBar(
          SnackBar(content: Text(context.l10n.productLookupFailed)),
        );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: false,
                  label: Text(context.l10n.productTitle),
                ),
                ButtonSegment(
                  value: true,
                  label: Text(context.l10n.productTrends),
                ),
              ],
              selected: {_trends},
              onSelectionChanged: (choice) =>
                  setState(() => _trends = choice.single),
            ),
          ),
          if (_trends) const Expanded(child: TrendsView()) else ..._list(),
        ],
      ),
    ),
  );

  List<Widget> _list() => [
    const _CatalogStatus(),
    Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: _onChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                labelText: context.l10n.productSearch,
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            key: const Key('scanProduct'),
            tooltip: _looking
                ? context.l10n.productLookingUp
                : context.l10n.productScan,
            onPressed: _looking ? null : () => unawaited(_scan()),
            icon: _looking
                ? const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.qr_code_scanner),
          ),
        ],
      ),
    ),
    Expanded(
      child: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            for (final product in _products)
              _ProductCard(
                child: ListTile(
                  title: Text(product.name),
                  subtitle: Text(
                    [
                      product.englishName ?? '',
                      [
                        product.brand ?? '',
                        formatSize(
                          product.quantity,
                          product.unit,
                          imperial: context.watch<DevicePrefs>().imperialUnits,
                        ),
                      ].where((part) => part.isNotEmpty).join(' · '),
                    ].where((line) => line.isNotEmpty).join('\n'),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(
                    AppRoutes.trend(product.productId),
                    extra: product,
                  ),
                ),
              ),
            if (_loading) const LoadingView(),
            if (_error != null)
              InlineAlert(message: _error!, onRetry: () => _loadPage()),
            if (!_loading && _error == null && _products.isEmpty)
              EmptyView(
                icon: Icons.search_off,
                message: context.l10n.productNoneFound,
              ),
            if (!_loading && _error == null && _hasMore)
              TextButton(
                onPressed: () => _loadPage(),
                child: Text(context.l10n.productLoadMore),
              ),
          ],
        ),
      ),
    ),
  ];
}

/// A product row on its own card, so rows read as objects on the canvas.
class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
    clipBehavior: Clip.antiAlias,
    child: child,
  );
}

/// The product list on this phone, used for scans: shown only while there is
/// something to say about it.
class _CatalogStatus extends StatelessWidget {
  const _CatalogStatus();

  @override
  Widget build(BuildContext context) {
    final sync = context.watch<CatalogSync>();
    final error = sync.lastError;
    final note = sync.syncing
        ? context.l10n.productListUpdating
        : sync.lastSyncedAt == null
        ? context.l10n.productListMissing
        : null;
    if (note == null && error == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (note != null)
            Text(note, style: Theme.of(context).textTheme.bodySmall),
          if (sync.syncing)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: LinearProgressIndicator(
                semanticsLabel: context.l10n.productListProgress,
              ),
            ),
          if (!sync.syncing && error != null)
            InlineAlert(
              message: context.l10n.productListFailed(error),
              onRetry: () => unawaited(sync.sync()),
            ),
        ],
      ),
    );
  }
}
