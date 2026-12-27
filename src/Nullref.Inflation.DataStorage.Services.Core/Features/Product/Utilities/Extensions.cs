using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Product.Utilities;

public static class Extensions
{
    public static ProductModel ToModel(this DbEntity.Product item) => new()
    {
        ProductId = item.Id,
        Gtin = item.Gtin,
        Name = item.NameRaw,
        NameEn = item.NameEn,
        NameLanguage = item.NameLanguage,
        Brand = item.Brand,
        Quantity = item.Quantity,
        Unit = item.Unit,
    };
}
