namespace Nullref.Inflation.Infrastructure;

/// <summary>
/// GTIN (EAN-8, UPC-A, EAN-13, GTIN-14) normalisation and check digit. The normalised form is 14 digits, so <c>50457403</c> and <c>0000050457403</c> are the same key.
/// </summary>
public static class Gtin
{
    public const int Length = 14;

    /// <summary>
    /// Keeps the ASCII digits of <paramref name="value"/>, requires 8, 12, 13 or 14 of them, not all zero, and left-pads with zeros to <see cref="Length"/>.
    /// The check digit is not verified here; see <see cref="IsValid"/>.
    /// </summary>
    public static bool TryNormalize(string? value, out string gtin)
    {
        gtin = string.Empty;
        if (value is null) return false;

        var digits = new string(value.Where(char.IsAsciiDigit).ToArray());
        if (digits.Length is not (8 or 12 or 13 or 14)) return false;

        // All zeros has a correct check digit but names no product.
        if (digits.All(x => x == '0')) return false;

        gtin = digits.PadLeft(Length, '0');
        return true;
    }

    /// <summary>True when <paramref name="value"/> normalises to a GTIN whose last digit is the correct check digit.</summary>
    public static bool IsValid(string? value)
        => TryNormalize(value, out var gtin) && gtin[^1] - '0' == CheckDigit(gtin.AsSpan(0, Length - 1));

    /// <summary>
    /// True when <paramref name="value"/>, as scanned, is a code that names the same product everywhere: a valid GTIN outside the ranges GS1 keeps for a shop's or company's own numbers and for coupons and receipts. Only such a code may identify a product.
    /// <para>By GS1 prefix, on the 13-digit form (GS1 General Specifications, "GS1 Prefix"): 02 and 20 to 29 are restricted circulation (weighed and priced-in-store goods; UPC-A number system 2 is 02); 04 is company-internal (UPC-A number system 4); 05 is coupons or reserved; 98 and 99 are refund receipts and coupons. 977 to 979 (ISSN, ISBN) are products.</para>
    /// <para>A GTIN-8 (EAN-8) whose first digit is 0 or 2 is a restricted circulation number. A code of 12 or more digits that is zero except for its last eight is taken to be a company's own number, not an EAN-8, which is never printed that long. That last rule is a judgement rather than GS1's wording.</para>
    /// </summary>
    public static bool IsProductCode(string? value)
    {
        if (!IsValid(value) || !TryNormalize(value, out var gtin)) return false;

        if (gtin.StartsWith("000000", StringComparison.Ordinal))
        {
            return value!.Count(char.IsAsciiDigit) == 8 && gtin[6] is not ('0' or '2');
        }

        var prefixed = gtin.AsSpan(1);
        return !(prefixed.StartsWith("02") || prefixed.StartsWith("04") || prefixed.StartsWith("05")
            || prefixed.StartsWith("2") || prefixed.StartsWith("98") || prefixed.StartsWith("99"));
    }

    /// <summary>
    /// The GS1 check digit for <paramref name="payload"/>, the digits of a GTIN without its last one. Weights are 3 and 1 alternately, starting with 3 at the rightmost payload digit, so leading zeros do not change the result.
    /// </summary>
    public static int CheckDigit(ReadOnlySpan<char> payload)
    {
        if (payload.IsEmpty) throw new ArgumentException("The payload has no digits.", nameof(payload));

        var sum = 0;
        var weight = 3;
        for (var i = payload.Length - 1; i >= 0; i--)
        {
            if (!char.IsAsciiDigit(payload[i])) throw new ArgumentException("The payload must be digits only.", nameof(payload));
            sum += (payload[i] - '0') * weight;
            weight = 4 - weight;
        }

        return (10 - (sum % 10)) % 10;
    }
}
