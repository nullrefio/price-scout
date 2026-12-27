using Nullref.Inflation.AdminServices.Features.Statistics.Models;

namespace Nullref.Inflation.AdminServices.Features.Statistics.Utilities;

public static class Extensions
{
    public static StatusCountsModel ToStatusCountsModel(this IReadOnlyDictionary<CaptureStatusConstants, int> counts) => new()
    {
        Accepted = counts.GetValueOrDefault(CaptureStatusConstants.Accepted),
        NeedsReview = counts.GetValueOrDefault(CaptureStatusConstants.NeedsReview) + counts.GetValueOrDefault(CaptureStatusConstants.AwaitingVerification),
        Rejected = counts.GetValueOrDefault(CaptureStatusConstants.Rejected),
        Pending = counts.GetValueOrDefault(CaptureStatusConstants.Pending),
    };
}
