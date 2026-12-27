import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import '../models/price_summary.dart';
import '../models/price_trend.dart';
import '../models/product.dart';
import '../services/api_client.dart';
import '../services/device_prefs.dart';
import '../services/inflation_api.dart';
import '../services/product_catalog.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/price_chart.dart';
import '../widgets/product_details.dart';
import '../widgets/state_views.dart';

/// Everything known of a product: what it is, what it costs now in each country
/// and area, how that moved, and what you paid. It copes with little data by
/// saying how little there is.
class PriceTrendScreen extends StatefulWidget {
  const PriceTrendScreen({
    super.key,
    required this.productId,
    this.title,
    this.product,
  });

  final String productId;

  /// The name, where the caller has no more than that.
  final String? title;
  final Product? product;

  @override
  State<PriceTrendScreen> createState() => _PriceTrendScreenState();
}

class _PriceTrendScreenState extends State<PriceTrendScreen> {
  Product? _product;
  List<ShelfCode> _shopCodes = const [];

  /// Your saved prices of this product, among the [_scansRead] newest.
  List<Capture> _scans = const [];
  int _scansRead = 0;
  bool _moreScans = false;

  /// Pages of your saved prices looked through for this product.
  static const int _scanPages = 5;

  List<PriceSummary>? _summaries;
  PriceSummary? _country;

  /// Null means the whole country.
  String? _area;
  List<PriceTrendPoint>? _trend;
  String? _error;

