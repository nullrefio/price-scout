namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>One data point. <see cref="Quantity"/> is kept per observation so that a shrinking pack shows.</summary>
public class PriceObservation : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int CurrencyCode = Capture.MaxLengthValues.CurrencyCode;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    [Indexed(isUnique: true)]
    public Guid CaptureId { get; set; }
    public virtual Capture Capture { get; set; }

    [Required]
    [Indexed]
    public Guid ProductId { get; set; }
    public virtual Product Product { get; set; }

    [Required]
    [Indexed]
    public Guid StoreId { get; set; }
    public virtual Store Store { get; set; }

    [Required]
    [Indexed]
    public Guid ContributorId { get; set; }
    public virtual Contributor Contributor { get; set; }

    /// <summary>UTC.</summary>
    [Required]
    public DateTime ObservedAt { get; set; } = DateTime.UtcNow;

    [Required]
    public decimal Price { get; set; }

    /// <summary>A mandatory deposit paid on top of <see cref="Price"/>, in the same currency. <see cref="Price"/> never includes it. Null when there is none.</summary>
    public decimal? DepositAmount { get; set; }

    [Required]
    [MaxLength(MaxLengthValues.CurrencyCode)]
    public string CurrencyCode { get; set; } = string.Empty;

    [Required]
    [EnumConstraint(typeof(PriceTypeConstants))]
    public PriceTypeConstants PriceType { get; set; } = PriceTypeConstants.Unknown;

    [Required]
    public decimal Quantity { get; set; }

    [Required]
    [EnumConstraint(typeof(UnitConstants))]
    public UnitConstants Unit { get; set; } = UnitConstants.Unknown;

    public decimal? UnitPriceLabel { get; set; }
}
