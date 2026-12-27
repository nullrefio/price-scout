using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Utilities;
using Nullref.Inflation.StoreImport.Sources;

namespace Nullref.Inflation.StoreImport.Matching;

/// <summary>One store as the merged sources describe it. <see cref="Members"/> starts with <see cref="Primary"/>.</summary>
public sealed class MergedStore
{
    public MergedStore(SourcePlace primary)
    {
        Primary = primary;
        Members = [primary];
    }

    public SourcePlace Primary { get; }
    public List<SourcePlace> Members { get; }
    public string Name { get; set; } = string.Empty;
    public string CountryCode { get; set; } = string.Empty;
    public string? Chain { get; set; }
    public double Latitude { get; set; }
    public double Longitude { get; set; }
    public string City { get; set; } = string.Empty;
    public string? State { get; set; }
    public bool CityFromPlace { get; set; }
    public string? Address { get; set; }
    public string? PostalCode { get; set; }
}

/// <summary>What the merge did, for the run report.</summary>
public sealed class MergeReport
{
    public Dictionary<string, int> CategoryCounts { get; } = [];
    public Dictionary<string, int> Skipped { get; } = [];
    public int OpenStreetMapDuplicates { get; set; }
    public int OvertureMatchedToOpenStreetMap { get; set; }
    public int OvertureDuplicates { get; set; }
    public int CitiesFromPlaces { get; set; }
    public int ChainsFromOperator { get; set; }
    public int ChainSpellingsUnified { get; set; }

    public void Skip(string reason) => Skipped[reason] = Skipped.GetValueOrDefault(reason) + 1;

    public void Count(SourcePlace place)
    {
        var key = $"{place.Source}:{place.Category}";
        CategoryCounts[key] = CategoryCounts.GetValueOrDefault(key) + 1;
    }
}

/// <summary>
/// Merges OpenStreetMap shops and Overture places into one list of stores without duplicates.
/// OpenStreetMap is the primary record when both have a store; Overture fills a missing city or chain and adds the stores OpenStreetMap lacks. Duplicates inside one source are merged by the same rule.
/// </summary>
public sealed class StoreMerger
{
    /// <summary>An operator is taken as the chain only when it spells a brand that at least this many places of the run carry.</summary>
    public const int OperatorChainMinimumBrandCount = 3;

    /// <summary>A place with no brand takes its name as its chain when at least this many places of the run carry that name (or a brand that spells it) and the name is not generic.</summary>
    public const int NameChainMinimumCount = 5;

    /// <summary>The last word of a company's registered name: OÜ and AS in Estonia, LLC, Inc, Ltd and Corp in the US.</summary>
    private static readonly HashSet<string> s_legalForms = new(StringComparer.Ordinal) { "ou", "as", "llc", "inc", "ltd", "corp" };

    /// <summary>Endings of a locality that names a rural municipality: "vald" in Estonia, "pagasts" and "novads" in Latvia.</summary>
    private static readonly string[] s_municipalitySuffixes = [" vald", " pagasts", " novads"];

    private readonly CountryProfile _country;
    private readonly CityResolver _cities;
    private readonly Dictionary<string, string> _canonicalChain = new(StringComparer.Ordinal);
    private readonly Dictionary<string, int> _brandCount = new(StringComparer.Ordinal);
    private readonly Dictionary<string, string> _nameChains = new(StringComparer.Ordinal);

    public StoreMerger(CountryProfile country, CityResolver cities)
    {
        _country = country ?? throw new ArgumentNullException(nameof(country));
        _cities = cities ?? throw new ArgumentNullException(nameof(cities));
    }

    public MergeReport Report { get; } = new();

    public List<MergedStore> Merge(IEnumerable<SourcePlace> openStreetMap, IEnumerable<SourcePlace> overture)
    {
        var osm = Sane(openStreetMap).OrderByDescending(Richness).ThenBy(x => x.SourceId, StringComparer.Ordinal).ToList();
        var ovt = Sane(overture).OrderByDescending(x => x.Confidence).ThenBy(x => x.SourceId, StringComparer.Ordinal).ToList();
        LearnChains(osm, ovt);

        var stores = new List<MergedStore>();
        var grid = new SpatialGrid<MergedStore>();
        foreach (var place in osm)
        {
            var match = FindMatch(grid, place);
            if (match is null)
            {
                var store = new MergedStore(place);
                stores.Add(store);
                grid.Add(place.Latitude, place.Longitude, store);
            }
            else
            {
                match.Members.Add(place);
                Report.OpenStreetMapDuplicates++;
            }
        }

        foreach (var place in ovt)
        {
            var match = FindMatch(grid, place);
            if (match is null)
            {
                var store = new MergedStore(place);
                stores.Add(store);
                grid.Add(place.Latitude, place.Longitude, store);
            }
            else
            {
                match.Members.Add(place);
                if (match.Primary.Source == StoreSourceConstants.OpenStreetMap)
                {
                    Report.OvertureMatchedToOpenStreetMap++;
                }
                else
                {
                    Report.OvertureDuplicates++;
                }
            }
        }

        var resolved = new List<MergedStore>(stores.Count);
        foreach (var store in stores)
        {
            if (Resolve(store))
            {
                resolved.Add(store);
            }
        }

        return resolved;
    }

