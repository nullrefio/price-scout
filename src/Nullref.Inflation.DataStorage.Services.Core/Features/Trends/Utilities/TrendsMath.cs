using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Utilities;

/// <summary>One product's prices of one month and price type, as sums of logarithms.</summary>
public record MonthRow(Guid ProductId, UnitConstants Unit, int Year, int Month, PriceTypeConstants PriceType, int Count, int Stores, double LogPrice, double LogQuantity);

/// <summary>One product's recent regular prices in one chain.</summary>
public record ChainRow(string Chain, Guid ProductId, UnitConstants Unit, int Count, double LogUnitPrice);

public record ProductRow(Guid Id, string Name, string? EnglishName, string? Brand);

public static class TrendsMath
{
    public const int Months = 24;
    public const int ChainMonths = 6;

    /// <summary>A figure resting on fewer stores than this is not shown.</summary>
    public const int MinStores = 3;

    public const int MinIndexProducts = 3;
    public const int MinChainPrices = 3;
    public const int MinChainProducts = 5;
    public const int TopCount = 5;
    public const int ShrunkShown = 20;

    public static int MonthNumber(DateTime date) => date.Year * 12 + date.Month - 1;

    public static DateTime MonthStart(int number) => new(number / 12, number % 12 + 1, 1, 0, 0, 0, DateTimeKind.Utc);

    /// <summary>A product in one month: the geometric means of its pack size and shelf price.</summary>
    private record Cell(int Month, double LogSize, double LogPrice, int Count, int Stores)
    {
        public double LogUnit => LogPrice - LogSize;
    }

    public static TrendsOverviewModel Overview(
        IReadOnlyList<MonthRow> rows,
        IReadOnlyList<ChainRow> chainRows,
        IReadOnlyDictionary<string, int> chainStores,
        IReadOnlyDictionary<Guid, ProductRow> products,
        int lastMonth)
    {
        var series = new Dictionary<Guid, (UnitConstants Unit, SortedList<int, Cell> Cells)>();
        foreach (var product in rows.Where(x => x.PriceType == PriceTypeConstants.Regular && products.ContainsKey(x.ProductId)).GroupBy(x => x.ProductId))
        {
            // A product measured two ways is read the way most of its prices are.
            var measured = product.GroupBy(x => UnitPrice.BaseUnit(x.Unit)).MaxBy(x => x.Sum(y => y.Count))!;
            var cells = new SortedList<int, Cell>();
            foreach (var month in measured.Where(x => BaseSize(x.Unit) is not null).GroupBy(x => x.Year * 12 + x.Month - 1))
            {
                var count = month.Sum(x => x.Count);
                var stores = Math.Min(month.Sum(x => x.Stores), count);
                if (stores >= MinStores)
                {
                    cells.Add(month.Key, new Cell(
                        month.Key,
                        month.Sum(x => x.LogQuantity + x.Count * Math.Log(BaseSize(x.Unit)!.Value)) / count,
                        month.Sum(x => x.LogPrice) / count,
                        count,
                        stores));
                }
            }

            if (cells.Count > 0)
            {
                series.Add(product.Key, (measured.First().Unit, cells));
            }
        }

        var categories = series.Keys.ToDictionary(x => x, x => ProductCategories.Of(products[x].EnglishName ?? products[x].Name));
        var model = new TrendsOverviewModel
        {
            PriceCount = rows.Sum(x => x.Count),
            // The products the prices are for: not only those with a trend yet (a trend needs 3 stores in a month).
            ProductCount = rows.Where(x => products.ContainsKey(x.ProductId)).Select(x => x.ProductId).Distinct().Count(),
        };

        var all = Index(ProductCategories.All, series.Values.Select(x => x.Cells).ToList(), lastMonth);
        if (all is not null)
        {
            model.Index.Add(all);
            model.Index.AddRange(categories.Values.Distinct().Order()
                .Select(category => Index(category, series.Where(x => categories[x.Key] == category).Select(x => x.Value.Cells).ToList(), lastMonth))
                .OfType<PriceIndexModel>()
                .OrderByDescending(x => x.ChangePercent));
        }

        var movers = new List<MoverModel>();
        foreach (var (id, (unit, cells)) in series)
        {
            // Three months against the same three a year before, to steady a thin month.
            var now = cells.Values.Where(x => x.Month > lastMonth - 3).ToList();
            var before = cells.Values.Where(x => x.Month > lastMonth - 15 && x.Month <= lastMonth - 12).ToList();
            if (now.Count > 0 && before.Count > 0)
            {
                movers.Add(Describe(new MoverModel
                {
                    ChangePercent = Percent(Math.Exp(now.Average(x => x.LogUnit) - before.Average(x => x.LogUnit))),
                    UnitPrice = Round(Math.Exp(now[^1].LogUnit), 2),
                }, products[id], unit));
            }
        }

        model.Risers = movers.Where(x => x.ChangePercent > 0).OrderByDescending(x => x.ChangePercent).ThenBy(x => x.Name).Take(TopCount).ToList();
        model.Fallers = movers.Where(x => x.ChangePercent < 0).OrderBy(x => x.ChangePercent).ThenBy(x => x.Name).Take(TopCount).ToList();

        var shrunk = series.Select(x => Shrunk(x.Value.Cells, products[x.Key], x.Value.Unit, lastMonth)).OfType<ShrunkProductModel>()
            .OrderByDescending(x => x.UnitPriceChangePercent).ThenBy(x => x.Name).ToList();
        model.ShrunkCount = shrunk.Count;
        model.Shrunk = shrunk.Take(ShrunkShown).ToList();

        model.Chains = Chains(chainRows, chainStores, series.ToDictionary(x => x.Key, x => (x.Value.Unit, x.Value.Cells.Values.Where(y => y.Month > lastMonth - ChainMonths).ToList())));

        model.Sales = rows.Where(x => categories.ContainsKey(x.ProductId))
            .GroupBy(x => categories[x.ProductId])
            .Where(x => x.Sum(y => y.Count) >= MinStores)
            .Select(x => new SaleShareModel
            {
                Category = x.Key,
                PriceCount = x.Sum(y => y.Count),
                Percent = Round(100.0 * x.Where(y => y.PriceType == PriceTypeConstants.Promotion).Sum(y => y.Count) / x.Sum(y => y.Count), 1),
            })
            .OrderByDescending(x => x.Percent).ThenBy(x => x.Category)
            .ToList();

        return model;
    }

