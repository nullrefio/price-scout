namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>
/// A number a chain prints on its shelf tags (Target DPCI, Walmart item number) tied to the product's UPC. Unlike <see cref="ShelfCode"/> it needs no product. <see cref="ScopeKey"/> with <see cref="Code"/> is unique.
/// </summary>
public class CodeBridge : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int ScopeKey = ShelfCode.MaxLengthValues.ScopeKey;
        public const int Code = 20;
        public const int Gtin = Product.MaxLengthValues.Gtin;
        public const int Evidence = 300;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    /// <summary><c>chain:{CountryCode}:{CHAIN}</c>, with the configured chain name.</summary>
    [Required]
    [MaxLength(MaxLengthValues.ScopeKey)]
    public string ScopeKey { get; set; } = string.Empty;

    /// <summary>Digits only, as <c>CodeLookupSettings.Normalize</c> gives it.</summary>
    [Required]
    [MaxLength(MaxLengthValues.Code)]
    public string Code { get; set; } = string.Empty;

    /// <summary>14 digits. Null when the shop's page gave no UPC.</summary>
    [MaxLength(MaxLengthValues.Gtin)]
    public string? Gtin { get; set; }

    [Required]
    public CodeBridgeSourceConstants Source { get; set; }

    /// <summary>The address of the page the UPC was read from.</summary>
    [MaxLength(MaxLengthValues.Evidence)]
    public string? Evidence { get; set; }

    [Required]
    public DateTime FetchedAt { get; set; }
}
