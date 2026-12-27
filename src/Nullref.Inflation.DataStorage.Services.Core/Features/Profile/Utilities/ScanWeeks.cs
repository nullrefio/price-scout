namespace Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Utilities;

/// <summary>Weeks run Monday to Sunday in the scanner's own time.</summary>
public static class ScanWeeks
{
    /// <summary>The scans of the current week, and how many weeks in a row have had one. A week still running does not break the run before it has a scan.</summary>
    public static (int ThisWeek, int Streak) Count(IEnumerable<DateTime> localTimes, DateTime localNow)
    {
        var thisWeek = Monday(localNow);
        var weeks = localTimes.GroupBy(Monday).ToDictionary(x => x.Key, x => x.Count());

        var streak = 0;
        for (var week = weeks.ContainsKey(thisWeek) ? thisWeek : thisWeek.AddDays(-7); weeks.ContainsKey(week); week = week.AddDays(-7))
        {
            streak++;
        }

        return (weeks.GetValueOrDefault(thisWeek), streak);
    }

    private static DateTime Monday(DateTime time) => time.Date.AddDays(-(((int)time.DayOfWeek + 6) % 7));
}
