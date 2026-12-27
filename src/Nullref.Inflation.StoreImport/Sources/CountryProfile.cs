namespace Nullref.Inflation.StoreImport.Sources;

/// <summary>A latitude and longitude box. <see cref="MinLongitude"/> is never greater than <see cref="MaxLongitude"/>: a country across the antimeridian has one box on each side.</summary>
public sealed record GeoBox(double MinLatitude, double MaxLatitude, double MinLongitude, double MaxLongitude)
{
    public bool Contains(double latitude, double longitude)
        => latitude >= MinLatitude && latitude <= MaxLatitude && longitude >= MinLongitude && longitude <= MaxLongitude;
}

/// <summary>A subdivision the OpenStreetMap download is split by: its ISO 3166-2 code, and the name a store's <c>State</c> gets.</summary>
public sealed record Subdivision(string Code, string? StateName);

/// <summary>What the importer needs to know about a country.</summary>
public sealed class CountryProfile
{
    private CountryProfile(string code, IReadOnlyList<GeoBox> boxes, IReadOnlyList<Subdivision> subdivisions)
    {
        Code = code;
        Boxes = boxes;
        Subdivisions = subdivisions;
    }

    /// <summary>ISO 3166-1 alpha-2.</summary>
    public string Code { get; }

    /// <summary>The bounding areas a place must fall in. They also bound the Overture read.</summary>
    public IReadOnlyList<GeoBox> Boxes { get; }

    /// <summary>
    /// The parts the OpenStreetMap download is split into, one Overpass query each. A country small enough for one query has a single entry whose code is the country's own and whose state name is null.
    /// </summary>
    public IReadOnlyList<Subdivision> Subdivisions { get; }

    /// <summary>True when the download is split by ISO 3166-2 subdivision, and stores get a <c>State</c>.</summary>
    public bool HasStates => Subdivisions.Any(x => x.StateName is not null);

    public bool Contains(double latitude, double longitude) => Boxes.Any(x => x.Contains(latitude, longitude));

    /// <summary>The state name for an ISO 3166-2 code (<c>US-WA</c>) or a bare subdivision code (<c>WA</c>), or null.</summary>
    public string? StateName(string? code)
    {
        if (string.IsNullOrWhiteSpace(code) || !HasStates)
        {
            return null;
        }

        var trimmed = code.Trim().ToUpperInvariant();
        var full = trimmed.Contains('-') ? trimmed : $"{Code}-{trimmed}";
        return Subdivisions.FirstOrDefault(x => x.Code == full)?.StateName;
    }

    public static IReadOnlyList<string> Supported => All.Select(x => x.Code).ToList();

    /// <summary>Every country the importer knows: the first three imported by hand (EE, LV, US), then Europe and Canada. A country is added with one line in <see cref="Simple"/> or its own definition.</summary>
    public static IReadOnlyList<CountryProfile> All => s_all.Value;

    public static CountryProfile? Find(string? code)
    {
        var key = code?.Trim().ToUpperInvariant();
        return All.FirstOrDefault(x => x.Code == key);
    }