    /// <summary>
    /// Each month moves by the geometric mean of what the products seen both that month and the one before did, so a product coming or going does not move it.
    /// </summary>
    private static PriceIndexModel? Index(string category, IReadOnlyList<SortedList<int, Cell>> products, int lastMonth)
    {
        var points = new List<(int Month, double Value)>();
        for (var month = lastMonth - Months + 1; month <= lastMonth; month++)
        {
            var moves = products
                .Where(x => x.ContainsKey(month) && x.ContainsKey(month - 1))
                // One product cannot move the whole figure by more than double or half in a month.
                .Select(x => Math.Clamp(x[month].LogUnit - x[month - 1].LogUnit, -Math.Log(2), Math.Log(2)))
                .ToList();
            if (moves.Count >= MinIndexProducts)
            {
                if (points.Count == 0)
                {
                    points.Add((month - 1, 100));
                }

                points.Add((month, points[^1].Value * Math.Exp(moves.Average())));
            }
        }

        if (points.Count < 2)
        {
            return null;
        }

        var last = points[^1];
        var from = points.First(x => x.Month >= last.Month - 12);
        return new PriceIndexModel
        {
            Category = category,
            ChangePercent = Percent(last.Value / from.Value),
            MonthsCompared = last.Month - from.Month,
            Points = points.Select(x => new IndexPointModel { Month = LocalDate.FromDateTime(MonthStart(x.Month)), Value = Round(x.Value, 2) }).ToList(),
        };
    }

