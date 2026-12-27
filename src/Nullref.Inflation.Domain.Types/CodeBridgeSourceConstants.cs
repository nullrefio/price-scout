namespace Nullref.Inflation.Domain.Types;

/// <summary>How a shop code came to be tied to a UPC. Stored as <c>int</c>: append, never renumber.</summary>
public enum CodeBridgeSourceConstants
{
    [Display(Name = "Unknown")]
    [Description("The source is not known.")]
    Unknown = 0,

    [Display(Name = "Package scan")]
    [Description("A capture carried the product's own barcode beside the shop's code.")]
    PackageScan = 1,

    [Display(Name = "Walmart page")]
    [Description("A phone read it from the item's page on walmart.com. Not confirmed by anyone.")]
    WalmartPage = 2,

    [Display(Name = "Target page")]
    [Description("A phone read it from target.com for the tag's DPCI. Not confirmed by anyone.")]
    TargetPage = 3,
}
