namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>Kroger</c> configuration section: Kroger's public Products API. The credentials belong in the untracked settings files.</summary>
public class KrogerSettings
{
    public const string SectionKey = "Kroger";

    public string ClientId { get; set; } = string.Empty;

    public string ClientSecret { get; set; } = string.Empty;

    public string BaseUrl { get; set; } = "https://api.kroger.com/v1/";

    /// <summary>The names Kroger's shops trade under. All are in the US.</summary>
    public List<string> Banners { get; set; } = [];

    public bool IsConfigured => ClientId.Length > 0 && ClientSecret.Length > 0;

    /// <summary>A US store whose chain or name begins with a banner as whole words.</summary>
    public bool Covers(string? chain, string? name, string? countryCode)
        => string.Equals(countryCode?.Trim(), "US", StringComparison.OrdinalIgnoreCase)
            && Banners.Any(x => Begins(chain, x) || Begins(name, x));

    private static bool Begins(string? text, string banner)
    {
        var value = text?.Trim() ?? string.Empty;
        var start = banner.Trim();
        return start.Length > 0
            && value.StartsWith(start, StringComparison.OrdinalIgnoreCase)
            && (value.Length == start.Length || !char.IsLetterOrDigit(value[start.Length]));
    }
}
