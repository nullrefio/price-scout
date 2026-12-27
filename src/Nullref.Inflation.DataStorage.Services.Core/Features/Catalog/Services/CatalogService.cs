using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Services;

public interface ICatalogService
{
    [QueryMethod]
    Task<CatalogPageModel<CatalogProductModel>> GetProducts(CatalogQueryModel query);

    [QueryMethod]
    Task<CatalogPageModel<CatalogShelfCodeModel>> GetShelfCodes(CatalogQueryModel query);

    [QueryMethod]
    Task<CatalogPageModel<CodeBridgeModel>> GetCodeBridges(CatalogQueryModel query);
}

/// <summary>
/// The phone's copy of the catalog, paged by a keyset over (last-modified time, id). Only rows unchanged for <see cref="SettleWindow"/> are returned: a row stamped before a later one but committed after it would otherwise fall behind a cursor that has already passed its time.
/// </summary>
[ScopedLifetime]
public class CatalogService : ServiceBase, ICatalogService
{
    public static readonly TimeSpan SettleWindow = TimeSpan.FromMinutes(2);

    public CatalogService(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration)
    {
    }

    public async Task<CatalogPageModel<CatalogProductModel>> GetProducts(CatalogQueryModel query)
    {
        query.Validate();
        var (after, limit, settledBefore) = Window(query);

        var source = _context.Product.AsNoTracking().Where(x => x.ModifiedTimestamp < settledBefore);
        if (after is { } position)
        {
            // The first condition alone bounds an index range; the second drops the rows at that time already returned.
            source = source.Where(x => x.ModifiedTimestamp >= position.ModifiedTimestamp && (x.ModifiedTimestamp > position.ModifiedTimestamp || x.Id.CompareTo(position.Id) > 0));
        }

        var rows = await source
            .OrderBy(x => x.ModifiedTimestamp).ThenBy(x => x.Id)
            .Take(limit + 1)
            .Select(x => new
            {
                Position = new CatalogCursor(x.ModifiedTimestamp, x.Id),
                Item = new CatalogProductModel
                {
                    ProductId = x.Id,
                    Gtin = x.Gtin,
                    Name = x.NameRaw,
                    NameEn = x.NameEn,
                    Brand = x.Brand,
                    Quantity = x.Quantity,
                    Unit = x.Unit,
                    Grade = x.Grade,
                },
            })
            .ToListAsync();

        return Page(rows.Select(x => (x.Position, x.Item)).ToList(), limit, query.After);
    }

    public async Task<CatalogPageModel<CatalogShelfCodeModel>> GetShelfCodes(CatalogQueryModel query)
    {
        query.Validate();
        var (after, limit, settledBefore) = Window(query);

        var source = _context.ShelfCode.AsNoTracking().Where(x => x.ModifiedTimestamp < settledBefore);
        if (after is { } position)
        {
            source = source.Where(x => x.ModifiedTimestamp >= position.ModifiedTimestamp && (x.ModifiedTimestamp > position.ModifiedTimestamp || x.Id.CompareTo(position.Id) > 0));
        }

        var rows = await source
            .OrderBy(x => x.ModifiedTimestamp).ThenBy(x => x.Id)
            .Take(limit + 1)
            .Select(x => new
            {
                Position = new CatalogCursor(x.ModifiedTimestamp, x.Id),
                Item = new CatalogShelfCodeModel
                {
                    Code = x.Code,
                    ScopeKey = x.ScopeKey,
                    Gtin = x.Product.Gtin,
                    ProductId = x.ProductId,
                },
            })
            .ToListAsync();

        return Page(rows.Select(x => (x.Position, x.Item)).ToList(), limit, query.After);
    }

    public async Task<CatalogPageModel<CodeBridgeModel>> GetCodeBridges(CatalogQueryModel query)
    {
        query.Validate();
        var (after, limit, settledBefore) = Window(query);

        var source = _context.CodeBridge.AsNoTracking().Where(x => x.ModifiedTimestamp < settledBefore);
        if (after is { } position)
        {
            source = source.Where(x => x.ModifiedTimestamp >= position.ModifiedTimestamp && (x.ModifiedTimestamp > position.ModifiedTimestamp || x.Id.CompareTo(position.Id) > 0));
        }

        var rows = await source
            .OrderBy(x => x.ModifiedTimestamp).ThenBy(x => x.Id)
            .Take(limit + 1)
            .Select(x => new
            {
                Position = new CatalogCursor(x.ModifiedTimestamp, x.Id),
                Item = new CodeBridgeModel
                {
                    ScopeKey = x.ScopeKey,
                    Code = x.Code,
                    Gtin = x.Gtin,
                    Source = x.Source,
                    FetchedAt = x.FetchedAt,
                },
            })
            .ToListAsync();

        return Page(rows.Select(x => (x.Position, x.Item)).ToList(), limit, query.After);
    }

    private (CatalogCursor? After, int Limit, DateTime SettledBefore) Window(CatalogQueryModel query)
    {
        CatalogCursor? after = CatalogCursor.TryDecode(query.After, out var position) ? position : null;
        return (after, query.Limit ?? CatalogQueryModel.DefaultLimit, CurrentDate - SettleWindow);
    }

    /// <param name="rows">Up to one more than <paramref name="limit"/>; the extra row only says there is more.</param>
    private static CatalogPageModel<T> Page<T>(List<(CatalogCursor Position, T Item)> rows, int limit, string? after)
    {
        var page = rows.Take(limit).ToList();
        return new CatalogPageModel<T>
        {
            Items = page.Select(x => x.Item).ToList(),
            Cursor = page.Count > 0 ? page[^1].Position.Encode() : after.EmptyIsNull(),
            HasMore = rows.Count > limit,
        };
    }
}
