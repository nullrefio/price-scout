namespace Nullref.Inflation.Domain.Types;

/// <summary>What kind of price was on the label. Stored as <c>int</c>: append, never renumber.</summary>
public enum PriceTypeConstants
{
    [Display(Name = "Unknown")]
    [Description("The kind of price is not known.")]
    Unknown = 0,

    [Display(Name = "Regular")]
    [Description("The ordinary shelf price.")]
    Regular = 1,

    [Display(Name = "Promotion")]
    [Description("A temporary offer price.")]
    Promotion = 2,

    [Display(Name = "Loyalty")]
    [Description("A price that needs a loyalty card.")]
    Loyalty = 3,
}
