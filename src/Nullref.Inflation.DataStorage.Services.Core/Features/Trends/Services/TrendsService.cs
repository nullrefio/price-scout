using Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Services;

public interface ITrendsService
{
    [QueryMethod]
    Task<ResultModel<TrendsOverviewModel>> GetOverview(TrendsQueryModel query);
}

/// <summary>Everyone's prices, added up. The database groups them by product and month; the rest is worked out here. See docs/trends-method.md.</summary>
[ScopedLifetime]
public class TrendsService : ServiceBase, ITrendsService
{
    private readonly ITrendsCache _cache;

    public TrendsService(IServiceConfiguration serviceConfiguration, ITrendsCache cache)
        : base(serviceConfiguration)
    {
        _cache = cache.ThrowIfArgumentNull();
    }

    public async Task<ResultModel<TrendsOverviewModel>> GetOverview(TrendsQueryModel query)
    {
        query.Validate();
        var country = query.CountryCode?.ToUpperInvariant() ?? string.Empty;
        return new ResultModel<TrendsOverviewModel> { Item = await _cache.GetOrAdd(country, () => Compute(country)) };
    }

    private async Task<TrendsOverviewModel> Compute(string country)
    {
        var markets = await _context.PriceObservation.AsNoTracking()
            .GroupBy(x => new { x.Store.CountryCode, x.CurrencyCode })
            .Select(g => new { g.Key.CountryCode, g.Key.CurrencyCode, Count = g.Count(), Latest = g.Max(x => x.ObservedAt) })
            .ToListAsync();
        var ordered = markets.OrderByDescending(x => x.Count).ThenBy(x => x.CountryCode).ToList();
        var market = ordered.FirstOrDefault(x => x.CountryCode == country) ?? ordered.FirstOrDefault();
        if (market is null)
        {
            return new TrendsOverviewModel();
        }

        var lastMonth = TrendsMath.MonthNumber(market.Latest);
        var since = TrendsMath.MonthStart(lastMonth - TrendsMath.Months + 1);
        var prices = _context.PriceObservation.AsNoTracking()
            .Where(x => x.CurrencyCode == market.CurrencyCode && x.Store.CountryCode == market.CountryCode)
            .Where(x => x.ObservedAt >= since && x.Price > 0 && x.Quantity > 0);

        var monthly = await prices
            .GroupBy(x => new { x.ProductId, x.Unit, x.ObservedAt.Year, x.ObservedAt.Month, x.PriceType })
            .Select(g => new MonthRow(
                g.Key.ProductId, g.Key.Unit, g.Key.Year, g.Key.Month, g.Key.PriceType, g.Count(),
                g.Select(x => x.StoreId).Distinct().Count(),
                g.Sum(x => Math.Log((double)x.Price)),
                g.Sum(x => Math.Log((double)x.Quantity))))
            .ToListAsync();

        var recent = TrendsMath.MonthStart(lastMonth - TrendsMath.ChainMonths + 1);
        var chainStores = await prices.Where(x => x.ObservedAt >= recent && x.Store.Chain != null)
            .Select(x => new { x.Store.Chain, x.StoreId }).Distinct()
            .GroupBy(x => x.Chain)
            .Select(g => new { Chain = g.Key, Stores = g.Count() })
            .ToListAsync();
        var chainRows = await prices.Where(x => x.ObservedAt >= recent && x.Store.Chain != null && x.PriceType == PriceTypeConstants.Regular)
            .GroupBy(x => new { x.Store.Chain, x.ProductId, x.Unit })
            .Select(g => new ChainRow(
                g.Key.Chain!, g.Key.ProductId, g.Key.Unit, g.Count(),
                g.Sum(x => Math.Log((double)x.Price) - Math.Log((double)x.Quantity))))
            .ToListAsync();

        var products = (await _context.Product.AsNoTracking()
                .Select(x => new ProductRow(x.Id, x.NameRaw, x.NameEn, x.Brand))
                .ToListAsync())
            .ToDictionary(x => x.Id);
        var storeCount = await prices.Select(x => x.StoreId).Distinct().CountAsync();

        var model = TrendsMath.Overview(
            monthly,
            chainRows,
            chainStores.ToDictionary(x => x.Chain!, x => x.Stores),
            products,
            lastMonth);
        model.CountryCode = market.CountryCode;
        model.CurrencyCode = market.CurrencyCode;
        model.Countries = ordered.Select(x => x.CountryCode).Distinct().ToList();
        model.StoreCount = storeCount;
        return model;
    }
}
