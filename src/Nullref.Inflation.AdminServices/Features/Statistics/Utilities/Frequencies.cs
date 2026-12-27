using Nullref.Inflation.AdminServices.Features.Statistics.Models;

namespace Nullref.Inflation.AdminServices.Features.Statistics.Utilities;

/// <summary>Statistics over a frequency table (a value and how often it occurs), which the database can group, so that the rows themselves are never loaded.</summary>
public static class Frequencies
{
    public const int Decimals = 1;

    public static decimal? Average(IReadOnlyCollection<(int Value, int Count)> table)
    {
        var total = table.Sum(x => x.Count);
        return total == 0 ? null : Math.Round(table.Sum(x => (decimal)x.Value * x.Count) / total, Decimals, MidpointRounding.AwayFromZero);
    }

    public static decimal? Median(IReadOnlyCollection<(int Value, int Count)> table)
    {
        var total = table.Sum(x => x.Count);
        if (total == 0)
        {
            return null;
        }

        var sorted = table.OrderBy(x => x.Value).ToList();

        int At(int index)
        {
            var seen = 0;
            foreach (var (value, count) in sorted)
            {
                seen += count;
                if (index < seen)
                {
                    return value;
                }
            }

            return sorted[^1].Value;
        }

        return total % 2 == 1 ? At(total / 2) : (At((total / 2) - 1) + At(total / 2)) / 2m;
    }

    /// <summary>The table in named ranges, in the order given. Each range runs up to and including its upper bound.</summary>
    public static List<CountModel> Buckets(IReadOnlyCollection<(int Value, int Count)> table, params (string Label, int UpTo)[] ranges)
    {
        var from = int.MinValue;
        var result = new List<CountModel>();
        foreach (var (label, upTo) in ranges)
        {
            var above = from;
            result.Add(new CountModel { Label = label, Count = table.Where(x => x.Value > above && x.Value <= upTo).Sum(x => x.Count) });
            from = upTo;
        }

        return result;
    }
}
