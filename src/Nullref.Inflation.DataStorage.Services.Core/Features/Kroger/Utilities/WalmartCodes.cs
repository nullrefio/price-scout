using System.Text.RegularExpressions;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Utilities;

/// <summary>
/// The Walmart tag filter. The electronic tags of the one store photographed (2026-12-18, all of them alike) print the UPC-A without its check digit as 11 digits above the tag's own barcode
/// ("03940001723" for UPC 039400017233). Ten digits are the same with the leading zero left off. A number of 12 or 13 digits is taken only when it is already a valid product barcode.
/// The check digit is computed, so it cannot show a misread. The tag's own barcode (a store code such as 00851000) and the department code beside it are shorter and never match.
/// </summary>
public static partial class WalmartCodes
{
    public static bool Covers(string? chain, string? name, string? countryCode)
        => string.Equals(countryCode?.Trim(), "US", StringComparison.OrdinalIgnoreCase)
            && (ChainPattern().IsMatch(chain ?? string.Empty) || ChainPattern().IsMatch(name ?? string.Empty));

    /// <summary>The printed digits of each number that can be a UPC, with the 14-digit GTIN it stands for.</summary>
    public static Dictionary<string, string> Candidates(IEnumerable<string?> printed)
    {
        var found = new Dictionary<string, string>(StringComparer.Ordinal);
        foreach (var match in printed.SelectMany(x => NumberPattern().Matches(x ?? string.Empty)))
        {
            var digits = match.Value;
            var gtin = digits.Length switch
            {
                10 or 11 => Complete(digits.PadLeft(11, '0')),
                _ => Gtin.IsProductCode(digits) && Gtin.TryNormalize(digits, out var whole) ? whole : null,
            };
            if (gtin is not null && Gtin.IsProductCode(gtin))
            {
                found.TryAdd(digits, gtin);
            }
        }

        return found;
    }

    private static string Complete(string body) => (body + Gtin.CheckDigit(body)).PadLeft(Gtin.Length, '0');

    [GeneratedRegex(@"^\s*wal-?mart\b", RegexOptions.IgnoreCase)]
    private static partial Regex ChainPattern();

    /// <summary>A run of 10 to 13 digits that is not part of a longer one.</summary>
    [GeneratedRegex(@"(?<!\d)\d{10,13}(?!\d)")]
    private static partial Regex NumberPattern();
}
