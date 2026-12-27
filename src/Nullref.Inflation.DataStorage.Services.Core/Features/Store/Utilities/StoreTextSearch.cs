namespace Nullref.Inflation.DataStorage.Services.Core.Features.Store.Utilities;

/// <summary>
/// Reads a typed store description such as <c>walmart, cairo, ga</c> as store name, city and state. The third part is a state (a US state may be its two-letter code), else a region or, for two letters, a country code; a fourth part is the country. Missing trailing parts match anything.
/// </summary>
public sealed record StoreTextSearch(string? Name, string? City, string? State, string? CountryCode)
{
    private static readonly Dictionary<string, string> s_countryNames = new(StringComparer.OrdinalIgnoreCase)
    {
        ["usa"] = "US",
        ["united states"] = "US",
        ["united states of america"] = "US",
        ["america"] = "US",
        ["uk"] = "GB",
        ["united kingdom"] = "GB",
        ["england"] = "GB",
        ["great britain"] = "GB",
        ["canada"] = "CA",
        ["estonia"] = "EE",
        ["latvia"] = "LV",
        ["germany"] = "DE",
        ["france"] = "FR",
        ["spain"] = "ES",
        ["italy"] = "IT",
    };

    public static StoreTextSearch Parse(string text)
    {
        var parts = text.Split(',', StringSplitOptions.TrimEntries).ToList();
        string? Part(int index) => index < parts.Count && parts[index].Length > 0 ? parts[index] : null;

        var state = Part(2);
        var country = Part(3) is { } named ? Country(named) : null;
        if (state is not null && UsStates.NameOf(state) is { } usState)
        {
            state = usState;
            country ??= "US";
        }

        return new(Part(0), Part(1), state, country);
    }

    private static string Country(string text)
        => s_countryNames.TryGetValue(text, out var code) ? code : text.ToUpperInvariant();
}