  /// Replies to an earlier choice are dropped.
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _product = widget.product;
    unawaited(_load());
    unawaited(_loadProduct());
    unawaited(_loadScans());
  }

  /// The phone's catalog adds the grade and the shop codes, and stands in when
  /// the caller had only a name.
  Future<void> _loadProduct() async {
    final catalog = context.read<ProductCatalog>();
    try {
      final held = await catalog.productById(widget.productId);
      final codes = await catalog.shelfCodesOf(widget.productId);
      if (!mounted) return;
      setState(() {
        final given = widget.product;
        _product = given == null
            ? held
            : Product(
                productId: given.productId,
                gtin: given.gtin,
                name: given.name,
                nameEn: given.nameEn ?? held?.nameEn,
                brand: given.brand ?? held?.brand,
                quantity: given.quantity ?? held?.quantity,
                unit: given.unit == UnitType.unknown
                    ? held?.unit ?? UnitType.unknown
                    : given.unit,
                grade: given.grade ?? held?.grade,
              );
        _shopCodes = codes;
      });
    } catch (_) {
      // The page stands on what the caller gave.
    }
  }

  /// An addition to the page, so a failure leaves it out and says nothing.
  Future<void> _loadScans() async {
    final api = context.read<InflationApi>();
    final found = <Capture>[];
    var read = 0;
    try {
      for (var page = 1; page <= _scanPages; page++) {
        final result = await api.captures(
          pageNumber: page,
          status: CaptureStatus.accepted,
        );
        if (!mounted) return;
        read += result.items.length;
        found.addAll(
          result.items.where((c) => c.productId == widget.productId),
        );
        setState(() {
          _scans = [...found];
          _scansRead = read;
          _moreScans = result.hasMore;
        });
        if (!result.hasMore) return;
      }
    } catch (_) {
      // What was found before the failure stays.
    }
  }

  Future<void> _load() async {
    final api = context.read<InflationApi>();
    setState(() {
      _summaries = null;
      _trend = null;
      _error = null;
    });
    try {
      final summaries = await api.priceSummary(widget.productId);
      if (!mounted) return;
      setState(() {
        _summaries = summaries;
        _country = summaries.isEmpty ? null : summaries.first;
        _area = null;
      });
      await _loadTrend();
    } catch (e) {
      if (!mounted) return;
      setState(
        () => _error = e is ApiException
            ? e.message
            : context.l10n.trendReadPricesFailed,
      );
    }
  }

  Future<void> _loadTrend() async {
    final country = _country;
    if (country == null) return;
    final api = context.read<InflationApi>();
    final request = ++_request;
    setState(() => _trend = null);
    try {
      final points = await api.priceTrend(
        widget.productId,
        countryCode: country.countryCode,
        area: _area,
      );
      if (!mounted || request != _request) return;
      setState(
        () => _trend = [
          for (final p in points)
            if (p.currencyCode == country.currencyCode &&
                p.unit == country.unit)
              p,
        ]..sort((a, b) => a.month.compareTo(b.month)),
      );
    } catch (e) {
      if (!mounted || request != _request) return;
      setState(
        () => _error = e is ApiException
            ? e.message
            : context.l10n.trendReadFailed,
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.detailTitle)),
    body: _body(),
  );

  /// The item's price as on the newest tag: the newest price anyone recorded
  /// in this country, else your own newest, else the typical shelf price.
  TagPrice? _tagPrice() {
    final country = _country;
    if (country != null) {
      final price = country.latestPrice ?? country.medianPrice;
      if (price != null) {
        final symbol = UnitType.fromWire(country.unit).symbol;
        final per = symbol.isEmpty ? country.unit : symbol;
        return TagPrice(
          price: price,
          currency: country.currencyCode,
          unitPrice: unitPriceOf(_product, country.unit, price),
          per: per,
          at: country.latestPrice == null ? null : country.latestObservedAt,
        );
      }
    }
    for (final scan in _scans) {
      if (scan.price case final price?) {
        return TagPrice(
          price: price,
          currency: scan.currencyCode ?? '',
          unitPrice: scan.unitPriceLabel,
          at: scan.observedAt,
        );
      }
    }
    return null;
  }

  Widget _body() => ListView(
    padding: const EdgeInsets.all(AppTheme.space4),
    children: [
      ProductHeader(
        product: _product,
        name: widget.title ?? context.l10n.trendTitle,
        shopCodes: _shopCodes,
        imperial: context.watch<DevicePrefs>().imperialUnits,
        tagPrice: _tagPrice(),
      ),
      const SizedBox(height: AppTheme.space3),
      ..._prices(),
      if (_scans.isNotEmpty) ...[
        const SizedBox(height: AppTheme.space3),
        YourScans(scans: _scans, read: _scansRead, more: _moreScans),
      ],
    ],
  );

  List<Widget> _prices() {
    if (_error != null) {
      return [InlineAlert(message: _error!, onRetry: _load)];
    }
    final summaries = _summaries;
    if (summaries == null) return const [LoadingView()];
    final country = _country;
    if (country == null) {
      return [
        EmptyView(icon: Icons.show_chart, message: context.l10n.trendNoPrices),
      ];
    }
    return [
      if (summaries.length > 1) _countryChips(summaries),
      PriceOverview(
        summary: country,
        product: _product,
        imperial: context.watch<DevicePrefs>().imperialUnits,
      ),
      if (country.areas.isNotEmpty) ...[
        const SizedBox(height: AppTheme.space3),
        _areas(country),
      ],
      const SizedBox(height: AppTheme.space3),
      _trendCard(country),
    ];
  }

  String _per(PriceSummary country) {
    final symbol = UnitType.fromWire(country.unit).symbol;
    return symbol.isEmpty ? country.unit : symbol;
  }

  String _price(num value, PriceSummary country) =>
      formatAmount(value, country.currencyCode);

  Widget _countryChips(List<PriceSummary> summaries) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final s in summaries)
          ChoiceChip(
            label: Text('${s.countryCode} · ${s.currencyCode}'),
            selected: identical(s, _country),
            onSelected: (_) {
              setState(() {
                _country = s;
                _area = null;
              });
              unawaited(_loadTrend());
            },
          ),
      ],
    ),
  );

  Widget _areas(PriceSummary country) {
    void choose(String? area) {
      setState(() => _area = area);
      unawaited(_loadTrend());
    }

    Widget row(String name, num price, int count, String? area) => ListTile(
      dense: true,
      selected: _area == area,
      title: Text(name),
      subtitle: Text(context.l10n.trendPriceCount(count)),
      trailing: Text(
        '${_price(price, country)} ${country.currencyCode}',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      onTap: () => choose(area),
    );

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              context.l10n.trendByRegion(_per(country)),
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          row(
            context.l10n.trendWholeCountry,
            country.medianUnitPrice,
            country.observationCount,
            null,
          ),
          for (final a in country.areas)
            row(a.area, a.medianUnitPrice, a.observationCount, a.area),
        ],
      ),
    );
  }

  Widget _trendCard(PriceSummary country) {
    final theme = Theme.of(context);
    final trend = _trend;
    final where = _area ?? country.countryCode;
    Widget content;
    if (trend == null) {
      content = const Padding(
        padding: EdgeInsets.all(24),
        child: LoadingView(),
      );
    } else if (trend.length < 2) {
      content = Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          trend.isEmpty
              ? context.l10n.trendNoPricesHere
              : context.l10n.trendNeedsTwoMonths(
                  formatMonth(trend.single.month),
                ),
        ),
      );
    } else {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PriceChart(
            points: [
              for (final p in trend)
                ChartPoint(
                  formatShortMonth(p.month),
                  p.medianUnitPrice.toDouble(),
                ),
            ],
            format: (v) => formatAmount(v, country.currencyCode),
            semanticsLabel: context.l10n.trendChartLabel(
              _per(country),
              _price(trend.first.medianUnitPrice, country),
              _price(trend.last.medianUnitPrice, country),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.l10n.detailSince(
              formatChange(
                trend.first.medianUnitPrice,
                trend.last.medianUnitPrice,
              ),
              formatMonth(trend.first.month),
            ),
            style: theme.textTheme.titleMedium,
          ),
          for (final p in trend.reversed)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text(formatMonth(p.month)),
              subtitle: Text(
                context.l10n.trendMonthDetail(
                  p.observationCount,
                  formatNumber(p.packSize),
                  _per(country),
                ),
              ),
              trailing: Text(
                '${_price(p.medianUnitPrice, country)} ${country.currencyCode}',
                style: theme.textTheme.titleMedium,
              ),
            ),
          if (trend.last.packSize < trend.first.packSize)
            Text(
              context.l10n.trendPackSmaller,
              style: TextStyle(color: theme.colorScheme.error),
            ),
        ],
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.trendOverTime(where, _per(country)),
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            content,
          ],
        ),
      ),
    );
  }
}
