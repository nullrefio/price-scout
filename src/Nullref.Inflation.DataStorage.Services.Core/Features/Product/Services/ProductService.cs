using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Product.Services;

public interface IProductService
{
    [QueryMethod]
    Task<PaginatedResponseModel<ProductModel>> Get(ProductListQueryModel query);

    /// <summary>Finding nothing is an answer, not an error: the result is <c>InError</c> with no item.</summary>
    /// <param name="storeId">When given, a code that is not a known GTIN is also looked up as a shelf code in this store's scope.</param>
    [QueryMethod("Find")]
    Task<ResultModel<ProductModel>> Get(string code, Guid? storeId);

    [QueryMethod]
    Task<ListItemsModel<PriceTrendModel>> GetPriceTrend(Guid productId, PriceTrendQueryModel query);

    [QueryMethod]
    Task<ListItemsModel<PriceSummaryCountryModel>> GetPriceSummary(Guid productId);
}

/// <summary>Products and their prices are shared by all contributors.</summary>
[ScopedLifetime]
public class ProductService : ServiceBase, IProductService
{
    public ProductService(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration)
    {
    }

    public async Task<PaginatedResponseModel<ProductModel>> Get(ProductListQueryModel query)
    {
        query.Validate();

        return await _context.Product.AsNoTracking()
            .WhereContainsCi(_context.Database, query.Search?.Trim(), x => x.NameRaw, x => x.NameEn, x => x.Brand, x => x.Gtin)
            .Mapper(query, x => x.ToModel())
            .ApplySort()
            .ToPagedModel();
    }

    public async Task<ResultModel<ProductModel>> Get(string code, Guid? storeId)
    {
        DbEntity.Product? product = null;
        if (Gtin.TryNormalize(code, out var gtin))
        {
            product = await _context.Product.AsNoTracking().FirstOrDefaultAsync(x => x.Gtin == gtin);
        }

        if (product is null && storeId is { } id && !string.IsNullOrWhiteSpace(code))
        {
            var store = await _context.Store.AsNoTracking().FirstOrDefaultAsync(x => x.Id == id);
            if (store is not null)
            {
                var scopeKey = store.ScopeKey();
                var shelfCode = ShelfCodes.Normalize(code);
                product = await _context.ShelfCode.AsNoTracking()
                    .Where(x => x.ScopeKey == scopeKey && x.Code == shelfCode)
                    .Select(x => x.Product)
                    .FirstOrDefaultAsync();
            }
        }

        return product is null
            ? ResultModel<ProductModel>.Error("No product has this barcode or shelf code.")
            : ResultModel<ProductModel>.Found(product.ToModel());
    }

    /// <summary>Regular prices only. Countries, currencies and units are never mixed.</summary>
    public async Task<ListItemsModel<PriceTrendModel>> GetPriceTrend(Guid productId, PriceTrendQueryModel query)
    {
        query.Validate();

        if (!await _context.Product.AnyAsync(x => x.Id == productId))
        {
            throw new EntityNotFoundException(nameof(_context.Product));
        }

        var countryCode = query.CountryCode?.ToUpperInvariant();
        var observations = await _context.PriceObservation.AsNoTracking()
            .Where(x => x.ProductId == productId && x.PriceType == PriceTypeConstants.Regular)
            .WhereIf(!string.IsNullOrEmpty(countryCode), x => x.Store.CountryCode == countryCode)
            .WhereIf(!string.IsNullOrEmpty(query.Region), x => x.Store.Region == query.Region)
            .WhereIf(!string.IsNullOrEmpty(query.Area), x => (x.Store.State ?? x.Store.Region) == query.Area)
            .WhereIf(!string.IsNullOrEmpty(query.City), x => x.Store.City == query.City)
            .Select(x => new PricePoint(x.ContributorId, x.StoreId, x.ObservedAt, x.Price, x.CurrencyCode, x.Quantity, x.Unit, x.Store.CountryCode))
            .ToListAsync();

        var items = PriceStatistics.Monthly(observations);

        return new ListItemsModel<PriceTrendModel> { Items = items };
    }

    /// <summary>Regular prices only. Countries, currencies and units are never mixed.</summary>
    public async Task<ListItemsModel<PriceSummaryCountryModel>> GetPriceSummary(Guid productId)
    {
        if (!await _context.Product.AnyAsync(x => x.Id == productId))
        {
            throw new EntityNotFoundException(nameof(_context.Product));
        }

        var observations = await _context.PriceObservation.AsNoTracking()
            .Where(x => x.ProductId == productId && x.PriceType == PriceTypeConstants.Regular)
            .Select(x => new PricePoint(x.ContributorId, x.StoreId, x.ObservedAt, x.Price, x.CurrencyCode, x.Quantity, x.Unit, x.Store.CountryCode, x.Store.State ?? x.Store.Region))
            .ToListAsync();

        return new ListItemsModel<PriceSummaryCountryModel> { Items = PriceStatistics.Summary(observations) };
    }
}
