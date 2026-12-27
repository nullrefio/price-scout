import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import '../models/price_summary.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'barcode_icon.dart';

/// "+4.2%" from [first] to [last].
String formatChange(num first, num last) {
  if (first == 0) return '';
  final percent = (last - first) / first * 100;
  return '${percent > 0 ? '+' : ''}${percent.toStringAsFixed(1)}%';
}

/// A barcode as it is printed: 13 digits where the leading zero of the 14 digit
/// form only pads it.
String printedGtin(String gtin) =>
    gtin.length == 14 && gtin.startsWith('0') ? gtin.substring(1) : gtin;

/// How many of [per] are in [product]'s pack, or null when the size is not of
/// that kind.
num? _packInUnits(Product? product, String per) {
  final size = product?.quantity;
  if (size == null || size <= 0) return null;
  final factor = switch ((product!.unit, UnitType.fromWire(per))) {
    (UnitType.gram, UnitType.kilogram) => 0.001,
    (UnitType.millilitre, UnitType.litre) => 0.001,
    (UnitType.kilogram, UnitType.kilogram) => 1,
    (UnitType.litre, UnitType.litre) => 1,
    (UnitType.piece, UnitType.piece) => 1,
    _ => null,
  };
  return factor == null ? null : size * factor;
}

/// What a pack of [product] comes to at [unitPrice] per [per], or null when the
/// size is not of that kind.
num? packPrice(Product? product, String per, num unitPrice) {
  final units = _packInUnits(product, per);
  return units == null ? null : unitPrice * units;
}

/// The price per [per] of a pack of [product] that costs [price], or null when
/// the size is not of that kind.
num? unitPriceOf(Product? product, String per, num price) {
  final units = _packInUnits(product, per);
  return units == null ? null : price / units;
}

/// The price of the item as it was on a price tag, and its unit price.
class TagPrice {
  const TagPrice({
    required this.price,
    required this.currency,
    this.unitPrice,
    this.per = '',
    this.at,
  });

  final num price;
  final String currency;

  /// Per [per], worked out or printed on the tag; null when neither is known.
  final num? unitPrice;
  final String per;
  final DateTime? at;
}

/// A label on the left and its value on the right.
class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value, {this.icon});

  final String label;
  final String value;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTheme.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: AppTheme.space2),
          if (icon case final icon?) ...[
            icon,
            const SizedBox(width: AppTheme.space2),
          ],
          Expanded(
            flex: 3,
            child: Text(value, style: theme.textTheme.titleMedium),
          ),
        ],
      ),
    );
  }
}

/// What the product is.
class ProductHeader extends StatelessWidget {
  const ProductHeader({
    super.key,
    required this.product,
    required this.name,
    required this.shopCodes,
    this.imperial = false,
    this.tagPrice,
  });

  /// What the newest price tag said, shown first.
  final TagPrice? tagPrice;

  /// Sizes in oz, lb and the like.
  final bool imperial;

  final Product? product;

  /// Shown when there is no [product].
  final String name;
  final List<ShelfCode> shopCodes;

  /// "SELVER (EE)" of a chain's scope; a single store has no name to give.
  String _shop(String scopeKey) {
    final parts = scopeKey.split(':');
    return parts.length == 3 && parts.first == 'chain'
        ? ' · ${parts[2]} (${parts[1]})'
        : '';
  }

  Widget _tagPriceBox(BuildContext context, TagPrice tag) {
    final theme = Theme.of(context);
    final onBox = theme.colorScheme.onPrimaryContainer;
    final unit = tag.unitPrice;
    return Container(
      padding: const EdgeInsets.all(AppTheme.space3),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            [
              context.l10n.detailLatest,
              if (tag.at case final at?) formatDateTime(context, at),
            ].join(' · '),
            style: theme.textTheme.labelLarge?.copyWith(color: onBox),
          ),
          Text(
            '${formatAmount(tag.price, tag.currency)} ${tag.currency}',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: onBox,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (unit != null)
            Text(
              tag.per.isEmpty
                  ? context.l10n.detailLabelUnitPrice(
                      '${formatAmount(unit, tag.currency)} ${tag.currency}',
                    )
                  : context.l10n.trendPricePerUnit(
                      formatAmount(unit, tag.currency),
                      tag.currency,
                      tag.per,
                    ),
              style: theme.textTheme.titleMedium?.copyWith(color: onBox),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final product = this.product;
    final size = formatSize(
      product?.quantity,
      product?.unit ?? UnitType.unknown,
      imperial: imperial,
    );
    final brand = product?.brand ?? '';
    final grade = product?.grade ?? '';
    final gtin = product?.gtin ?? '';
    final facts = <Widget>[
      if (brand.isNotEmpty) _Fact(context.l10n.detailBrand, brand),
      if (size.isNotEmpty) _Fact(context.l10n.entrySize, size),
      if (grade.isNotEmpty) _Fact(context.l10n.detailGrade, grade),
      if (gtin.isNotEmpty)
        _Fact(
          context.l10n.detailBarcode,
          printedGtin(gtin),
          icon: BarcodeIcon(semanticLabel: context.l10n.detailBarcode),
        ),
      for (final code in shopCodes)
        _Fact(
          '${context.l10n.detailShopCode}${_shop(code.scopeKey)}',
          printedGtin(code.code),
        ),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(product?.name ?? name, style: theme.textTheme.headlineSmall),
            if (product?.englishName case final english?)
              Padding(
                padding: const EdgeInsets.only(top: AppTheme.space1),
                child: Text(
                  english,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            if (tagPrice case final tag?) ...[
              const SizedBox(height: AppTheme.space3),
              _tagPriceBox(context, tag),
            ],
            if (facts.isNotEmpty) ...[
              const SizedBox(height: AppTheme.space3),
              const Divider(),
              const SizedBox(height: AppTheme.space1),
              ...facts,
            ],
          ],
        ),
      ),
    );
  }
}

/// What it costs in one country, currency and unit.
class PriceOverview extends StatelessWidget {
  const PriceOverview({
    super.key,
    required this.summary,
    required this.product,
    this.imperial = false,
  });

