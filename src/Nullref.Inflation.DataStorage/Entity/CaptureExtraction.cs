using System.Text.Json.Serialization;

namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>The jsonb payload of <see cref="Capture.Extraction"/>. The column has no length limits; a value copied from here into a column must fit that column.</summary>
[ModelIgnore]
public class CaptureExtraction
{
    public readonly struct MaxLengthValues
    {
        public const int Gtin = Capture.MaxLengthValues.ScannedBarcode;
        public const int NameRaw = Product.MaxLengthValues.NameRaw;
        public const int NameEn = Product.MaxLengthValues.NameEn;
        public const int NameLanguage = Product.MaxLengthValues.NameLanguage;
        public const int Brand = Product.MaxLengthValues.Brand;
        public const int Grade = Product.MaxLengthValues.Grade;
        public const int CurrencyCode = Capture.MaxLengthValues.CurrencyCode;
    }

    /// <summary>The barcode digits as read from the photo, not normalised.</summary>
    [MaxLength(MaxLengthValues.Gtin)]
    public string? Gtin { get; set; }

    [MaxLength(MaxLengthValues.NameRaw)]
    public string? NameRaw { get; set; }

    [MaxLength(MaxLengthValues.NameEn)]
    public string? NameEn { get; set; }

    /// <summary>ISO 639-1 code of the language of <see cref="NameRaw"/>.</summary>
    [MaxLength(MaxLengthValues.NameLanguage)]
    public string? NameLanguage { get; set; }

    [MaxLength(MaxLengthValues.Brand)]
    public string? Brand { get; set; }

    [MaxLength(MaxLengthValues.Grade)]
    public string? Grade { get; set; }

    public decimal? Quantity { get; set; }

    [JsonConverter(typeof(JsonStringEnumConverter))]
    public UnitConstants? Unit { get; set; }

    public decimal? Price { get; set; }

    [MaxLength(MaxLengthValues.CurrencyCode)]
    public string? CurrencyCode { get; set; }

    [JsonConverter(typeof(JsonStringEnumConverter))]
    public PriceTypeConstants? PriceType { get; set; }

    public decimal? UnitPriceLabel { get; set; }

    /// <summary>What <see cref="UnitPriceLabel"/> is per: kilogram, litre or piece.</summary>
    [JsonConverter(typeof(JsonStringEnumConverter))]
    public UnitConstants? UnitPriceBasis { get; set; }

    public ExtractionConfidence? Confidence { get; set; }

    /// <summary>The higher price a sale tag strikes through. <see cref="Price"/> is the one charged now.</summary>
    public decimal? RegularPrice { get; set; }

    /// <summary>The unit price printed beside <see cref="RegularPrice"/>.</summary>
    public decimal? RegularUnitPrice { get; set; }

    /// <summary>A date printed with wording about the price, exactly as printed, such as <c>Uus hind - 21.12.26</c>. Whether the price starts or ends then is not known.</summary>
    public string? PriceDateText { get; set; }

    /// <summary>Set by the server, and only when <see cref="PriceDateText"/> has a year.</summary>
    public string? PriceDate { get; set; }

    /// <summary>Set by the server on a capture cut from another capture's photo: that capture's client id, so that the phone can show the picture.</summary>
    public Guid? PhotoOf { get; set; }

    /// <summary>Set by the server on every tag cut from a photo of several: where the tag lies in the upright photo, as fractions of its width and height, so that the phone can show the tag alone.</summary>
    public TagPosition? PhotoBox { get; set; }

    /// <summary>A mandatory deposit the tag adds to the price, such as a can deposit. <see cref="Price"/> does not include it.</summary>
    public decimal? DepositAmount { get; set; }

    /// <summary>The deposit exactly as printed, such as <c>+PANT 0,10 €</c>.</summary>
    public string? DepositText { get; set; }

    // Everything below is what a shelf tag or an advertisement may also print. The column is jsonb, so none of it needs a migration.

    /// <summary>The size exactly as printed, such as <c>6-128 OZ</c>.</summary>
    public string? RawSize { get; set; }

    /// <summary>The price exactly as printed, such as <c>2/10.00</c>.</summary>
    public string? PriceText { get; set; }

    /// <summary>The unit price exactly as printed, such as <c>5.27¢ PER OZ</c>.</summary>
    public string? UnitPriceText { get; set; }

    /// <summary>The tag's own wording about the price, such as <c>LOW PRICE</c> or <c>as advertised</c>.</summary>
    public string? PriceBadge { get; set; }

    /// <summary>How much the tag says is saved.</summary>
    public decimal? Savings { get; set; }

    public string? ValidFrom { get; set; }

    public string? ValidUntil { get; set; }

    /// <summary>Set by the server, and only when the printed text has a year.</summary>
    public string? ValidFromDate { get; set; }

    /// <summary>Set by the server, and only when the printed text has a year.</summary>
    public string? ValidUntilDate { get; set; }

    /// <summary>A date printed on the label itself. It says when the tag was made, not how long the price holds.</summary>
    public string? TagDate { get; set; }

    /// <summary>The shop's own printed numbers: item number, DPCI, department codes. Never used to identify a product.</summary>
    public List<string>? ShelfCodes { get; set; }

    /// <summary>The chain whose tag layout was recognised.</summary>
    public string? Chain { get; set; }

    /// <summary>Barcode numbers printed as digits in the photo. Not yet validated.</summary>
    public List<PrintedBarcode>? PrintedBarcodes { get; set; }

    /// <summary>Printed digits that look like a UPC without its check digit.</summary>
    public string? CandidateUpcDigits { get; set; }

    /// <summary>Set by the server from <see cref="CandidateUpcDigits"/>. A candidate only: nothing is identified by it until the catalog or the person agrees.</summary>
    public string? CandidateGtin { get; set; }

    public int? DealQuantity { get; set; }

    public decimal? DealTotal { get; set; }

    /// <summary>For a size printed only as OZ: <c>fluid</c> or <c>weight</c>, as the product suggests.</summary>
    public string? OzKind { get; set; }
}

/// <summary>A rectangle in a photo, as fractions (0 to 1) of its width and height from the top left.</summary>
[ModelIgnore]
public class TagPosition
{
    public double X { get; set; }

    public double Y { get; set; }

    public double Width { get; set; }

    public double Height { get; set; }
}
