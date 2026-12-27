/// Everyone's prices added up, as `trends/overview` answers it.
class TrendsOverview {
  const TrendsOverview({
    required this.countryCode,
    required this.currencyCode,
    required this.countries,
    required this.priceCount,
    required this.productCount,
    required this.storeCount,
    required this.index,
    required this.risers,
    required this.fallers,
    required this.shrunkCount,
    required this.shrunk,
    required this.chains,
    required this.sales,
  });

  final String countryCode;
  final String currencyCode;
  final List<String> countries;
  final int priceCount;
  final int productCount;
  final int storeCount;

  /// "all" first, then the categories.
  final List<PriceIndex> index;
  final List<Mover> risers;
  final List<Mover> fallers;
  final int shrunkCount;
  final List<ShrunkProduct> shrunk;
  final List<ChainPrice> chains;
  final List<SaleShare> sales;

  factory TrendsOverview.fromJson(Map<String, dynamic> json) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) read) => [
      for (final item in (json[key] as List? ?? const []))
        read(item as Map<String, dynamic>),
    ];
    return TrendsOverview(
      countryCode: json['countryCode'] as String? ?? '',
      currencyCode: json['currencyCode'] as String? ?? '',
      countries: (json['countries'] as List? ?? const []).cast<String>(),
      priceCount: json['priceCount'] as int? ?? 0,
      productCount: json['productCount'] as int? ?? 0,
      storeCount: json['storeCount'] as int? ?? 0,
      index: list('index', PriceIndex.fromJson),
      risers: list('risers', Mover.fromJson),
      fallers: list('fallers', Mover.fromJson),
      shrunkCount: json['shrunkCount'] as int? ?? 0,
      shrunk: list('shrunk', ShrunkProduct.fromJson),
      chains: list('chains', ChainPrice.fromJson),
      sales: list('sales', SaleShare.fromJson),
    );
  }
}

class PriceIndex {
  const PriceIndex(
    this.category,
    this.changePercent,
    this.monthsCompared,
    this.points,
  );

  final String category;
  final num changePercent;
  final int monthsCompared;
  final List<IndexPoint> points;

  factory PriceIndex.fromJson(Map<String, dynamic> json) => PriceIndex(
    json['category'] as String,
    json['changePercent'] as num,
    json['monthsCompared'] as int,
    [
      for (final p in json['points'] as List)
        IndexPoint(
          DateTime.parse((p as Map<String, dynamic>)['month'] as String),
          p['value'] as num,
        ),
    ],
  );
}

class IndexPoint {
  const IndexPoint(this.month, this.value);

  final DateTime month;
  final num value;
}

/// The product a row of the trends is about.
class TrendProduct {
  const TrendProduct(this.id, this.name, this.brand, this.unit);

  final String id;
  final String name;
  final String? brand;
  final String unit;

  String get title => brand == null ? name : '$brand $name';

  factory TrendProduct.fromJson(Map<String, dynamic> json) => TrendProduct(
    json['productId'] as String,
    (json['englishName'] ?? json['name']) as String,
    json['brand'] as String?,
    json['unit'] as String,
  );
}

class Mover {
  const Mover(this.product, this.changePercent);

  final TrendProduct product;
  final num changePercent;

  factory Mover.fromJson(Map<String, dynamic> json) =>
      Mover(TrendProduct.fromJson(json), json['changePercent'] as num);
}

class ShrunkProduct {
  const ShrunkProduct({
    required this.product,
    required this.oldSize,
    required this.newSize,
    required this.oldPrice,
    required this.newPrice,
    required this.unitPriceChangePercent,
    required this.storeCount,
  });

  final TrendProduct product;
  final num oldSize;
  final num newSize;
  final num oldPrice;
  final num newPrice;
  final num unitPriceChangePercent;
  final int storeCount;

  factory ShrunkProduct.fromJson(Map<String, dynamic> json) => ShrunkProduct(
    product: TrendProduct.fromJson(json),
    oldSize: json['oldSize'] as num,
    newSize: json['newSize'] as num,
    oldPrice: json['oldPrice'] as num,
    newPrice: json['newPrice'] as num,
    unitPriceChangePercent: json['unitPriceChangePercent'] as num,
    storeCount: json['storeCount'] as int,
  );
}

class ChainPrice {
  const ChainPrice(this.chain, this.differencePercent);

  final String chain;

  /// Negative is cheaper.
  final num differencePercent;

  factory ChainPrice.fromJson(Map<String, dynamic> json) =>
      ChainPrice(json['chain'] as String, json['differencePercent'] as num);
}

class SaleShare {
  const SaleShare(this.category, this.percent);

  final String category;
  final num percent;

  factory SaleShare.fromJson(Map<String, dynamic> json) =>
      SaleShare(json['category'] as String, json['percent'] as num);
}
