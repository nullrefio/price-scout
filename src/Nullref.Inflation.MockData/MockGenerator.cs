namespace Nullref.Inflation.MockData;

public record MockUser(Guid Id, string State, int Number);

public record MockScan(Guid CaptureId, Guid ObservationId, MockProduct Product, DateTime ObservedAt, decimal Price, PriceTypeConstants PriceType, decimal Quantity);

/// <summary>One visit to a store; it becomes a scan session.</summary>
public record MockVisit(Guid SessionId, MockUser User, MockStore Store, int UtcOffsetMinutes, IReadOnlyList<MockScan> Scans);

/// <summary>
/// Turns the frozen stores and the catalog into two years of visits. Nothing but the dates depends on <c>today</c>: everything is placed by month number and day of month, so monthly figures are the same on every run.
/// </summary>
public class MockGenerator
{
    public const int Months = 24;
    public const int UsersPerState = 2;
    public const int PrimaryVisits = 3;
    public const int OtherVisits = 3;
    private const int MinExtras = 18;
    private const int MaxExtras = 32;
    private const double TravelShare = 0.10;
    private const double PromotionShare = 0.03;
    private const double OftenOnSaleShare = 0.09;
    private const double PriceCut = 0.88;
    private const double CommonWeight = 3.0;

    // 1.0 is the national level. States not listed are at it.
    private static readonly Dictionary<string, double> StateFactors = new()
    {
        ["Hawaii"] = 1.18, ["Alaska"] = 1.15, ["California"] = 1.11, ["New York"] = 1.09, ["Massachusetts"] = 1.08, ["Washington"] = 1.06, ["New Jersey"] = 1.06, ["Connecticut"] = 1.05,
        ["Oregon"] = 1.04, ["Maryland"] = 1.04, ["Vermont"] = 1.04, ["Rhode Island"] = 1.03, ["New Hampshire"] = 1.03, ["Colorado"] = 1.02, ["Ohio"] = 0.97, ["Michigan"] = 0.97,
        ["Indiana"] = 0.95, ["Missouri"] = 0.95, ["Kansas"] = 0.95, ["Iowa"] = 0.95, ["Nebraska"] = 0.96, ["Texas"] = 0.95, ["Georgia"] = 0.96, ["Tennessee"] = 0.94,
        ["Kentucky"] = 0.94, ["South Carolina"] = 0.95, ["Louisiana"] = 0.94, ["Alabama"] = 0.93, ["Oklahoma"] = 0.92, ["Arkansas"] = 0.92, ["West Virginia"] = 0.93, ["Mississippi"] = 0.91,
    };

    private static readonly Dictionary<string, double> ChainFactors = new(StringComparer.OrdinalIgnoreCase)
    {
        ["ALDI"] = 0.87, ["WinCo Foods"] = 0.90, ["Save-A-Lot"] = 0.91, ["Walmart"] = 0.94, ["Costco"] = 0.93, ["H-E-B"] = 0.96, ["Food Lion"] = 0.97, ["Meijer"] = 0.97,
        ["Target"] = 1.02, ["Publix"] = 1.06, ["Safeway"] = 1.05, ["Sprouts Farmers Market"] = 1.08, ["Whole Foods Market"] = 1.15, ["Foodland"] = 1.07,
    };

    private readonly ILookup<string, MockStore> _storesByState;
    private readonly IReadOnlyList<MockStore> _stores;
    private readonly IReadOnlyList<MockProduct> _staples;
    private readonly IReadOnlyList<MockProduct> _extras;

    public MockGenerator(IReadOnlyList<MockStore> stores)
    {
        _stores = stores.OrderBy(x => x.State, StringComparer.Ordinal).ThenBy(x => x.SourceId, StringComparer.Ordinal).ToList();
        _storesByState = _stores.ToLookup(x => x.State);
        _staples = MockCatalog.Products.Where(x => x.Tier == MockProductTier.Staple).ToList();
        _extras = MockCatalog.Products.Where(x => x.Tier != MockProductTier.Staple).ToList();

        if (_storesByState.Any(x => x.Count() < UsersPerState + 2))
        {
            throw new InvalidOperationException("Each state needs at least four stores.");
        }

        Users = _storesByState.SelectMany(state => Enumerable.Range(0, UsersPerState).Select(n => new MockUser(Stable.Id($"user:{state.Key}:{n}"), state.Key, n))).ToList();
    }

    public IReadOnlyList<MockUser> Users { get; }

