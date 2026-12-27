namespace Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Utilities;

/// <summary>
/// The Kroger tag filter. The tags seen print the UPC without its check digit, as 13 digits with leading zeros ("0007373107109") or 10 without ("8411490216").
/// Leading zeros are dropped, the rest is padded to Kroger's 13 digit product id, and the check digit is worked out. That digit is computed, so it cannot show a misread:
/// a code from here is applied only when the catalog or Kroger knows it.
/// </summary>
public static class KrogerCodes
{
    public const int MaxIds = 8;

    /// <summary>The ids the printed numbers stand for, each with its 14-digit GTIN.</summary>
    public static Dictionary<string, string> Candidates(IEnumerable<string?> printed)
    {
        var found = new Dictionary<string, string>(StringComparer.Ordinal);
        foreach (var digits in printed.SelectMany(Numbers))
        {
            if (digits.Length <= 13)
            {
                Add(found, digits);
            }
        }

        return found.Take(MaxIds).ToDictionary(StringComparer.Ordinal);
    }

    /// <summary>The second reading, for a number that already ends in its check digit, such as a decoded barcode. Tried only when the first finds nothing.</summary>
    public static Dictionary<string, string> WithCheckDigit(IEnumerable<string?> printed)
    {
        var found = new Dictionary<string, string>(StringComparer.Ordinal);
        foreach (var digits in printed.SelectMany(Numbers))
        {
            if (digits.Length >= 12 && Gtin.IsValid(digits))
            {
                Add(found, digits[..^1]);
            }
        }

        return found.Take(MaxIds).ToDictionary(StringComparer.Ordinal);
    }

    /// <summary>The product numbers in one printed text. Spaces and dashes inside a number are dropped; other short numbers beside it ("01", "DSD 30") are not part of it.</summary>
    private static IEnumerable<string> Numbers(string? text)
    {
        var joined = text?.Replace(" ", string.Empty).Replace("-", string.Empty) ?? string.Empty;
        if (Fits(joined))
        {
            return [joined];
        }

        return (text?.Split(' ', StringSplitOptions.RemoveEmptyEntries) ?? []).Select(x => x.Replace("-", string.Empty)).Where(Fits);

        static bool Fits(string value) => value.Length is >= 10 and <= 14 && value.All(char.IsAsciiDigit);
    }

    private static void Add(Dictionary<string, string> found, string body)
    {
        var id = body.TrimStart('0').PadLeft(13, '0');
        if (id.Length != 13)
        {
            return;
        }

        var gtin = id + Gtin.CheckDigit(id);
        if (Gtin.IsProductCode(gtin))
        {
            found.TryAdd(id, gtin);
        }
    }
}
