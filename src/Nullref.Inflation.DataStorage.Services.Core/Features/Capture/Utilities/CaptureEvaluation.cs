using System.Globalization;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>The merge and validate steps of the pipeline: a value the person typed beats one read from the photo, and any failed rule is a plain-English reason.</summary>
public class CaptureEvaluation
{
    private const decimal PriceTolerance = 0.005m;

    private CaptureEvaluation()
    {
    }

    public List<string> Reasons { get; } = [];
    public decimal Price { get; private set; }
    public decimal? DepositAmount { get; private set; }
    public string CurrencyCode { get; private set; } = string.Empty;
    public PriceTypeConstants PriceType { get; private set; }
    public decimal Quantity { get; private set; }
    public UnitConstants Unit { get; private set; }
    public decimal? UnitPriceLabel { get; private set; }
    public string? Name { get; private set; }
    public string? Brand { get; private set; }

    /// <summary>The shelf code: a scanned one beats one read from the photo of the shelf tag, even when the scanned one is wrong.</summary>
    public static string? ShelfCode(DbEntity.Capture capture, DbEntity.CaptureExtraction? read) => capture.ScannedBarcode ?? read?.Gtin;

    /// <param name="identity">Which product the barcodes name, with any reasons they gave for review.</param>
    /// <param name="isCorrection">The person has seen the reasons and sent the capture again, so a typed price stands even where the label reads differently.</param>
    public static CaptureEvaluation Evaluate(DbEntity.Capture capture, DbEntity.CaptureExtraction? read, ProductIdentity identity, string? countryCode, bool isCorrection)
    {
        var product = identity.Product;
        var result = new CaptureEvaluation
        {
            Name = capture.NameRaw ?? read?.NameRaw,
            Brand = capture.Brand ?? read?.Brand,
            PriceType = capture.PriceType ?? read?.PriceType ?? PriceTypeConstants.Regular,
            UnitPriceLabel = capture.UnitPriceLabel ?? read?.UnitPriceLabel,
        };
        var reasons = result.Reasons;
        reasons.AddRange(identity.Reasons);

        var price = capture.Price ?? read?.Price;
        if (price is null)
        {
            reasons.Add("No price was entered or read from the label.");
        }
        else if (price <= 0)
        {
            reasons.Add("The price must be above 0.");
        }

        if (!isCorrection && capture.Price is { } typed && read?.Price is { } label && Math.Abs(typed - label) >= PriceTolerance)
        {
            reasons.Add($"The typed price {Format(typed)} differs from the price on the label, {Format(label)}.");
        }

        // Prices are kept in the money of the store's country.
        var local = Currencies.ForCountry(countryCode);
        var currency = capture.CurrencyCode ?? read?.CurrencyCode ?? local;
        if (currency is null)
        {
            reasons.Add("No currency was entered or read from the label.");
        }
        else if (!IsoCodes.IsCurrency(currency))
        {
            reasons.Add($"{currency} is not a known currency code.");
        }
        else if (local is not null && ForeignCurrency(local, currency, isCorrection ? null : read?.CurrencyCode) is { } foreign)
        {
            reasons.Add($"The currency is {foreign}, but prices in this store are in {local}.");
        }

        var quantity = capture.Quantity ?? read?.Quantity ?? product?.Quantity;
        var unit = capture.Unit ?? read?.Unit ?? product?.Unit;
        if (product is null && string.IsNullOrEmpty(result.Name))
        {
            reasons.Add("A new product needs a name.");
        }

        var hasSize = quantity is > 0;
        var hasUnit = unit is not (null or UnitConstants.Unknown);
        if (!hasSize)
        {
            reasons.Add(quantity is null ? "A new product needs a size." : "The size must be above 0.");
        }

        if (!hasUnit)
        {
            reasons.Add("A new product needs a unit.");
        }

        if (price is > 0 && hasSize && hasUnit && result.UnitPriceLabel is { } printed)
        {
            result.CheckUnitPrice(price.Value, quantity!.Value, unit!.Value, printed, capture.UnitPriceLabel is null ? read?.UnitPriceBasis : null, isCorrection);
        }

        result.Price = price ?? 0;
        // Kept apart from the price, so the unit price and the trends never include it.
        var deposit = capture.DepositAmount ?? read?.DepositAmount;
        result.DepositAmount = deposit > 0 ? deposit : null;
        result.CurrencyCode = currency?.ToUpperInvariant() ?? string.Empty;
        result.Quantity = quantity ?? 0;
        result.Unit = unit ?? UnitConstants.Unknown;
        return result;
    }

    /// <summary>The currency that is not the store's: the one to be recorded, or else the one the tag was read with until the person has checked it.</summary>
    private static string? ForeignCurrency(string local, string recorded, string? scanned)
        => new[] { recorded, scanned }.FirstOrDefault(x => x is not null && IsoCodes.IsCurrency(x) && !string.Equals(x, local, StringComparison.OrdinalIgnoreCase))?.ToUpperInvariant();

    private void CheckUnitPrice(decimal price, decimal quantity, UnitConstants unit, decimal printed, UnitConstants? printedBasis, bool isCorrection)
    {
        var baseUnit = UnitPrice.BaseUnit(unit);
        var basis = printedBasis is { } value ? UnitPrice.BaseUnit(value) : baseUnit;
        if (basis != baseUnit)
        {
            Reasons.Add($"The label's unit price is per {UnitPrice.Name(basis)}, but the size is measured per {UnitPrice.Name(baseUnit)}.");
            return;
        }

        // Verify is the person's confirmation of a price that disagrees with the tag (like the unusual-price check, it is asked once).
        if (isCorrection)
        {
            return;
        }

        var calculated = UnitPrice.Calculate(price, quantity, unit);
        if (calculated is null || Math.Abs(calculated.Value - printed) > UnitPrice.LabelTolerance)
        {
            var actual = calculated is null ? "unknown" : Format(Math.Round(calculated.Value, 2));
            Reasons.Add($"Price divided by size is {actual} per {UnitPrice.Name(baseUnit)}, but the label says {Format(printed)}.");
        }
    }

    private static string Format(decimal value) => value.ToString("0.00##", CultureInfo.InvariantCulture);
}
