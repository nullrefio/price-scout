namespace Nullref.Inflation.Domain.Types;

/// <summary>The unit a pack size is measured in. Stored as <c>int</c>: append, never renumber.</summary>
public enum UnitConstants
{
    [Display(Name = "Unknown")]
    [Description("The unit is not known.")]
    Unknown = 0,

    [Display(Name = "Gram")]
    [Description("Weight in grams.")]
    Gram = 1,

    [Display(Name = "Kilogram")]
    [Description("Weight in kilograms.")]
    Kilogram = 2,

    [Display(Name = "Millilitre")]
    [Description("Volume in millilitres.")]
    Millilitre = 3,

    [Display(Name = "Litre")]
    [Description("Volume in litres.")]
    Litre = 4,

    [Display(Name = "Piece")]
    [Description("A count of items.")]
    Piece = 5,
}
