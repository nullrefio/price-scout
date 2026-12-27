using System.Text.RegularExpressions;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Utilities;

/// <summary>
/// The Publix tag filter. A Publix tag prints the UPC without its check digit as 13 digits in groups of 3, 5 and 5 ("000-43000-09171"), between its item number and the case size.
/// The check digit is computed, so it cannot show a misread.
/// </summary>
public static partial class PublixCodes
{
    public static bool Covers(string? chain, string? name, string? countryCode)
        => string.Equals(countryCode?.Trim(), "US", StringComparison.OrdinalIgnoreCase)
            && (ChainPattern().IsMatch(chain ?? string.Empty) || ChainPattern().IsMatch(name ?? string.Empty));

    /// <summary>The 13 printed digits of each such number, with the 14-digit GTIN it stands for.</summary>
    public static Dictionary<string, string> Candidates(IEnumerable<string?> printed)
    {
        var found = new Dictionary<string, string>(StringComparer.Ordinal);
        foreach (var match in printed.SelectMany(x => NumberPattern().Matches(x ?? string.Empty)))
        {
            var id = match.Groups[1].Value + match.Groups[2].Value + match.Groups[3].Value;
            var gtin = id + Gtin.CheckDigit(id);
            if (Gtin.IsProductCode(gtin))
            {
                found.TryAdd(id, gtin);
            }
        }

        return found;
    }

    [GeneratedRegex(@"^\s*publix\b", RegexOptions.IgnoreCase)]
    private static partial Regex ChainPattern();

    [GeneratedRegex(@"(?<!\d)(\d{3})[- ]?(\d{5})[- ]?(\d{5})(?!\d)")]
    private static partial Regex NumberPattern();
}
