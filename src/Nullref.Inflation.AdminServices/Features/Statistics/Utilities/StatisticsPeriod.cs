namespace Nullref.Inflation.AdminServices.Features.Statistics.Utilities;

/// <summary>Whole UTC days: <see cref="From"/> to <see cref="To"/> (exclusive), and the same number of days just before. With no number of days, everything up to the end of today.</summary>
public sealed record StatisticsPeriod(DateTime Today, DateTime? From, DateTime To, DateTime? PreviousFrom)
{
    public static StatisticsPeriod Create(DateTime now, int? days)
    {
        var today = now.Date;
        DateTime? from = days is { } count ? today.AddDays(1 - count) : null;
        return new StatisticsPeriod(today, from, today.AddDays(1), from?.AddDays(-days!.Value));
    }
}