    public static DateTime MonthStart(DateTime today, int month) => new DateTime(today.Year, today.Month, 1, 0, 0, 0, DateTimeKind.Utc).AddMonths(month - Months);

    public IEnumerable<MockVisit> Visits(MockUser user, DateTime today)
    {
        var home = _storesByState[user.State].ToList();
        var primary = home[user.Number];
        var others = home.Where(x => x != primary).ToList();
        var away = _stores.Where(x => x.State != user.State).ToList();

        for (var month = 0; month < Months; month++)
        {
            var key = $"{user.State}:{user.Number}:{month}";
            var start = MonthStart(today, month);

            // Up to 27, so that the UTC time stays inside the month even in February.
            var days = Enumerable.Range(1, 27).OrderBy(d => Stable.Unit($"day:{key}:{d}")).Take(PrimaryVisits + OtherVisits).Order().ToList();
            var primaryDays = days.OrderBy(d => Stable.Unit($"primary:{key}:{d}")).Take(PrimaryVisits).ToHashSet();

            var staples = _staples.OrderBy(x => Stable.Unit($"staple:{key}:{x.Index}")).ToList();
            var extraCount = MinExtras + Stable.Next($"extras:{key}", MaxExtras - MinExtras + 1);
            var extras = _extras
                .OrderBy(x => -Math.Log(1 - Stable.Unit($"extra:{key}:{x.Index}")) / (x.Tier == MockProductTier.Common ? CommonWeight : 1.0))
                .Take(extraCount)
                .ToList();

            var primaryNumber = 0;
            var otherNumber = 0;
            foreach (var day in days)
            {
                var visitKey = $"{key}:{day}";
                MockStore store;
                List<MockProduct> basket;
                if (primaryDays.Contains(day))
                {
                    store = primary;
                    var number = primaryNumber++;
                    basket = staples.Where((_, i) => i % PrimaryVisits == number).ToList();
                }
                else
                {
                    store = Stable.Unit($"travel:{visitKey}") < TravelShare && away.Count > 0
                        ? away[Stable.Next($"away:{visitKey}", away.Count)]
                        : others[Stable.Next($"store:{visitKey}", others.Count)];
                    var number = otherNumber++;
                    basket = extras.Where((_, i) => i % OtherVisits == number).ToList();
                }

                var offset = (int)Math.Round(store.Longitude / 15.0) * 60;
                var arrived = start.AddDays(day - 1).AddHours(9).AddMinutes(Stable.Next($"time:{visitKey}", 600)).AddMinutes(-offset);
                var scans = basket.Select((product, i) =>
                {
                    var scanKey = $"{visitKey}:{product.Index}";
                    var promotion = product.Tier != MockProductTier.Staple && Stable.Unit($"promotion:{scanKey}") < (product.Category is "Snacks" or "Drinks" or "Frozen" ? OftenOnSaleShare : PromotionShare);
                    var price = Price(product, store, month);
                    if (promotion)
                    {
                        price = Math.Round(price * (decimal)Stable.Between($"discount:{scanKey}", 0.75, 0.85), 2);
                    }

                    return new MockScan(Stable.Id($"capture:{scanKey}"), Stable.Id($"observation:{scanKey}"), product, arrived.AddSeconds(i * 50), price, promotion ? PriceTypeConstants.Promotion : PriceTypeConstants.Regular, product.Size(month));
                }).ToList();

                yield return new MockVisit(Stable.Id($"session:{visitKey}"), user, store, offset, scans);
            }
        }
    }

    /// <summary>The shelf price of a product in one store in one month.</summary>
    public static decimal Price(MockProduct product, MockStore store, int month)
    {
        var price = product.BasePrice
            * StateFactors.GetValueOrDefault(store.State, 1.0)
            * ChainFactors.GetValueOrDefault(store.Chain, 1.0)
            * Stable.Between($"shelf:{store.SourceId}:{product.Index}", 0.98, 1.02)
            * Math.Pow(1 + product.AnnualRate, month / 12.0)
            // Dairy and drinks swing with the time of year.
            * (product.Category is "Dairy" or "Drinks" ? 1 + 0.015 * Math.Sin(2 * Math.PI * month / 12.0) : 1.0)
            * (month >= product.PriceCutMonth ? PriceCut : 1.0)
            * Stable.Between($"wobble:{store.SourceId}:{product.Index}:{month}", 0.992, 1.008);
        return Math.Round((decimal)price, 2, MidpointRounding.AwayFromZero);
    }
}
