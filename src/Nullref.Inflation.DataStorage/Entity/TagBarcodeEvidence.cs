namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>What verified captures have shown about whether a chain's shelf tags print the product's own barcode. One row per <see cref="ScopeKey"/>.</summary>
public class TagBarcodeEvidence : AuditableEntityBase
{
    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    /// <summary>As <see cref="ShelfCode.ScopeKey"/>.</summary>
    [Required]
    [MaxLength(ShelfCode.MaxLengthValues.ScopeKey)]
    public string ScopeKey { get; set; } = string.Empty;

    /// <summary>Null for a single store that has no chain.</summary>
    [MaxLength(Store.MaxLengthValues.Chain)]
    public string? Chain { get; set; }

    [Required]
    [MaxLength(Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; set; } = string.Empty;

    [Required]
    public int Matches { get; set; }

    [Required]
    public int Mismatches { get; set; }

    /// <summary>Who the evidence came from. Replace the whole list to change it.</summary>
    [Required]
    public List<Guid> ContributorIds { get; set; } = [];

    [Required]
    public int Contributors { get; set; }

    [Required]
    public DateTime LastEvidenceAt { get; set; }

    /// <summary>Set while the thresholds are met, and cleared when later evidence breaks them.</summary>
    public DateTime? TrustedAt { get; set; }
}
