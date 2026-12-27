import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/constants.dart';
import '../models/price_change.dart';
import '../models/trends_overview.dart';
import '../routing/app_router.dart';
import '../services/api_client.dart';
import '../services/capture_queue.dart';
import '../services/inflation_api.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/state_views.dart';
import '../widgets/trend_charts.dart';

/// How prices have moved: everyone's added up, then this person's own scans.
class TrendsView extends StatefulWidget {
  const TrendsView({super.key});

  @override
  State<TrendsView> createState() => _TrendsViewState();
}

class _TrendsViewState extends State<TrendsView> {
  static const int _shrunkFirst = 5;

  TrendsOverview? _overview;
  PriceChanges? _mine;
  String? _error;
  int _seen = -1;

  String? _country;
  String _category = 'all';
  bool _allMonths = false;

  /// Null marks the latest month.
  int? _month;
  bool _allShrunk = false;

  Future<void> _load() async {
    final api = context.read<InflationApi>();
    try {
      final overview = await api.trendsOverview(countryCode: _country);
      if (!mounted) return;
      setState(() {
        _overview = overview;
        _error = null;
        _month = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(
        () =>
            _error = e is ApiException ? e.message : context.l10n.trendsFailed,
      );
      return;
    }
    // The person's own figures are an extra: without them the rest stands.
    try {
      final mine = await api.priceChanges();
      if (mounted) setState(() => _mine = mine);
    } catch (_) {}
  }

  static String _percent(num value) =>
      '${value > 0 ? '+' : ''}${formatNumber(value)}%';

  String _categoryName(String code) {
    final l10n = context.l10n;
    return switch (code) {
      'all' => l10n.trendsAllProducts,
      'dairy' => l10n.catDairy,
      'bakery' => l10n.catBakery,
      'meat' => l10n.catMeat,
      'pantry' => l10n.catPantry,
      'frozen' => l10n.catFrozen,
      'drinks' => l10n.catDrinks,
      'snacks' => l10n.catSnacks,
      'household' => l10n.catHousehold,
      'personal' => l10n.catPersonal,
      'baby' => l10n.catBaby,
      _ => l10n.catOther,
    };
  }

  @override
  Widget build(BuildContext context) {
    // Reload when another scan has reached the server.
    final uploaded = context.watch<CaptureQueue>().uploadedCount;
    if (uploaded != _seen) {
      _seen = uploaded;
      unawaited(_load());
    }
    return RefreshIndicator(onRefresh: _load, child: _body());
  }

  Widget _body() {
    final overview = _overview;
    if (_error != null) return ErrorView(message: _error!, onRetry: _load);
    if (overview == null) return const _Skeleton();
    final cards = [
      if (overview.countries.length > 1) _countries(overview),
      _indexCard(overview),
      _moversCard(overview),
      _shrunkCard(overview),
      _chainsCard(overview),
      _salesCard(overview),
      _mineCard(),
      Text(
        context.l10n.trendsBasedOn(
          overview.priceCount,
          overview.productCount,
          overview.storeCount,
        ),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    ];
    // Built all at once: a handful of cards, and each keeps its state.
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppTheme.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final card in cards) ...[
            card,
            const SizedBox(height: AppTheme.space3),
          ],
        ],
      ),
    );
  }

  Widget _card(String title, List<Widget> children) => Card(
    child: Padding(
      padding: const EdgeInsets.all(AppTheme.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppTheme.space2),
          ...children,
        ],
      ),
    ),
  );

  Widget get _notEnough => Text(context.l10n.trendsNotEnough);

  Widget _countries(TrendsOverview overview) => Wrap(
    spacing: AppTheme.space2,
    children: [
      for (final code in overview.countries)
        ChoiceChip(
          label: Text(code),
          selected: code == overview.countryCode,
          onSelected: (_) {
            setState(() {
              _country = code;
              _category = 'all';
              _overview = null;
            });
            unawaited(_load());
          },
        ),
    ],
  );

  Widget _indexCard(TrendsOverview overview) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    if (overview.index.isEmpty) {
      return _card(l10n.trendsIndexTitle, [_notEnough]);
    }
    final all = overview.index.first;
    final series = overview.index.firstWhere(
      (s) => s.category == _category,
      orElse: () => all,
    );
    final points = _allMonths || series.points.length <= 13
        ? series.points
        : series.points.sublist(series.points.length - 13);
    final selected = (_month ?? points.length - 1).clamp(0, points.length - 1);
    final picked = points[selected];
    return _card(l10n.trendsIndexTitle, [
      Text(
        _percent(series.changePercent),
        style: theme.textTheme.displaySmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
      Text(l10n.trendsMonthsCompared(series.monthsCompared)),
      const SizedBox(height: AppTheme.space2),
      SegmentedButton<bool>(
        showSelectedIcon: false,
        segments: [
          ButtonSegment(value: false, label: Text(l10n.trendsYear)),
          ButtonSegment(value: true, label: Text(l10n.trendsEverything)),
        ],
        selected: {_allMonths},
        onSelectionChanged: (choice) => setState(() {
          _allMonths = choice.single;
          _month = null;
        }),
      ),
      const SizedBox(height: AppTheme.space2),
      Text(
        l10n.trendsMonthValue(
          formatMonth(picked.month),
          formatNumber(picked.value),
        ),
        key: const Key('indexValue'),
        style: theme.textTheme.titleSmall,
      ),
      IndexChart(
        points: points,
        compare: series == all ? null : all.points,
        selected: selected,
        onSelected: (i) => setState(() => _month = i),
        semanticsLabel:
            '${_categoryName(series.category)}: ${_percent(series.changePercent)}. ${l10n.trendsMonthsCompared(series.monthsCompared)}',
      ),
      if (series != all)
        Wrap(
          spacing: AppTheme.space4,
          children: [
            _legend(theme.colorScheme.primary, _categoryName(series.category)),
            _legend(theme.colorScheme.secondary, l10n.trendsAllProducts),
          ],
        ),
      const SizedBox(height: AppTheme.space2),
      Wrap(
        spacing: AppTheme.space2,
        children: [
          for (final s in overview.index)
            ChoiceChip(
              label: Text(_categoryName(s.category)),
              selected: s.category == series.category,
              onSelected: (_) => setState(() {
                _category = s.category;
                _month = null;
              }),
            ),
        ],
      ),
      const SizedBox(height: AppTheme.space1),
      Text(l10n.trendsIndexHint, style: theme.textTheme.bodySmall),
    ]);
  }

  Widget _legend(Color color, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(width: 14, height: 3, color: color),
      const SizedBox(width: AppTheme.space1),
      Flexible(child: Text(label)),
    ],
  );

  void _open(TrendProduct product) =>
      context.push(AppRoutes.trend(product.id), extra: product.title);

  Widget _moversCard(TrendsOverview overview) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final everyone = [...overview.risers, ...overview.fallers];
    if (everyone.isEmpty) return _card(l10n.trendsMoversTitle, [_notEnough]);
    final longest = everyone
        .map((m) => m.changePercent.abs())
        .reduce(max)
        .toDouble();
    Iterable<Widget> rows(List<Mover> movers, Color color) => [
      for (final m in movers)
        BarRow(
          label: m.product.title,
          value: _percent(m.changePercent),
          share: m.changePercent.abs() / longest,
          color: color,
          onTap: () => _open(m.product),
        ),
    ];
    final heading = Theme.of(context).textTheme.titleSmall;
    return _card(l10n.trendsMoversTitle, [
      if (overview.risers.isNotEmpty) Text(l10n.trendsRose, style: heading),
      ...rows(overview.risers, scheme.primary),
      const SizedBox(height: AppTheme.space2),
      if (overview.fallers.isEmpty)
        Text(l10n.trendsNoFallers)
      else
        Text(l10n.trendsFell, style: heading),
      ...rows(overview.fallers, scheme.tertiary),
    ]);
  }

  Widget _shrunkCard(TrendsOverview overview) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    if (overview.shrunk.isEmpty) {
      return _card(l10n.trendsShrinkTitle, [Text(l10n.trendsShrinkNone)]);
    }
    final shown = _allShrunk
        ? overview.shrunk
        : overview.shrunk.take(_shrunkFirst).toList();
    String size(num value, String unit) {
      final symbol = UnitType.fromWire(unit).symbol;
      // Small packs read better in grams and millilitres.
      if (value < 1 && (symbol == 'kg' || symbol == 'l')) {
        return '${formatNumber((value * 1000).round())} ${symbol == 'kg' ? 'g' : 'ml'}';
      }
      return '${formatNumber(value)} $symbol';
    }

    String price(num value) => formatAmount(value, overview.currencyCode);
    return _card(l10n.trendsShrinkTitle, [
      Text(l10n.trendsShrinkCount(overview.shrunkCount)),
      for (final s in shown)
        InkWell(
          onTap: () => _open(s.product),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppTheme.space2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.product.title, style: theme.textTheme.titleSmall),
                Text(
                  '${size(s.oldSize, s.product.unit)} → ${size(s.newSize, s.product.unit)}',
                ),
                Text(
                  l10n.trendsShelfPrice(price(s.oldPrice), price(s.newPrice)),
                ),
                Text(
                  l10n.trendsPerUnit(
                    _percent(s.unitPriceChangePercent),
                    UnitType.fromWire(s.product.unit).symbol,
                  ),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                Text(
                  l10n.trendsStoreCount(s.storeCount),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      if (!_allShrunk && overview.shrunk.length > _shrunkFirst)
        TextButton(
          onPressed: () => setState(() => _allShrunk = true),
          child: Text(l10n.trendsShowAll),
        ),
    ]);
  }

  Widget _chainsCard(TrendsOverview overview) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    if (overview.chains.isEmpty) {
      return _card(l10n.trendsChainsTitle, [_notEnough]);
    }
    final longest = overview.chains
        .map((c) => c.differencePercent.abs())
        .reduce(max)
        .toDouble();
    String words(num difference) {
      if (difference == 0) return l10n.trendsTypical;
      final size = '${formatNumber(difference.abs())}%';
      return difference < 0
          ? l10n.trendsCheaper(size)
          : l10n.trendsDearer(size);
    }

    return _card(l10n.trendsChainsTitle, [
      Text(l10n.trendsChainsHint, style: Theme.of(context).textTheme.bodySmall),
      for (final c in overview.chains)
        BarRow(
          label: c.chain,
          value: words(c.differencePercent),
          share: longest == 0 ? 0 : c.differencePercent.abs() / longest,
          color: c.differencePercent < 0 ? scheme.tertiary : scheme.primary,
        ),
    ]);
  }

  Widget _salesCard(TrendsOverview overview) {
    final l10n = context.l10n;
    if (overview.sales.isEmpty) {
      return _card(l10n.trendsSalesTitle, [_notEnough]);
    }
    final longest = overview.sales.map((s) => s.percent).reduce(max).toDouble();
    return _card(l10n.trendsSalesTitle, [
      for (final s in overview.sales)
        BarRow(
          label: _categoryName(s.category),
          value: '${formatNumber(s.percent)}%',
          share: longest == 0 ? 0 : s.percent / longest,
          color: Theme.of(context).colorScheme.primary,
        ),
    ]);
  }

  Widget _mineCard() {
    final l10n = context.l10n;
    final mine = _mine;
    final median = mine?.medianChangePercent;
    return _card(l10n.trendsMine, [
      if (mine == null || median == null)
        Text(l10n.trendNothingToCompare)
      else ...[
        Text(
          _percent(median),
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Text(l10n.trendMedianChange(mine.items.length)),
        for (final item in mine.items) _mineTile(item),
      ],
    ]);
  }

  Widget _mineTile(PriceChange item) {
    final symbol = UnitType.fromWire(item.unit).symbol;
    final per = symbol.isEmpty ? item.unit : symbol;
    String price(num value) => formatAmount(value, item.currencyCode);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(item.name),
      subtitle: Text(
        [
          context.l10n.trendItemPrices(
            price(item.firstUnitPrice),
            price(item.latestUnitPrice),
            item.currencyCode,
            per,
          ),
          context.l10n.trendItemMonths(
            formatMonth(item.firstMonth),
            formatMonth(item.latestMonth),
          ),
          if (item.latestPackSize < item.firstPackSize)
            context.l10n.trendPackSmaller,
        ].join('\n'),
      ),
      trailing: Text(
        _percent(item.changePercent),
        style: Theme.of(context).textTheme.titleMedium,
      ),
      onTap: () =>
          context.push(AppRoutes.trend(item.productId), extra: item.name),
    );
  }
}

/// The shape of the cards while the figures are on their way.
class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) => ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: const EdgeInsets.all(AppTheme.space4),
    children: [
      for (final height in const [260.0, 180.0, 180.0])
        Padding(
          padding: const EdgeInsets.only(bottom: AppTheme.space3),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            ),
          ),
        ),
    ],
  );
}
