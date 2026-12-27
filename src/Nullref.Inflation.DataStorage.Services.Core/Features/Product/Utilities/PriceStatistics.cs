using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Product.Utilities;

/// <summary>One regular price as it was recorded.</summary>
public record PricePoint(Guid ContributorId, Guid StoreId, DateTime ObservedAt, decimal Price, string CurrencyCode, decimal Quantity, UnitConstants Unit, string CountryCode, string? Area = null);

public static class PriceStatistics
{
    public const int MedianDecimals = 4;
    public const int PackDecimals = 3;

    /// <summary>A price this many times above or below the usual one is questioned before it counts.</summary>
    public const decimal OutlierFactor = 3m;

    /// <summary>How many recorded prices make a usual one.</summary>
    public const int OutlierMinimumPrices = 3;

    public const int OutlierWindowDays = 180;

    public const int SummaryWindowDays = 180;

    public static decimal Median(IEnumerable<decimal> values)
    {
        var sorted = values.Order().ToList();
        var middle = sorted.Count / 2;
        return sorted.Count % 2 == 1 ? sorted[middle] : (sorted[middle - 1] + sorted[middle]) / 2;
    }

    /// <summary>A person who sends the same product from the same store several times in a day counts once, with the last of them.</summary>
    public static IEnumerable<PricePoint> OnePerShopperStoreDay(IEnumerable<PricePoint> points) => points
        .GroupBy(x => new { x.ContributorId, x.StoreId, x.ObservedAt.Date, x.CurrencyCode })
        .Select(x => x.MaxBy(y => y.ObservedAt)!);

    /// <summary>
    /// What the product costs now, per country, currency and unit, and in each area of the country. "Now" is the 180 days before the country's latest price, so a product last seen months ago still has an answer.
    /// </summary>
    public static List<PriceSummaryCountryModel> Summary(IEnumerable<PricePoint> points) => OnePerShopperStoreDay(points)
        .Select(x => new { Point = x, Unit = UnitPrice.BaseUnit(x.Unit), Value = UnitPrice.Calculate(x.Price, x.Quantity, x.Unit) })
        .Where(x => x.Value is not null)
        .GroupBy(x => new { x.Point.CountryCode, x.Point.CurrencyCode, x.Unit })
        .Select(group =>
        {
            var latest = group.Max(x => x.Point.ObservedAt);
            var recent = group.Where(x => x.Point.ObservedAt >= latest.AddDays(-SummaryWindowDays)).ToList();
            return new PriceSummaryCountryModel
            {
                CountryCode = group.Key.CountryCode,
                CurrencyCode = group.Key.CurrencyCode,
                Unit = group.Key.Unit,
                LatestObservedAt = latest.ToLocalDateTime(),
                ObservationCount = recent.Count,
                StoreCount = recent.Select(x => x.Point.StoreId).Distinct().Count(),
                MedianUnitPrice = Round(Median(recent.Select(x => x.Value!.Value))),
                LowestUnitPrice = Round(recent.Min(x => x.Value!.Value)),
                HighestUnitPrice = Round(recent.Max(x => x.Value!.Value)),
                MedianPrice = Round(Median(recent.Select(x => x.Point.Price))),
                LowestPrice = Round(recent.Min(x => x.Point.Price)),
                HighestPrice = Round(recent.Max(x => x.Point.Price)),
                LatestPrice = Round(group.MaxBy(x => x.Point.ObservedAt)!.Point.Price),
                Areas = recent
                    .Where(x => !string.IsNullOrWhiteSpace(x.Point.Area))
                    .GroupBy(x => x.Point.Area!)
                    .Select(area => new PriceSummaryAreaModel
                    {
                        Area = area.Key,
                        ObservationCount = area.Count(),
                        StoreCount = area.Select(x => x.Point.StoreId).Distinct().Count(),
                        MedianUnitPrice = Round(Median(area.Select(x => x.Value!.Value))),
                    })
                    .OrderByDescending(x => x.ObservationCount).ThenBy(x => x.Area)
                    .ToList(),
            };
        })
        .OrderByDescending(x => x.ObservationCount).ThenBy(x => x.CountryCode)
        .ToList();

    private static decimal Round(decimal value) => Math.Round(value, MedianDecimals, MidpointRounding.AwayFromZero);

    /// <summary>
    /// The median unit price and pack size of each month. A person who sends the same product from the same store several times in a day counts once, with the last of them. Countries, currencies and units are never mixed.
    /// </summary>
    public static List<PriceTrendModel> Monthly(IEnumerable<PricePoint> points) => OnePerShopperStoreDay(points)
        .Select(x => new { Point = x, Unit = UnitPrice.BaseUnit(x.Unit), Value = UnitPrice.Calculate(x.Price, x.Quantity, x.Unit) })
        .Where(x => x.Value is not null)
        .GroupBy(x => new { Month = new LocalDate(x.Point.ObservedAt.Year, x.Point.ObservedAt.Month, 1), x.Point.CountryCode, x.Point.CurrencyCode, x.Unit })
        .OrderBy(x => x.Key.Month).ThenBy(x => x.Key.CountryCode).ThenBy(x => x.Key.CurrencyCode).ThenBy(x => x.Key.Unit)
        .Select(x => new PriceTrendModel
        {
            Month = x.Key.Month,
            CountryCode = x.Key.CountryCode,
            CurrencyCode = x.Key.CurrencyCode,
            Unit = x.Key.Unit,
            MedianUnitPrice = Math.Round(Median(x.Select(y => y.Value!.Value)), MedianDecimals, MidpointRounding.AwayFromZero),
            PackSize = Math.Round(Median(x.Select(y => y.Point.Price / y.Value!.Value)), PackDecimals, MidpointRounding.AwayFromZero),
            ObservationCount = x.Count(),
        })
        .ToList();
}