  /// Sizes in oz, lb and the like.
  final bool imperial;
  final PriceSummary summary;
  final Product? product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final currency = summary.currencyCode;
    final symbol = UnitType.fromWire(summary.unit).symbol;
    final per = symbol.isEmpty ? summary.unit : symbol;
    final count = summary.observationCount;
    final age = DateTime.now().difference(summary.latestObservedAt).inDays;
    final pack = packPrice(product, summary.unit, summary.medianUnitPrice);
    final shelf = summary.medianPrice;
    final size = formatSize(
      product?.quantity,
      product?.unit ?? UnitType.unknown,
      imperial: imperial,
    );
    // One item needs no size said: "2.39 EUR", not "2.39 EUR for 1 pcs".
    final one = product?.unit == UnitType.piece && product?.quantity == 1;
    String itemPrice(num value) => size.isEmpty || one
        ? '${formatAmount(value, currency)} $currency'
        : context.l10n.detailShelfFor(
            formatAmount(value, currency),
            currency,
            size,
          );
    final perUnit = context.l10n.trendPricePerUnit(
      formatAmount(summary.medianUnitPrice, currency),
      currency,
      per,
    );
    final onHero = scheme.onPrimaryContainer;
    final warning = TextStyle(color: scheme.tertiary);

    Widget tile(String label, String value, {String? unit}) => Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space3),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(value, style: theme.textTheme.titleLarge),
            if (unit != null)
              Text(
                unit,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );

    Widget pair(Widget left, Widget right) => Padding(
      padding: const EdgeInsets.only(top: AppTheme.space2),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppTheme.space2,
          children: [left, right],
        ),
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.space4),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.trendTypicalPrice(summary.countryCode),
                    style: theme.textTheme.labelLarge?.copyWith(color: onHero),
                  ),
                  // What is paid at the shelf leads; the unit price is beside it.
                  Text(
                    shelf != null ? itemPrice(shelf) : perUnit,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: onHero,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (shelf != null)
                    Text(
                      perUnit,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: onHero,
                      ),
                    )
                  else if (pack != null)
                    Text(
                      context.l10n.detailPerPack(
                        formatAmount(pack, currency),
                        currency,
                        size,
                      ),
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: onHero,
                      ),
                    ),
                ],
              ),
            ),
            pair(
              tile(
                context.l10n.detailLowest,
                formatAmount(
                  summary.lowestPrice ?? summary.lowestUnitPrice,
                  currency,
                ),
                unit: summary.lowestPrice == null
                    ? null
                    : '${formatAmount(summary.lowestUnitPrice, currency)} / $per',
              ),
              tile(
                context.l10n.detailHighest,
                formatAmount(
                  summary.highestPrice ?? summary.highestUnitPrice,
                  currency,
                ),
                unit: summary.highestPrice == null
                    ? null
                    : '${formatAmount(summary.highestUnitPrice, currency)} / $per',
              ),
            ),
            pair(
              tile(context.l10n.trendTitle, '$count'),
              tile(context.l10n.detailStores, '${summary.storeCount}'),
            ),
            const SizedBox(height: AppTheme.space2),
            _Fact(
              context.l10n.detailLatest,
              formatDateTime(context, summary.latestObservedAt),
            ),
            if (count < 5)
              Text(context.l10n.trendFewPrices(count), style: warning),
            if (age > 90)
              Text(context.l10n.trendOldPrices(age), style: warning),
            const SizedBox(height: AppTheme.space1),
            Text(
              context.l10n.detailRegularOnly,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What you paid: each of your saved prices, sales and deposits included.
class YourScans extends StatelessWidget {
  const YourScans({
    super.key,
    required this.scans,
    required this.read,
    required this.more,
  });

  final List<Capture> scans;

  /// How many of your saved prices were looked through, and whether there are
  /// older ones.
  final int read;
  final bool more;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    Widget scan(Capture c) {
      final currency = c.currencyCode ?? '';
      String money(num value) =>
          '${formatAmount(value, c.currencyCode)} $currency'.trim();
      return Padding(
        padding: const EdgeInsets.only(top: AppTheme.space3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.storeName, style: theme.textTheme.titleMedium),
                  Text(formatDateTime(context, c.observedAt), style: muted),
                  if (c.priceType != PriceType.unknown)
                    Text(c.priceType.label, style: muted),
                  if (c.depositAmount case final deposit? when deposit > 0)
                    Text(
                      '${context.l10n.entryDeposit}: ${money(deposit)}',
                      style: muted,
                    ),
                  if (c.unitPriceLabel case final label?)
                    Text(
                      context.l10n.detailLabelUnitPrice(money(label)),
                      style: muted,
                    ),
                ],
              ),
            ),
            const SizedBox(width: AppTheme.space2),
            if (c.price case final price?)
              Text(money(price), style: theme.textTheme.titleLarge),
          ],
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(context.l10n.trendsMine, style: theme.textTheme.titleSmall),
            for (final c in scans) scan(c),
            if (more)
              Padding(
                padding: const EdgeInsets.only(top: AppTheme.space3),
                child: Text(
                  context.l10n.detailScansNote(read),
                  style: theme.textTheme.bodySmall,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
