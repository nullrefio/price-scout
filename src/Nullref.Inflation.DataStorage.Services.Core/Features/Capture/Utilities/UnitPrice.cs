namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>Unit prices are per kilogram, per litre or per piece.</summary>
public static class UnitPrice
{
    /// <summary>Half of the last of the two decimals a label prints.</summary>
    public const decimal LabelTolerance = 0.005m;

    public static UnitConstants BaseUnit(UnitConstants unit) => unit switch
    {
        UnitConstants.Gram or UnitConstants.Kilogram => UnitConstants.Kilogram,
        UnitConstants.Millilitre or UnitConstants.Litre => UnitConstants.Litre,
        UnitConstants.Piece => UnitConstants.Piece,
        _ => UnitConstants.Unknown,
    };

    /// <summary>The price per base unit, or null when the size is not positive or its unit is not known.</summary>
    public static decimal? Calculate(decimal price, decimal quantity, UnitConstants unit)
    {
        if (quantity <= 0 || BaseUnit(unit) == UnitConstants.Unknown)
        {
            return null;
        }

        var baseQuantity = unit is UnitConstants.Gram or UnitConstants.Millilitre ? quantity / 1000m : quantity;
        return baseQuantity == 0 ? null : price / baseQuantity;
    }

    public static string Name(UnitConstants baseUnit) => baseUnit switch
    {
        UnitConstants.Kilogram => "kilogram",
        UnitConstants.Litre => "litre",
        UnitConstants.Piece => "piece",
        _ => "unit",
    };
}
