using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Utilities;

public static class Extensions
{
    public static ProfileModel ToModel(this DbEntity.Contributor item, IReadOnlyDictionary<CaptureStatusConstants, int> statusCounts, int productCount, int storeCount, int sessionCount, int sessionScanCount, int scanningMinutes, (int ThisWeek, int Streak) weeks) => new()
    {
        ContributorId = item.Id,
        SignedUpAt = item.CreatedTimestamp.ToLocalDateTime(),
        CaptureCount = statusCounts.Values.Sum(),
        AcceptedCount = statusCounts.GetValueOrDefault(CaptureStatusConstants.Accepted),
        NeedsReviewCount = statusCounts.GetValueOrDefault(CaptureStatusConstants.NeedsReview) + statusCounts.GetValueOrDefault(CaptureStatusConstants.AwaitingVerification),
        PendingCount = statusCounts.GetValueOrDefault(CaptureStatusConstants.Pending),
        ProductCount = productCount,
        StoreCount = storeCount,
        SessionCount = sessionCount,
        SessionScanCount = sessionScanCount,
        ScanningMinutes = scanningMinutes,
        ScansThisWeek = weeks.ThisWeek,
        WeekStreak = weeks.Streak,
    };

    /// <summary>The change from the first month to the latest of one product's series.</summary>
    public static PriceChangeModel ToPriceChange(this IEnumerable<PriceTrendModel> series, Guid productId, string name)
    {
        var months = series.OrderBy(x => x.Month).ToList();
        var first = months[0];
        var latest = months[^1];
        return new PriceChangeModel
        {
            ProductId = productId,
            Name = name,
            CountryCode = latest.CountryCode,
            CurrencyCode = latest.CurrencyCode,
            Unit = latest.Unit,
            FirstMonth = first.Month,
            FirstUnitPrice = first.MedianUnitPrice,
            FirstPackSize = first.PackSize,
            LatestMonth = latest.Month,
            LatestUnitPrice = latest.MedianUnitPrice,
            LatestPackSize = latest.PackSize,
            ChangePercent = first.MedianUnitPrice == 0 ? 0 : Math.Round((latest.MedianUnitPrice - first.MedianUnitPrice) / first.MedianUnitPrice * 100, 1, MidpointRounding.AwayFromZero),
        };
    }
}