    private static ShrunkProductModel? Shrunk(SortedList<int, Cell> cells, ProductRow product, UnitConstants unit, int lastMonth)
    {
        var year = cells.Values.Where(x => x.Month >= lastMonth - 12).ToList();
        if (year.Count < 2)
        {
            return null;
        }

        var size = year[^1].LogSize;
        var after = year.AsEnumerable().Reverse().TakeWhile(x => Math.Abs(x.LogSize - size) < 0.01).Take(3).ToList();
        var before = year.Take(Math.Min(3, year.Count - after.Count)).ToList();
        if (before.Count == 0)
        {
            return null;
        }

        var oldSize = before.Average(x => x.LogSize);
        var oldPrice = before.Average(x => x.LogPrice);
        var newPrice = after.Average(x => x.LogPrice);
        // At least 3% smaller, and no more than 3% cheaper on the shelf.
        if (size - oldSize > Math.Log(0.97) || newPrice - oldPrice < Math.Log(0.97))
        {
            return null;
        }

        return Describe(new ShrunkProductModel
        {
            OldSize = Round(Math.Exp(oldSize), 3),
            NewSize = Round(Math.Exp(size), 3),
            OldPrice = Round(Math.Exp(oldPrice), 2),
            NewPrice = Round(Math.Exp(newPrice), 2),
            UnitPriceChangePercent = Percent(Math.Exp(newPrice - size - (oldPrice - oldSize))),
            StoreCount = after.Max(x => x.Stores),
            PriceCount = before.Sum(x => x.Count) + after.Sum(x => x.Count),
        }, product, unit);
    }

    private static List<ChainPriceModel> Chains(
        IReadOnlyList<ChainRow> rows,
        IReadOnlyDictionary<string, int> chainStores,
        IReadOnlyDictionary<Guid, (UnitConstants Unit, List<Cell> Cells)> typical)
    {
        var usual = typical.Where(x => x.Value.Cells.Count > 0).ToDictionary(
            x => x.Key,
            x => (x.Value.Unit, LogUnit: x.Value.Cells.Sum(y => y.LogUnit * y.Count) / x.Value.Cells.Sum(y => y.Count)));

        return rows
            .Where(x => chainStores.GetValueOrDefault(x.Chain) >= MinStores)
            .GroupBy(x => x.Chain)
            .Select(chain =>
            {
                var gaps = chain
                    .Where(x => usual.TryGetValue(x.ProductId, out var u) && UnitPrice.BaseUnit(x.Unit) == UnitPrice.BaseUnit(u.Unit))
                    .GroupBy(x => x.ProductId)
                    .Where(x => x.Sum(y => y.Count) >= MinChainPrices)
                    .Select(x => x.Sum(y => y.LogUnitPrice - y.Count * Math.Log(BaseSize(y.Unit)!.Value)) / x.Sum(y => y.Count) - usual[x.Key].LogUnit)
                    .ToList();
                return gaps.Count < MinChainProducts ? null : new ChainPriceModel
                {
                    Chain = chain.Key,
                    DifferencePercent = Percent(Math.Exp(gaps.Average())),
                    ProductCount = gaps.Count,
                    StoreCount = chainStores[chain.Key],
                };
            })
            .OfType<ChainPriceModel>()
            .OrderBy(x => x.DifferencePercent).ThenBy(x => x.Chain)
            .ToList();
    }

    /// <summary>One of the unit, in kilograms, litres or pieces; null when it cannot be compared.</summary>
    private static double? BaseSize(UnitConstants unit) => UnitPrice.Calculate(1000m, 1m, unit) is { } price && price != 0 ? (double)(1000m / price) : null;

    private static T Describe<T>(T model, ProductRow product, UnitConstants unit) where T : TrendProductModel
    {
        model.ProductId = product.Id;
        model.Name = product.Name;
        model.EnglishName = product.EnglishName;
        model.Brand = product.Brand;
        model.Unit = UnitPrice.BaseUnit(unit);
        return model;
    }

    private static decimal Percent(double ratio) => Round((ratio - 1) * 100, 1);

    private static decimal Round(double value, int decimals) => Math.Round((decimal)value, decimals, MidpointRounding.AwayFromZero);
}
