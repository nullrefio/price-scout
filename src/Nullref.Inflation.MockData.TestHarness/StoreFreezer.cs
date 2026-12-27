using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Nullref.Inflation.DataStorage;

namespace Nullref.Inflation.MockData.TestHarness;

/// <summary>
/// Picks the stores the mock data uses from the imported store data and writes them to a file that is checked in. Run it only to change the choice: it changes what every later seed produces.
/// </summary>
public static class StoreFreezer
{
    private static readonly string[] Chains =
    [
        "Walmart", "Kroger", "Safeway", "ALDI", "Publix", "Target", "Costco", "H-E-B", "Albertsons", "Meijer", "Food Lion", "Whole Foods Market", "Trader Joe's", "Hy-Vee", "WinCo Foods",
        "Giant Eagle", "ShopRite", "Stop & Shop", "Save-A-Lot", "Fred Meyer", "Sprouts Farmers Market", "Foodland", "Carrs",
    ];

    // Counters of a chain that are not its grocery store.
    private static readonly string[] NotAStore = ["Pharmacy", "Auto", "Gas", "Fuel", "Tire", "Optical", "Vision", "Money", "Photo", "Liquor", "Wine", "Bakery", "Deli", "Pickup", "Distribution", "Express"];

    public static async Task Freeze(DataContext context, string file)
    {
        var rows = await context.Store.AsNoTracking()
            .Where(x => x.CountryCode == "US" && x.State != null && x.State != "District of Columbia" && x.Chain != null && Chains.Contains(x.Chain) && x.SourceId != null && x.City != "")
            .ToListAsync();
        var candidates = rows
            .Where(x => x.Name.StartsWith(x.Chain!.Split(' ')[0], StringComparison.OrdinalIgnoreCase))
            .Where(x => !NotAStore.Any(word => x.Name.Contains(word, StringComparison.OrdinalIgnoreCase)))
            .Select(x => new MockStore(x.State!, x.City, x.Name, Chains.First(c => c.Equals(x.Chain, StringComparison.OrdinalIgnoreCase)), x.Latitude, x.Longitude, x.Source, x.SourceId!))
            .ToList();

        var chosen = new List<MockStore>();
        foreach (var state in candidates.GroupBy(x => x.State).OrderBy(x => x.Key, StringComparer.Ordinal))
        {
            // The cities with the widest choice of chains first, one store of each chain in each.
            var cities = state.GroupBy(x => x.City)
                .OrderByDescending(x => x.Select(y => y.Chain).Distinct().Count())
                .ThenByDescending(x => x.Count())
                .ThenBy(x => x.Key, StringComparer.Ordinal);
            chosen.AddRange(cities
                .SelectMany(city => city.GroupBy(x => x.Chain)
                    .Select(chain => chain.OrderBy(x => x.Source).ThenBy(x => x.SourceId, StringComparer.Ordinal).First())
                    .OrderBy(x => x.Chain, StringComparer.Ordinal))
                .Take(MockStores.PerState));
        }

        await File.WriteAllTextAsync(file, JsonSerializer.Serialize(chosen, MockStores.Json).ReplaceLineEndings("\r\n") + "\r\n");
        Console.WriteLine($"{chosen.Count} stores in {chosen.Select(x => x.State).Distinct().Count()} states written to {file}");
    }
}