    private static readonly Lazy<IReadOnlyList<CountryProfile>> s_all = new(() =>
    [
        Estonia, Latvia, UnitedStates, Canada,
        Simple("AL", (39.6, 42.7, 19.2, 21.1)),
        Simple("AD", (42.4, 42.7, 1.4, 1.8)),
        Simple("AT", (46.3, 49.1, 9.5, 17.2)),
        Simple("BY", (51.2, 56.2, 23.1, 32.8)),
        Simple("BE", (49.4, 51.6, 2.5, 6.5)),
        Simple("BA", (42.5, 45.3, 15.7, 19.7)),
        Simple("BG", (41.2, 44.3, 22.3, 28.7)),
        Simple("HR", (42.3, 46.6, 13.4, 19.5)),
        Simple("CY", (34.5, 35.8, 32.2, 34.7)),
        Simple("CZ", (48.5, 51.1, 12.0, 18.9)),
        Simple("DK", (54.5, 57.8, 8.0, 15.3)),
        Simple("FI", (59.7, 70.2, 19.0, 31.7)),
        Simple("FR", (41.3, 51.2, -5.2, 9.7)),
        Simple("DE", (47.2, 55.1, 5.8, 15.1)),
        Simple("GR", (34.7, 41.8, 19.3, 29.7)),
        Simple("HU", (45.7, 48.7, 16.0, 22.9)),
        Simple("IS", (63.2, 66.6, -24.6, -13.4)),
        Simple("IE", (51.3, 55.5, -10.8, -5.9)),
        Simple("IT", (35.4, 47.2, 6.5, 18.6)),
        Simple("XK", (41.8, 43.3, 20.0, 21.9)),
        Simple("LI", (47.0, 47.3, 9.4, 9.7)),
        Simple("LT", (53.8, 56.5, 20.9, 26.9)),
        Simple("LU", (49.4, 50.2, 5.7, 6.6)),
        Simple("MT", (35.7, 36.1, 14.1, 14.6)),
        Simple("MD", (45.4, 48.5, 26.6, 30.2)),
        Simple("MC", (43.7, 43.8, 7.4, 7.5)),
        Simple("ME", (41.8, 43.6, 18.4, 20.4)),
        Simple("NL", (50.7, 53.6, 3.3, 7.3)),
        Simple("MK", (40.8, 42.4, 20.4, 23.1)),
        Simple("NO", (57.9, 71.3, 4.4, 31.3)),
        Simple("PL", (49.0, 54.9, 14.0, 24.2)),
        Simple("PT", (36.9, 42.2, -9.6, -6.1), (32.3, 33.2, -17.3, -16.2), (36.9, 39.8, -31.4, -24.9)),
        Simple("RO", (43.6, 48.3, 20.2, 29.8)),
        Simple("SM", (43.8, 44.0, 12.4, 12.6)),
        Simple("RS", (42.2, 46.2, 18.8, 23.1)),
        Simple("SK", (47.7, 49.7, 16.8, 22.6)),
        Simple("SI", (45.4, 46.9, 13.3, 16.7)),
        Simple("ES", (35.9, 43.9, -9.4, 4.4), (27.6, 29.5, -18.2, -13.3), (35.2, 35.4, -3.1, -2.9)),
        Simple("SE", (55.3, 69.1, 10.9, 24.2)),
        Simple("CH", (45.8, 47.9, 5.9, 10.6)),
        Simple("UA", (44.3, 52.4, 22.1, 40.3)),
        Simple("GB", (49.8, 61.0, -8.7, 1.8)),
    ]);

    /// <summary>A country downloaded in one Overpass query, with no states. The boxes are generous: both sources also filter by country code, so a box that reaches into a neighbour only costs a little more reading.</summary>
    private static CountryProfile Simple(string code, params (double MinLatitude, double MaxLatitude, double MinLongitude, double MaxLongitude)[] boxes)
        => new(code, boxes.Select(x => new GeoBox(x.MinLatitude, x.MaxLatitude, x.MinLongitude, x.MaxLongitude)).ToList(), [new Subdivision(code, null)]);

    /// <summary>The ten provinces and three territories, by their English names as Android's geocoder gives them.</summary>
    public static readonly CountryProfile Canada = new(
        "CA",
        [new GeoBox(41.6, 83.2, -141.1, -52.5)],
        [
            new Subdivision("CA-AB", "Alberta"),
            new Subdivision("CA-BC", "British Columbia"),
            new Subdivision("CA-MB", "Manitoba"),
            new Subdivision("CA-NB", "New Brunswick"),
            new Subdivision("CA-NL", "Newfoundland and Labrador"),
            new Subdivision("CA-NS", "Nova Scotia"),
            new Subdivision("CA-NT", "Northwest Territories"),
            new Subdivision("CA-NU", "Nunavut"),
            new Subdivision("CA-ON", "Ontario"),
            new Subdivision("CA-PE", "Prince Edward Island"),
            new Subdivision("CA-QC", "Quebec"),
            new Subdivision("CA-SK", "Saskatchewan"),
            new Subdivision("CA-YT", "Yukon"),
        ]);

