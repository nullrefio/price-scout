namespace Nullref.Inflation.Domain.Types;

/// <summary>Where a store's record came from. Stored as <c>int</c>: append, never renumber.</summary>
public enum StoreSourceConstants
{
    [Display(Name = "Unknown")]
    [Description("The source is not known.")]
    Unknown = 0,

    [Display(Name = "User")]
    [Description("Added by a person in the app.")]
    User = 1,

    [Display(Name = "OpenStreetMap")]
    [Description("Imported from OpenStreetMap (ODbL).")]
    OpenStreetMap = 2,

    [Display(Name = "Overture")]
    [Description("Imported from Overture Maps places.")]
    Overture = 3,
}
