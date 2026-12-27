namespace Nullref.Inflation.StoreImport.Sources;

/// <summary>
/// One grocery place as a source gives it, before merging. Strings are trimmed, and empty ones are null.
/// </summary>
/// <param name="SourceId"><c>node/123</c>, <c>way/456</c> or <c>relation/789</c> for OpenStreetMap; the place id for Overture.</param>
/// <param name="Brand">OpenStreetMap <c>brand</c>; Overture <c>brand.names.primary</c>.</param>
/// <param name="Operator">OpenStreetMap <c>operator</c>. Overture has none.</param>
/// <param name="City">OpenStreetMap <c>addr:city</c>; Overture <c>addresses[1].locality</c>.</param>
/// <param name="StateCode">The ISO 3166-2 subdivision the place came from or names, such as <c>US-WA</c> or <c>WA</c>.</param>
/// <param name="Category">The source's own category: the OSM <c>shop</c> value or the Overture <c>taxonomy.primary</c>.</param>
/// <param name="Confidence">Overture's confidence, 0 to 1. Always 1 for OpenStreetMap.</param>
/// <param name="Street">OpenStreetMap <c>addr:street</c>, else <c>addr:place</c>, else the whole <c>addr:full</c>; Overture <c>addresses[1].freeform</c>, which already holds the house number.</param>
/// <param name="HouseNumber">OpenStreetMap <c>addr:housenumber</c>, only beside a street or place name.</param>
/// <param name="AddressState">OpenStreetMap <c>addr:state</c>. Trusted over <paramref name="StateCode"/> when it names a state of the country.</param>
/// <param name="PostalCode">OpenStreetMap <c>addr:postcode</c>; Overture <c>addresses[1].postcode</c>.</param>
public sealed record SourcePlace(
    StoreSourceConstants Source,
    string SourceId,
    string? Name,
    string? Brand,
    string? Operator,
    double Latitude,
    double Longitude,
    string? City,
    string? StateCode,
    string Category,
    double Confidence = 1d,
    string? Street = null,
    string? HouseNumber = null,
    string? PostalCode = null,
    string? AddressState = null)
{
    public static string? Clean(string? value) => string.IsNullOrWhiteSpace(value) ? null : value.Trim();

    /// <summary>A shop from OpenStreetMap tags, with its address.</summary>
    public static SourcePlace FromOpenStreetMap(string id, Func<string, string?> tag, string shop, double latitude, double longitude, string? stateCode)
    {
        var street = Clean(tag("addr:street")) ?? Clean(tag("addr:place"));
        return new SourcePlace(
            StoreSourceConstants.OpenStreetMap,
            id,
            Clean(tag("name")),
            Clean(tag("brand")),
            Clean(tag("operator")),
            latitude,
            longitude,
            Clean(tag("addr:city")),
            stateCode,
            shop,
            Street: street ?? Clean(tag("addr:full")),
            HouseNumber: street is null ? null : Clean(tag("addr:housenumber")),
            PostalCode: Clean(tag("addr:postcode")),
            AddressState: Clean(tag("addr:state"))?.ToUpperInvariant());
    }
}

/// <summary>An OpenStreetMap <c>place</c> node, used to give a store a city when neither source has one.</summary>
/// <param name="Kind">The <c>place</c> value: city, town, village or hamlet.</param>
/// <param name="StateCode">The ISO 3166-2 subdivision whose query returned it, when the download is split by subdivision.</param>
public sealed record PlaceNode(string Name, string Kind, double Latitude, double Longitude, string? StateCode);
