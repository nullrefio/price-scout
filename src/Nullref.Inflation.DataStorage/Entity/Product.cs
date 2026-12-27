namespace Nullref.Inflation.DataStorage.Entity;

public class Product : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int Gtin = 14;
        public const int Brand = 100;
        public const int NameRaw = 200;
        public const int NameEn = 200;
        public const int Grade = 20;
        public const int NameLanguage = 2;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    /// <summary>The 14-digit normalised form; see <c>Infrastructure.Gtin</c>.</summary>
    [Required]
    [MaxLength(MaxLengthValues.Gtin)]
    [Indexed(isUnique: true)]
    public string Gtin { get; set; } = string.Empty;

    [MaxLength(MaxLengthValues.Brand)]
    [IncludeFullTextSearch]
    public string? Brand { get; set; }

    /// <summary>The name exactly as printed on the label.</summary>
    [Required]
    [MaxLength(MaxLengthValues.NameRaw)]
    [IncludeFullTextSearch]
    public string NameRaw { get; set; } = string.Empty;

    [MaxLength(MaxLengthValues.NameEn)]
    [IncludeFullTextSearch]
    public string? NameEn { get; set; }

    /// <summary>True while <see cref="NameEn"/> is a machine translation. A person's correction clears it, and a later translation never replaces the value.</summary>
    [Required]
    public bool NameEnIsMachine { get; set; }

    /// <summary>ISO 639-1 code of the language of <see cref="NameRaw"/>, such as <c>lv</c>.</summary>
    [MaxLength(MaxLengthValues.NameLanguage)]
    public string? NameLanguage { get; set; }

    [Required]
    public decimal Quantity { get; set; }

    [Required]
    [EnumConstraint(typeof(UnitConstants))]
    public UnitConstants Unit { get; set; } = UnitConstants.Unknown;

    [MaxLength(MaxLengthValues.Grade)]
    public string? Grade { get; set; }

    public virtual ICollection<PriceObservation> PriceObservationList { get; set; } = [];
    public virtual ICollection<ShelfCode> ShelfCodeList { get; set; } = [];
}
