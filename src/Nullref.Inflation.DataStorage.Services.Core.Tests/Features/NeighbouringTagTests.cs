using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>Two price tags in one photo must never give one tag's barcode to the other as its product's.</summary>
public class NeighbouringTagTests
{
    private const string Cream = "4744695010284";
    private const string Lotion = "4744695010215";

    private static DbEntity.DetectedBarcode At(string value, double left, double top)
        => new() { Value = value, Left = left, Top = top, Width = 800, Height = 80 };

    private static DbEntity.PrintedBarcode OnTag(string value) => new() { Value = value, Place = DbEntity.PrintedBarcode.ShelfTag };

    [Fact]
    public void ACodeTheReaderSawOnATag_IsNotThePackages()
    {
        var (tag, package) = BarcodeReading.Resolve(Cream, Lotion, null, [OnTag(Cream), OnTag(Lotion)]);

        Assert.Equal((Cream, null), (tag, package));
    }

    [Fact]
    public void ACodeLevelWithTheTags_IsAnotherTag_ThoughTheReaderListedOnlyOne()
    {
        // As the two-tag Rimi photo reads whole: one tag, one printed number.
        var (tag, package) = BarcodeReading.Resolve(Cream, Lotion, [At(Cream, 220, 1650), At(Lotion, 2100, 1655)], [OnTag(Cream)]);

        Assert.Equal((Cream, null), (tag, package));
    }

    [Fact]
    public void TheSecondDecodedCode_IsNotTakenForThePackages_WhenItIsATags()
    {
        var (_, package) = BarcodeReading.Resolve(Cream, null, [At(Cream, 220, 1650), At(Lotion, 2100, 1655)], null);

        Assert.Null(package);
    }

    [Fact]
    public void ABarcodeOnThePackageItself_IsStillAccepted()
    {
        const string can = "8002270626883";
        var seen = new DbEntity.PrintedBarcode { Value = can, Place = DbEntity.PrintedBarcode.ProductPackage };

        Assert.Equal(can, BarcodeReading.Resolve(Cream, can, [At(Cream, 220, 1650), At(can, 700, 400)], [OnTag(Cream), seen]).Package);
        // Above the tag and nothing said by the reader.
        Assert.Equal(can, BarcodeReading.Resolve(Cream, null, [At(Cream, 220, 1650), At(can, 700, 400)], null).Package);
    }
}
