namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>
/// A shelf-tag barcode that stands for a product within a scope: a chain in one country, or a single store when it has no chain. <see cref="ScopeKey"/> with <see cref="Code"/> is unique. A code equal to its product's GTIN is never stored.
/// </summary>
public class ShelfCode : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int Code = Capture.MaxLengthValues.ScannedBarcode;
        public const int ScopeKey = 150;
        public const int CountryCode = Store.MaxLengthValues.CountryCode;
        public const int Chain = Store.MaxLengthValues.Chain;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    /// <summary>The 14-digit GTIN form when the code has a valid GTIN check digit, otherwise the code as scanned.</summary>
    [Required]
    [MaxLength(MaxLengthValues.Code)]
    public string Code { get; set; } = string.Empty;

    /// <summary><c>chain:{CountryCode}:{CHAIN}</c> or <c>store:{StoreId}</c>.</summary>
    [Required]
    [MaxLength(MaxLengthValues.ScopeKey)]
    public string ScopeKey { get; set; } = string.Empty;

    [Required]
    [Indexed]
    public Guid ProductId { get; set; }
    public virtual Product Product { get; set; }

    /// <summary>ISO 3166-1 alpha-2, of the store the scope came from.</summary>
    [Required]
    [MaxLength(MaxLengthValues.CountryCode)]
    public string CountryCode { get; set; } = string.Empty;

    /// <summary>Upper case. Set for a chain scope.</summary>
    [MaxLength(MaxLengthValues.Chain)]
    public string? Chain { get; set; }

    /// <summary>Set for a single-store scope.</summary>
    [Indexed]
    public Guid? StoreId { get; set; }
    public virtual Store? Store { get; set; }

    /// <summary>How many accepted captures linked this code to this product.</summary>
    [Required]
    public int ConfirmationCount { get; set; }
}
