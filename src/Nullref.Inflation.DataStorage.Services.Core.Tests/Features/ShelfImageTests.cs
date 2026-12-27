using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using SkiaSharp;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>Photos are kept at full size so that small tags stay readable; only the picture sent whole to the model is limited.</summary>
public class ShelfImageTests
{
    private static byte[] Photo(int width, int height)
    {
        using var bitmap = new SKBitmap(width, height);
        bitmap.Erase(SKColors.White);
        using var image = SKImage.FromBitmap(bitmap);
        using var data = image.Encode(SKEncodedImageFormat.Jpeg, 90);
        return data.ToArray();
    }

    private static (int Width, int Height) Size(byte[] jpeg)
    {
        using var bitmap = SKBitmap.Decode(jpeg);
        return (bitmap.Width, bitmap.Height);
    }

    [Fact]
    public void Open_WithNoLimit_KeepsEveryPixel()
    {
        using var image = ShelfImage.Open(Photo(4000, 3000), 0)!;

        Assert.Equal((4000, 3000), Size(image.Jpeg()));
    }

    [Fact]
    public void Open_WithALimit_StillShrinks()
    {
        using var image = ShelfImage.Open(Photo(4000, 3000), 2000)!;

        Assert.Equal((2000, 1500), Size(image.Jpeg()));
    }

    [Fact]
    public void ModelJpeg_OfALargePhoto_IsCappedButTheTagsAreStillCutFromTheFullSize()
    {
        using var image = ShelfImage.Open(Photo(6000, 4000), 0)!;

        Assert.Equal((3000, 2000), Size(image.ModelJpeg()));
        var cut = image.Crop(new TagBox(0, 0, 0.5, 0.5), 0);
        Assert.Equal((3000, 2000), Size(cut!));
    }

    [Fact]
    public void ModelJpeg_OfASmallPhoto_IsNotShrunk()
    {
        using var image = ShelfImage.Open(Photo(2000, 1000), 0)!;

        Assert.Equal((2000, 1000), Size(image.ModelJpeg()));
    }

    [Fact]
    public void ForModel_LeavesASmallPhotoAlone_AndShrinksALargeOne()
    {
        var small = Photo(800, 600);
        Assert.Same(small, ShelfImage.ForModel(small));

        // Noise does not compress, so this is well over the limit.
        using var noise = new SKBitmap(4000, 3000);
        new Random(1).NextBytes(noise.GetPixelSpan());
        using var picture = SKImage.FromBitmap(noise);
        using var data = picture.Encode(SKEncodedImageFormat.Jpeg, 95);
        var large = data.ToArray();
        Assert.True(large.Length > ShelfImage.ModelAsIsBytes);

        var shrunk = ShelfImage.ForModel(large);

        Assert.Equal((3000, 2250), Size(shrunk));
    }

    [Theory]
    [InlineData(0, 0)]
    [InlineData(-5, 0)]
    [InlineData(100, 800)]
    [InlineData(3000, 3000)]
    [InlineData(9000, 6000)]
    public void EdgeSetting_ZeroMeansNoLimit_AndOthersAreKeptInRange(int configured, int expected)
        => Assert.Equal(expected, ShelfImage.EdgeSetting(configured));
}
