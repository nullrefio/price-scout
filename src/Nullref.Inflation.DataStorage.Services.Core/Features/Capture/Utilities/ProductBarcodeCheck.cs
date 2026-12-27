namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>What a typed or pasted product barcode must satisfy. The app checks the same rules before it sends (<c>productBarcodeError</c>); change both together.</summary>
public static class ProductBarcodeCheck
{
    /// <summary>
    /// Why <paramref name="code"/> is certainly not a product barcode, or null when it passes or is empty. Wrong length or check digit is always a reason.
    /// A shop's own number, which is a valid GTIN in a restricted range, is one only when <paramref name="refuseShopNumbers"/>.
    /// Used when a person verifies a capture. A capture created from a scan is not refused: it goes to review with the reason, as before.
    /// </summary>
    public static string? Problem(string? code, bool refuseShopNumbers)
    {
        if (string.IsNullOrWhiteSpace(code))
        {
            return null;
        }

        if (!Gtin.IsValid(code))
        {
            return $"{code.Trim()} is not a valid UPC or EAN barcode: a barcode has 8, 12, 13 or 14 digits and a correct check digit. Check the digits, or clear the field.";
        }

        return refuseShopNumbers && !Gtin.IsProductCode(code)
            ? $"{code.Trim()} is a shop's own number, not a UPC or EAN product barcode. Use the barcode on the product."
            : null;
    }

    public static void Require(string? code, string field, bool refuseShopNumbers)
    {
        if (Problem(code, refuseShopNumbers) is { } problem)
        {
            throw new RequestValidationException(field, problem);
        }
    }
}