    /// <summary>The chain a place belongs to, in its canonical spelling: its brand, or its operator when that spells a known brand.</summary>
    public string? ChainOf(SourcePlace place)
    {
        if (place.Brand is not null)
        {
            return Canonical(place.Brand);
        }

        if (place.Operator is not null && NameKey.ChainKey(place.Operator) is { Length: > 0 } key && _brandCount.GetValueOrDefault(key) >= OperatorChainMinimumBrandCount)
        {
            return _canonicalChain[key];
        }

        return place.Name is not null && NameKey.ChainKey(place.Name) is { Length: > 0 } nameKey ? _nameChains.GetValueOrDefault(nameKey) : null;
    }

    /// <summary>A chain in the spelling OpenStreetMap uses most often for it, else the one Overture uses most often.</summary>
    public string Canonical(string chain)
    {
        var key = NameKey.ChainKey(chain);
        return key.Length > 0 && _canonicalChain.TryGetValue(key, out var canonical) ? canonical : chain;
    }

    /// <summary>
    /// Keeps a place that has a name or a brand and lies inside the country. An Overture place is also dropped when its name says it is closed, or when it has no brand and its name is a company's (ends in a legal form): those are offices and suppliers filed under a shop category.
    /// </summary>
    private IEnumerable<SourcePlace> Sane(IEnumerable<SourcePlace> places)
    {
        var seen = new HashSet<string>(StringComparer.Ordinal);
        foreach (var place in places)
        {
            if (!seen.Add(place.SourceId))
            {
                Report.Skip($"{place.Source}: returned twice (on a subdivision border)");
                continue;
            }

            if (place.Name is null && place.Brand is null)
            {
                Report.Skip($"{place.Source}: no name and no brand");
                continue;
            }

            if (!_country.Contains(place.Latitude, place.Longitude))
            {
                Report.Skip($"{place.Source}: outside the country's bounding area");
                continue;
            }

            if (place.Source == StoreSourceConstants.Overture && NameKey.Words(place.Name).Contains("closed"))
            {
                Report.Skip($"{place.Source}: name says closed");
                continue;
            }

            if (place.Source == StoreSourceConstants.Overture && place.Brand is null && NameKey.Words(place.Name) is { Count: > 1 } words && s_legalForms.Contains(words[^1]))
            {
                Report.Skip($"{place.Source}: name is a company (ends in a legal form), not a shop");
                continue;
            }

            Report.Count(place);
            yield return place;
        }
    }

    /// <summary>Richer OpenStreetMap records lead their duplicates: a name, a brand and a city each count.</summary>
    private static int Richness(SourcePlace place) => (place.Name is null ? 0 : 1) + (place.Brand is null ? 0 : 1) + (place.City is null ? 0 : 1);

    private void LearnChains(List<SourcePlace> osm, List<SourcePlace> overture)
    {
        LearnBrands(osm, overture);
        LearnNameChains(osm, overture);
    }

    /// <summary>Names that many shops share are chains even where no brand is tagged: "LaTS", "top!", "Aibe" in Latvia.</summary>
    private void LearnNameChains(List<SourcePlace> osm, List<SourcePlace> overture)
    {
        var unbranded = osm.Concat(overture).Where(x => x.Brand is null && x.Name is not null && !NameKey.IsGenericName(x.Name)).ToList();
        foreach (var group in unbranded.GroupBy(x => NameKey.ChainKey(x.Name)).Where(x => x.Key.Length > 0))
        {
            if (_canonicalChain.TryGetValue(group.Key, out var brand))
            {
                _nameChains[group.Key] = brand;
            }
            else if (group.Count() >= NameChainMinimumCount)
            {
                var spellings = group.Where(x => x.Source == StoreSourceConstants.OpenStreetMap).ToList();
                _nameChains[group.Key] = (spellings.Count > 0 ? spellings : group.ToList()).GroupBy(x => x.Name!, StringComparer.Ordinal).OrderByDescending(x => x.Count()).ThenBy(x => x.Key, StringComparer.Ordinal).First().Key;
            }
        }
    }

    private void LearnBrands(List<SourcePlace> osm, List<SourcePlace> overture)
    {
        foreach (var group in osm.Where(x => x.Brand is not null).Concat(overture.Where(x => x.Brand is not null)).GroupBy(x => NameKey.ChainKey(x.Brand)).Where(x => x.Key.Length > 0))
        {
            _brandCount[group.Key] = group.Count();
            var spellings = group.Where(x => x.Source == StoreSourceConstants.OpenStreetMap).ToList();
            if (spellings.Count == 0)
            {
                spellings = group.ToList();
            }

            _canonicalChain[group.Key] = spellings.GroupBy(x => x.Brand!, StringComparer.Ordinal).OrderByDescending(x => x.Count()).ThenBy(x => x.Key, StringComparer.Ordinal).First().Key;
            Report.ChainSpellingsUnified += group.Select(x => x.Brand!).Distinct(StringComparer.Ordinal).Count() - 1;
        }
    }

