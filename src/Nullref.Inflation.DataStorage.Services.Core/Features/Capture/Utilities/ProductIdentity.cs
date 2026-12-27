using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>Which product a capture is of, from its product barcode and shelf code, and the shelf-code link to add or confirm when it is accepted.</summary>
public sealed class ProductIdentity
{
    public const string ShelfCodeIsAnotherProduct = "The shelf tag's barcode belongs to a different product.";
    public const string ShelfCodeLinkedToAnotherProductAtChain = "The shelf tag's barcode is already linked to a different product at this chain.";
    public const string ShelfCodeLinkedToAnotherProductAtStore = "The shelf tag's barcode is already linked to a different product at this store.";
    public const string NoBarcode = "No barcode was scanned or read from the photo.";

    public List<string> Reasons { get; } = [];

    /// <summary>The existing product, if the barcodes name one.</summary>
    public DbEntity.Product? Product { get; set; }

    /// <summary>The GTIN of the product to create when <see cref="Product"/> is null and the capture is accepted.</summary>
    public string? NewGtin { get; set; }

    /// <summary>The product's code, when it is one that may be recorded as verified.</summary>
    public string? VerifiedGtin => NewGtin ?? (Product is { } known && Gtin.IsProductCode(known.Gtin) ? known.Gtin : null);

    /// <summary>The normalised shelf code to link to the product on acceptance, when it differs from the product's GTIN.</summary>
    public string? ShelfCode { get; set; }

    /// <summary>The link that already ties <see cref="ShelfCode"/> to this product, whose count goes up on acceptance.</summary>
    public DbEntity.ShelfCode? Link { get; set; }

    /// <summary>The tag and the package each carry a real product code, and they are not the same one. Neither is picked for the person.</summary>
    public static bool Disagree(string? shelfCode, string? productBarcode)
        => shelfCode is not null && productBarcode is not null && Gtin.IsProductCode(shelfCode) && Gtin.IsProductCode(productBarcode)
            && ShelfCodes.Normalize(shelfCode) != ShelfCodes.Normalize(productBarcode);

    public static string BarcodesDiffer(string shelfCode, string productBarcode) => $"Tag and product barcodes differ: {shelfCode} on the tag, {productBarcode} on the product.";

    public static string InvalidProductBarcode(string barcode) => $"The product barcode {barcode} is not a valid product barcode.";

    public static string UnknownShelfCode(string barcode) => $"The barcode {barcode} is not a valid product barcode. Scan the barcode on the package.";

    public static string LinkedToAnotherProduct(DbEntity.Store store) => string.IsNullOrWhiteSpace(store.Chain) ? ShelfCodeLinkedToAnotherProductAtStore : ShelfCodeLinkedToAnotherProductAtChain;
}
