using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>Which catalog products a capture without a code might be: the same size and much the same words.</summary>
public static class ProductMatch
{
    public const int Limit = 2;

    private const double Enough = 0.6;

    public static async Task<List<ProductSuggestionModel>> Find(IQueryable<DbEntity.Product> products, CaptureModel capture)
    {
        if (capture is not { Quantity: > 0 and var quantity, Unit: { } unit } || string.IsNullOrWhiteSpace(capture.Name))
        {
            return [];
        }

        var (family, size) = Base(quantity, unit);
        // Within 1 %, since a US size converted to metric is not the round figure on a package.
        var (low, high) = (size * 0.99m, size * 1.01m);
        var near = await products
            .Where(x => (x.Unit == family.Small && x.Quantity >= low && x.Quantity <= high)
                || (x.Unit == family.Large && x.Quantity >= low / family.Factor && x.Quantity <= high / family.Factor))
            .Take(500)
            .ToListAsync();

        var wanted = new[] { Words(capture.Name, capture.Brand), Words(capture.NameEn, capture.Brand) };
        return
        [
            .. near
                .Where(x => Gtin.IsProductCode(x.Gtin))
                .Select(x => (Product: x, Score: wanted.SelectMany(w => new[] { Alike(w, Words(x.NameRaw, x.Brand)), Alike(w, Words(x.NameEn, x.Brand)) }).Max()))
                .Where(x => x.Score >= Enough)
                .OrderByDescending(x => x.Score)
                .Take(Limit)
                .Select(x => new ProductSuggestionModel
                {
                    ProductId = x.Product.Id,
                    Gtin = x.Product.Gtin,
                    Name = x.Product.NameRaw,
                    Brand = x.Product.Brand,
                    Quantity = x.Product.Quantity,
                    Unit = x.Product.Unit,
                }),
        ];
    }

    private static ((UnitConstants Small, UnitConstants Large, decimal Factor) Family, decimal Size) Base(decimal quantity, UnitConstants unit) => unit switch
    {
        UnitConstants.Gram => ((UnitConstants.Gram, UnitConstants.Kilogram, 1000m), quantity),
        UnitConstants.Kilogram => ((UnitConstants.Gram, UnitConstants.Kilogram, 1000m), quantity * 1000),
        UnitConstants.Millilitre => ((UnitConstants.Millilitre, UnitConstants.Litre, 1000m), quantity),
        UnitConstants.Litre => ((UnitConstants.Millilitre, UnitConstants.Litre, 1000m), quantity * 1000),
        _ => ((UnitConstants.Piece, UnitConstants.Piece, 1m), quantity),
    };

    private static HashSet<string> Words(string? name, string? brand)
        => string.IsNullOrWhiteSpace(name)
            ? []
            : [.. new string([.. $"{name} {brand}".ToLowerInvariant().Select(c => char.IsLetterOrDigit(c) ? c : ' ')]).Split(' ', StringSplitOptions.RemoveEmptyEntries).Where(x => x.Length > 1)];

    private static double Alike(HashSet<string> a, HashSet<string> b)
        => a.Count == 0 || b.Count == 0 ? 0 : (double)a.Intersect(b).Count() / a.Union(b).Count();
}
