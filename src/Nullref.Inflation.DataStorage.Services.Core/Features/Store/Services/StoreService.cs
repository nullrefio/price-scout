using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using System.Globalization;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Store.Services;

public interface IStoreService
{
    [QueryMethod]
    Task<ListItemsModel<NearbyStoreModel>> GetNearby(NearbyStoreQueryModel query);

    [CommandMethod]
    Task<StoreModel> Create(StoreCreateModel model);
}

[ScopedLifetime]
public class StoreService : ServiceBase, IStoreService
{
    public const double DuplicateRadiusMetres = 75;
    public const int NearbyMaxItems = 50;

    private readonly TagBarcodeSettings _tags;
    private readonly CodeLookupSettings _codes;

    public StoreService(IServiceConfiguration serviceConfiguration, TagBarcodeSettings? tags = null, CodeLookupSettings? codes = null)
        : base(serviceConfiguration)
    {
        _tags = tags ?? new TagBarcodeSettings();
        _codes = codes ?? new CodeLookupSettings();
    }

    public async Task<ListItemsModel<NearbyStoreModel>> GetNearby(NearbyStoreQueryModel query)
    {
        query.Validate();

        var stores = query.Anywhere
            ? await Anywhere(query.Search!, NearbyMaxItems)
            : await Within(query.Latitude!.Value, query.Longitude!.Value, query.RadiusMetres ?? NearbyStoreQueryModel.DefaultRadiusMetres, query.Search?.Trim(), NearbyMaxItems, query.MostScannedFirst);
        var trust = await TagTrust.Load(_context, _tags);
        return new ListItemsModel<NearbyStoreModel>
        {
            Items = stores.Select(x => x.Store.ToNearbyModel(x.Metres, trust, _codes)).ToList(),
        };
    }

    /// <summary>Stores matching <c>name, city, state or country, country</c>, most scanned first and then by name. The distance is not known and is returned as 0.</summary>
    private async Task<List<(DbEntity.Store Store, double Metres)>> Anywhere(string search, int take)
    {
        var parts = StoreTextSearch.Parse(search);
        var query = _context.Store.AsNoTracking().WhereContainsCi(_context.Database, parts.Name, x => x.Name, x => x.Chain);
        query = query.WhereContainsCi(_context.Database, parts.City, x => x.City);
        var country = parts.CountryCode;
        if (parts.State is not null)
        {
            // Two letters that are not a US state ("tesco, london, gb") name a country.
            if (parts.State.Length == 2 && UsStates.NameOf(parts.State) is null && country is null)
            {
                country = parts.State.ToUpperInvariant();
            }
            else
            {
                query = query.WhereContainsCi(_context.Database, parts.State, x => x.State, x => x.Region);
            }
        }

        if (country is not null)
        {
            query = query.Where(x => x.CountryCode == country);
        }

        var found = await query.OrderByDescending(x => x.ScanCount).ThenBy(x => x.Name).Take(take).ToListAsync();
        return found.Select(x => (Store: x, Metres: 0d)).ToList();
    }

    /// <summary>A store with the same name close by is returned instead of a duplicate, so the app can safely repeat the call.</summary>
    public async Task<StoreModel> Create(StoreCreateModel model)
    {
        model.Validate();
        await GetCallerContributorId();

        var nearby = await Within(model.Latitude!.Value, model.Longitude!.Value, DuplicateRadiusMetres, search: null, NearbyMaxItems);
        var existing = nearby.FirstOrDefault(x => IsSameName(x.Store.Name, model.Name));
        if (existing.Store is not null)
        {
            return existing.Store.ToModel(await TagTrust.Load(_context, _tags), _codes);
        }

        var store = model.ToEntity();
        _context.Store.Add(store);
        await _context.SaveChangesAsync();
        return store.ToModel(await TagTrust.Load(_context, _tags), _codes);
    }

    /// <summary>Matches the database collation, which ignores case and accents.</summary>
    private static bool IsSameName(string first, string second)
        => CultureInfo.InvariantCulture.CompareInfo.Compare(first, second, CompareOptions.IgnoreCase | CompareOptions.IgnoreNonSpace) == 0;

    /// <summary>
    /// Up to <paramref name="take"/> stores within <paramref name="radiusMetres"/>, nearest first, or most scanned first and then nearest. A wide radius can hold many thousands, so the database orders the box (by a flat-earth distance) and returns only the head of it; the great-circle distance then decides.
    /// </summary>
    private async Task<List<(DbEntity.Store Store, double Metres)>> Within(double latitude, double longitude, double radiusMetres, string? search, int take, bool mostScannedFirst = false)
    {
        var box = GeoDistance.BoundingBox(latitude, longitude, radiusMetres);
        var query = _context.Store.AsNoTracking().Where(x => x.Latitude >= box.MinLatitude && x.Latitude <= box.MaxLatitude);
        query = box.MinLongitude <= box.MaxLongitude
            ? query.Where(x => x.Longitude >= box.MinLongitude && x.Longitude <= box.MaxLongitude)
            : query.Where(x => x.Longitude >= box.MinLongitude || x.Longitude <= box.MaxLongitude);
        query = query.WhereContainsCi(_context.Database, search, x => x.Name);

        // A degree of longitude is shorter than one of latitude; squared, because both offsets are.
        var cosine = Math.Cos(latitude * Math.PI / 180d);
        var longitudeWeight = cosine * cosine;
        var ranked = query.OrderByDescending(x => mostScannedFirst ? x.ScanCount : 0);
        var head = ranked.ThenBy(x =>
            ((x.Latitude - latitude) * (x.Latitude - latitude))
            + (longitudeWeight
                * (x.Longitude - longitude > 180 ? x.Longitude - longitude - 360 : x.Longitude - longitude < -180 ? x.Longitude - longitude + 360 : x.Longitude - longitude)
                * (x.Longitude - longitude > 180 ? x.Longitude - longitude - 360 : x.Longitude - longitude < -180 ? x.Longitude - longitude + 360 : x.Longitude - longitude)))
            .Take(take * 2);

        return (await head.ToListAsync())
            .Select(x => (Store: x, Metres: GeoDistance.Metres(latitude, longitude, x.Latitude, x.Longitude)))
            .Where(x => x.Metres <= radiusMetres)
            .OrderByDescending(x => mostScannedFirst ? x.Store.ScanCount : 0)
            .ThenBy(x => x.Metres)
            .Take(take)
            .ToList();
    }
}
