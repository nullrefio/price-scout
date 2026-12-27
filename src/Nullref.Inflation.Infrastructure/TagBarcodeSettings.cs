namespace Nullref.Inflation.Infrastructure;

/// <summary>A chain in one country whose shelf tags have been seen to print the product's own barcode.</summary>
public class VerifiedTagChain
{
    public string Chain { get; set; } = string.Empty;

    /// <summary>ISO 3166-1 alpha-2.</summary>
    public string CountryCode { get; set; } = string.Empty;
}

/// <summary>When a chain that is not listed becomes trusted from what contributors verified.</summary>
public class TagBarcodeAutoTrust
{
    /// <summary>Never read as less than one. One verified capture with the same valid code on the tag and on the package is enough (decided 2026-12-18); it was five.</summary>
    public int MinMatches { get; set; } = 1;

    /// <summary>Mismatches as a share of all evidence.</summary>
    public double MaxMismatchRate { get; set; } = 0.10;

    /// <summary>One while there is a single tester. Raise it as contributors join.</summary>
    public int MinContributors { get; set; } = 1;

    public int MatchesNeeded => Math.Max(1, MinMatches);

    public bool IsMet(int matches, int mismatches, int contributors)
        => matches >= MatchesNeeded
            && mismatches <= MaxMismatchRate * (matches + mismatches)
            && contributors >= MinContributors;
}

/// <summary>Bound from the <c>TagBarcodes</c> configuration section. A chain that is not listed is verified only by evidence.</summary>
public class TagBarcodeSettings
{
    public const string SectionKey = "TagBarcodes";

    public List<VerifiedTagChain> VerifiedChains { get; set; } = [];

    public TagBarcodeAutoTrust AutoTrust { get; set; } = new();

    /// <summary>
    /// The listed chain must begin the store's chain or its name as whole words, ignoring case: "Rimi" takes "Rimi Express" and "Rimi Hyper", not "Rimini". The country must match.
    /// </summary>
    public bool IsVerified(string? chain, string? name, string? countryCode)
        => VerifiedChains.Any(x =>
            string.Equals(x.CountryCode.Trim(), countryCode?.Trim(), StringComparison.OrdinalIgnoreCase)
            && (Begins(chain, x.Chain) || Begins(name, x.Chain)));

    private static bool Begins(string? text, string listed)
    {
        var value = text?.Trim() ?? string.Empty;
        var start = listed.Trim();
        return start.Length > 0
            && value.StartsWith(start, StringComparison.OrdinalIgnoreCase)
            && (value.Length == start.Length || !char.IsLetterOrDigit(value[start.Length]));
    }
}