    private MergedStore? FindMatch(SpatialGrid<MergedStore> grid, SourcePlace place)
    {
        var chain = ChainOf(place);
        foreach (var (store, _) in grid.Near(place.Latitude, place.Longitude, StoreMatch.AreaSameNameMetres))
        {
            foreach (var member in store.Members)
            {
                var metres = GeoDistance.Metres(place.Latitude, place.Longitude, member.Latitude, member.Longitude);
                if (StoreMatch.IsSameStore(place.Name ?? place.Brand, chain, member.Name ?? member.Brand, ChainOf(member), metres, IsArea(place) || IsArea(member)))
                {
                    return store;
                }
            }
        }

        return null;
    }

    /// <summary>An OpenStreetMap way or relation: its position is the centre of an outline.</summary>
    public static bool IsArea(SourcePlace place)
        => place.Source == StoreSourceConstants.OpenStreetMap && !place.SourceId.StartsWith("node/", StringComparison.Ordinal);

    /// <summary>Fills a merged store's fields from its members. False when no city can be found at all.</summary>
    private bool Resolve(MergedStore store)
    {
        var primary = store.Primary;
        store.Name = Fit(primary.Name ?? primary.Brand!, DbEntity.Store.MaxLengthValues.Name)!;
        store.CountryCode = _country.Code;
        store.Latitude = primary.Latitude;
        store.Longitude = primary.Longitude;

        var chain = store.Members.Select(ChainOf).FirstOrDefault(x => x is not null);
        if (chain is not null && primary.Brand is null && store.Members.All(x => x.Brand is null))
        {
            Report.ChainsFromOperator++;
        }

        store.Chain = Fit(chain, DbEntity.Store.MaxLengthValues.Chain);

        // Members list OpenStreetMap before Overture, so Overture only fills what is missing.
        var addressed = store.Members.FirstOrDefault(x => x.Street is not null);
        store.Address = Fit(addressed is null ? null : StreetAddress(addressed), DbEntity.Store.MaxLengthValues.Address);
        store.PostalCode = Fit(addressed?.PostalCode ?? store.Members.Select(x => x.PostalCode).FirstOrDefault(x => x is not null), DbEntity.Store.MaxLengthValues.PostalCode);

        var city = store.Members.Where(x => x.Source == StoreSourceConstants.OpenStreetMap).Select(x => x.City).FirstOrDefault(x => x is not null)
            ?? store.Members.Where(x => x.Source == StoreSourceConstants.Overture).Select(x => x.City).FirstOrDefault(IsCity);
        var state = _country.HasStates ? store.Members.Select(x => _country.StateName(x.AddressState) ?? _country.StateName(x.StateCode)).FirstOrDefault(x => x is not null) : null;

        if (city is null || (_country.HasStates && state is null))
        {
            var place = _cities.Nearest(primary.Latitude, primary.Longitude);
            if (city is null && place is not null)
            {
                city = place.Name;
                store.CityFromPlace = true;
                Report.CitiesFromPlaces++;
            }

            if (_country.HasStates && state is null)
            {
                state = _country.StateName(place?.StateCode);
            }
        }

        if (city is null)
        {
            Report.Skip($"{primary.Source}: no city and no settlement nearby");
            return false;
        }

        store.City = Fit(city, DbEntity.Store.MaxLengthValues.City)!;
        store.State = Fit(state, DbEntity.Store.MaxLengthValues.State);
        return true;
    }

    /// <summary>Countries that write the house number before the street.</summary>
    private static readonly HashSet<string> s_numberFirst = new(StringComparer.Ordinal) { "US", "CA", "GB", "IE", "FR", "LU" };

    private string StreetAddress(SourcePlace place)
        => place.HouseNumber is null ? place.Street! : s_numberFirst.Contains(_country.Code) ? $"{place.HouseNumber} {place.Street}" : $"{place.Street} {place.HouseNumber}";

    /// <summary>
    /// False for a locality that names a rural municipality rather than a settlement. In Estonia Overture often gives the parish ("Saaremaa vald", "Rapla Vald"), where the app and OpenStreetMap give the town or village.
    /// </summary>
    public static bool IsCity(string? locality)
        => locality is not null && !s_municipalitySuffixes.Any(x => locality.EndsWith(x, StringComparison.OrdinalIgnoreCase));

    public static string? Fit(string? value, int maxLength) => value is null || value.Length <= maxLength ? value : value[..maxLength].TrimEnd();
}
