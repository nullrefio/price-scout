namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>
/// Which of the shown values were read with confidence and which to look at. A field with nothing to go on is left out, so that nobody is shown a tick that means nothing. What the person typed over the reading is theirs and is not marked. The English name is never marked: a translation is taken as right.
/// </summary>
public static class FieldChecks
{
    public const string Confident = "confident";
    public const string Check = "check";

    private const decimal PriceTolerance = 0.005m;

    /// <param name="shown">The values the capture model is about to show.</param>
    /// <param name="typedPrice">The price the phone sent, if any.</param>
    public static Dictionary<string, string> From(DbEntity.CaptureExtraction? read, DbEntity.CaptureExtraction shown, decimal? typedPrice)
    {
        var checks = new Dictionary<string, string>();
        if (read is null)
        {
            return checks;
        }

        var said = read.Confidence;
        Mark("name", read.NameRaw is not null && shown.NameRaw == read.NameRaw, said?.NameRaw);
        Mark("brand", read.Brand is not null && shown.Brand == read.Brand, said?.Brand);
        Mark("size", read.Quantity is not null && shown.Quantity == read.Quantity, said?.Quantity);
        Mark("unit", read.Unit is not null && shown.Unit == read.Unit, said?.Unit);
        Mark("price", read.Price is not null && shown.Price == read.Price, said?.Price);
        Mark("deposit", read.DepositAmount is not null && shown.DepositAmount == read.DepositAmount, said?.DepositAmount);
        Mark("currency", read.CurrencyCode is not null && shown.CurrencyCode == read.CurrencyCode, said?.CurrencyCode);

        // The label's own unit price is a second reading of the price and the size.
        if (shown is { Price: { } price, Quantity: { } quantity, Unit: { } unit, UnitPriceLabel: { } printed }
            && (read.UnitPriceBasis is null || UnitPrice.BaseUnit(read.UnitPriceBasis.Value) == UnitPrice.BaseUnit(unit))
            && UnitPrice.Calculate(price, quantity, unit) is { } calculated)
        {
            var agrees = Math.Abs(calculated - printed) <= UnitPrice.LabelTolerance;
            foreach (var field in (string[])["price", "size"])
            {
                if (!agrees)
                {
                    checks[field] = Check;
                }
                else if (!checks.ContainsKey(field))
                {
                    checks[field] = Confident;
                }
            }
        }

        if (typedPrice is { } typed && read.Price is { } label && Math.Abs(typed - label) >= PriceTolerance)
        {
            checks["price"] = Check;
        }

        return checks;

        void Mark(string field, bool isTheReading, string? level)
        {
            if (isTheReading && level is not null)
            {
                checks[field] = level == "high" ? Confident : Check;
            }
        }
    }
}