    /// <summary>The box overlaps Estonia, Lithuania, Belarus and Russia; both sources also filter by country code, so only Latvian places are kept.</summary>
    public static readonly CountryProfile Latvia = new("LV", [new GeoBox(55.60, 58.10, 20.90, 28.30)], [new Subdivision("LV", null)]);

    public static readonly CountryProfile Estonia = new("EE", [new GeoBox(57.50, 59.95, 21.50, 28.30)], [new Subdivision("EE", null)]);

    /// <summary>
    /// The 50 states and the District of Columbia. State names are the full English names, as Android's geocoder gives them in <c>administrativeArea</c>, so imported stores agree with stores a person adds. Territories have their own ISO 3166-1 codes and are not part of US.
    /// </summary>
    public static readonly CountryProfile UnitedStates = new(
        "US",
        [
            new GeoBox(24.30, 49.50, -125.00, -66.80),
            new GeoBox(51.00, 71.60, -180.00, -129.90),
            new GeoBox(51.00, 53.10, 172.00, 180.00),
            new GeoBox(18.80, 22.40, -160.60, -154.60),
        ],
        [
            new Subdivision("US-AL", "Alabama"),
            new Subdivision("US-AK", "Alaska"),
            new Subdivision("US-AZ", "Arizona"),
            new Subdivision("US-AR", "Arkansas"),
            new Subdivision("US-CA", "California"),
            new Subdivision("US-CO", "Colorado"),
            new Subdivision("US-CT", "Connecticut"),
            new Subdivision("US-DE", "Delaware"),
            new Subdivision("US-DC", "District of Columbia"),
            new Subdivision("US-FL", "Florida"),
            new Subdivision("US-GA", "Georgia"),
            new Subdivision("US-HI", "Hawaii"),
            new Subdivision("US-ID", "Idaho"),
            new Subdivision("US-IL", "Illinois"),
            new Subdivision("US-IN", "Indiana"),
            new Subdivision("US-IA", "Iowa"),
            new Subdivision("US-KS", "Kansas"),
            new Subdivision("US-KY", "Kentucky"),
            new Subdivision("US-LA", "Louisiana"),
            new Subdivision("US-ME", "Maine"),
            new Subdivision("US-MD", "Maryland"),
            new Subdivision("US-MA", "Massachusetts"),
            new Subdivision("US-MI", "Michigan"),
            new Subdivision("US-MN", "Minnesota"),
            new Subdivision("US-MS", "Mississippi"),
            new Subdivision("US-MO", "Missouri"),
            new Subdivision("US-MT", "Montana"),
            new Subdivision("US-NE", "Nebraska"),
            new Subdivision("US-NV", "Nevada"),
            new Subdivision("US-NH", "New Hampshire"),
            new Subdivision("US-NJ", "New Jersey"),
            new Subdivision("US-NM", "New Mexico"),
            new Subdivision("US-NY", "New York"),
            new Subdivision("US-NC", "North Carolina"),
            new Subdivision("US-ND", "North Dakota"),
            new Subdivision("US-OH", "Ohio"),
            new Subdivision("US-OK", "Oklahoma"),
            new Subdivision("US-OR", "Oregon"),
            new Subdivision("US-PA", "Pennsylvania"),
            new Subdivision("US-RI", "Rhode Island"),
            new Subdivision("US-SC", "South Carolina"),
            new Subdivision("US-SD", "South Dakota"),
            new Subdivision("US-TN", "Tennessee"),
            new Subdivision("US-TX", "Texas"),
            new Subdivision("US-UT", "Utah"),
            new Subdivision("US-VT", "Vermont"),
            new Subdivision("US-VA", "Virginia"),
            new Subdivision("US-WA", "Washington"),
            new Subdivision("US-WV", "West Virginia"),
            new Subdivision("US-WI", "Wisconsin"),
            new Subdivision("US-WY", "Wyoming"),
        ]);
}
