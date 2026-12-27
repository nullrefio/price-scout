namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>One barcode the phone decoded in the photo, stored in <see cref="Capture.DetectedBarcodes"/>. The box is in pixels of the photo.</summary>
[ModelIgnore]
public class DetectedBarcode
{
    public string Value { get; set; } = string.Empty;

    public string? Format { get; set; }

    public double Left { get; set; }

    public double Top { get; set; }

    public double Width { get; set; }

    public double Height { get; set; }
}

/// <summary>A barcode number the label reader saw printed as digits, stored in <see cref="CaptureExtraction.PrintedBarcodes"/>.</summary>
[ModelIgnore]
public class PrintedBarcode
{
    public const string ShelfTag = "shelfTag";
    public const string ProductPackage = "productPackage";

    public string? Value { get; set; }

    /// <summary><see cref="ShelfTag"/>, <see cref="ProductPackage"/> or <c>unknown</c>.</summary>
    public string? Place { get; set; }
}
