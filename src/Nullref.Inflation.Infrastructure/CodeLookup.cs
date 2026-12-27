using System.Text.RegularExpressions;

namespace Nullref.Inflation.Infrastructure;

/// <summary>A chain in one country whose shelf tags print a number of its own for each product.</summary>
public class CodeLookupChain
{
    /// <summary><see cref="CodeLookupSettings.Walmart"/> or <see cref="CodeLookupSettings.Target"/>; any other name has no known code shape.</summary>
    public string Chain { get; set; } = string.Empty;

    /// <summary>ISO 3166-1 alpha-2.</summary>
    public string CountryCode { get; set; } = string.Empty;
}

/// <summary>Bound from the <c>CodeLookup</c> configuration section: shop codes (Target DPCI, Walmart item number) tied to UPCs.</summary>
public partial class CodeLookupSettings
{
    public const string SectionKey = "CodeLookup";

    public const string Walmart = "Walmart";

    public const string Target = "Target";

    /// <summary>Whether phones may look a Walmart item up on walmart.com. Links learned from package scans work either way.</summary>
    public bool Enabled { get; set; }

    public List<CodeLookupChain> Chains { get; set; } = [];

    /// <summary>A code the shop's page did not give a UPC for may be tried again after this long.</summary>
    public int RetryNotFoundDays { get; set; } = 30;

    /// <summary>The listed chain that begins the store's chain or its name as whole words, in the same country; null when none does.</summary>
    public CodeLookupChain? Find(string? chain, string? name, string? countryCode)
        => Chains.FirstOrDefault(x =>
            string.Equals(x.CountryCode.Trim(), countryCode?.Trim(), StringComparison.OrdinalIgnoreCase)
            && (Begins(chain, x.Chain) || Begins(name, x.Chain)));

    /// <summary>
    /// The code as it is stored, or null when the text is not this chain's kind of code. A DPCI must be printed with its two separators: other numbers on a Target tag are also nine digits. The phone applies the same rule (<c>code_rules.dart</c>).
    /// </summary>
    public static string? Normalize(string chain, string? text)
    {
        var value = text?.Trim() ?? string.Empty;
        if (string.Equals(chain, Target, StringComparison.OrdinalIgnoreCase))
        {
            return Dpci().IsMatch(value) ? value.Replace("-", string.Empty).Replace(" ", string.Empty) : null;
        }

        return string.Equals(chain, Walmart, StringComparison.OrdinalIgnoreCase) && WalmartItem().IsMatch(value) ? value : null;
    }

    private static bool Begins(string? text, string listed)
    {
        var value = text?.Trim() ?? string.Empty;
        var start = listed.Trim();
        return start.Length > 0
            && value.StartsWith(start, StringComparison.OrdinalIgnoreCase)
            && (value.Length == start.Length || !char.IsLetterOrDigit(value[start.Length]));
    }

    [GeneratedRegex(@"^[0-9]{3}[- ][0-9]{2}[- ][0-9]{4}$")]
    private static partial Regex Dpci();

    [GeneratedRegex("^[0-9]{9}$")]
    private static partial Regex WalmartItem();
}
