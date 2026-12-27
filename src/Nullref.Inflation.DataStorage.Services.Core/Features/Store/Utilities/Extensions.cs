using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Store.Utilities;

public static class Extensions
{
    public static StoreModel ToModel(this DbEntity.Store item, TagTrust trust, CodeLookupSettings codes) => new()
    {
        StoreId = item.Id,
        Name = item.Name,
        Chain = item.Chain,
        Latitude = item.Latitude,
        Longitude = item.Longitude,
        CountryCode = item.CountryCode,
        ShelfCodeScope = item.ScopeKey(),
        TagBarcodeIsProductCode = trust.IsTrusted(item),
        CodeLookupScope = BridgeScope.Lookup(codes, item),
        State = item.State,
        Region = item.Region,
        City = item.City,
        Address = item.Address,
        PostalCode = item.PostalCode,
    };

    public static NearbyStoreModel ToNearbyModel(this DbEntity.Store item, double distanceMetres, TagTrust trust, CodeLookupSettings codes) => new()
    {
        StoreId = item.Id,
        Name = item.Name,
        Chain = item.Chain,
        City = item.City,
        Address = item.Address,
        PostalCode = item.PostalCode,
        State = item.State,
        Region = item.Region,
        CountryCode = item.CountryCode,
        ShelfCodeScope = item.ScopeKey(),
        TagBarcodeIsProductCode = trust.IsTrusted(item),
        CodeLookupScope = BridgeScope.Lookup(codes, item),
        ScanCount = item.ScanCount,
        DistanceMetres = Math.Round(distanceMetres, 1),
    };

    public static DbEntity.Store ToEntity(this StoreCreateModel model) => new()
    {
        Name = model.Name,
        Chain = model.Chain.EmptyIsNull(),
        Latitude = Math.Round(model.Latitude!.Value, GeoDistance.CoordinateDecimals),
        Longitude = Math.Round(model.Longitude!.Value, GeoDistance.CoordinateDecimals),
        CountryCode = model.CountryCode.ToUpperInvariant(),
        State = model.State.EmptyIsNull(),
        Region = model.Region.EmptyIsNull(),
        City = model.City,
        Source = StoreSourceConstants.User,
    };
}
