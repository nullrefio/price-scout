using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using SkiaSharp;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>A shelf photo turned upright and capped, and the pieces cut from it. Re-encoding also drops the original's metadata, location included.</summary>
public sealed class ShelfImage : IDisposable
{
    /// <summary>Above any phone camera's ordinary output; a larger header is refused before anything is decoded.</summary>
    private const long MaxPixels = 64_000_000;

    /// <summary>High, because a cut is the whole evidence for one tag: nothing is shrunk on the way in.</summary>
    private const int Quality = 95;

    /// <summary>The longest side of the picture sent whole to the model. The API refuses an image over 5 MB and a model shrinks a large one itself, so more pixels would only cost time. Tags are cut from the full-size photo, not from this.</summary>
    public const int ModelEdge = 3000;

    /// <summary>The largest photo sent to the model as it is: below the API's 5 MB image limit once encoded as base64 (a third larger).</summary>
    public const int ModelAsIsBytes = 3 * 1024 * 1024;

    /// <summary>Room around a tag, as a share of its size, for a box drawn a little tight.</summary>
    private const double Margin = 0.12;

    private readonly SKBitmap _bitmap;

    private ShelfImage(SKBitmap bitmap, int sourceWidth, int sourceHeight)
    {
        _bitmap = bitmap;
        SourceWidth = sourceWidth;
        SourceHeight = sourceHeight;
    }

    /// <summary>The photo's size upright, before it was made smaller.</summary>
    public int SourceWidth { get; }

    public int SourceHeight { get; }

    /// <summary>Null when the bytes are not an image that can be read. A <paramref name="maxEdge"/> of 0 or less keeps every pixel.</summary>
    public static ShelfImage? Open(byte[] photo, int maxEdge)
    {
        using var data = SKData.CreateCopy(photo);
        using var codec = SKCodec.Create(data);
        if (codec is null || (long)codec.Info.Width * codec.Info.Height > MaxPixels)
        {
            return null;
        }

        var decoded = SKBitmap.Decode(codec);
        if (decoded is null)
        {
            return null;
        }

        var origin = codec.EncodedOrigin;
        if (origin == SKEncodedOrigin.TopLeft && (maxEdge <= 0 || Math.Max(decoded.Width, decoded.Height) <= maxEdge))
        {
            // Upright and small enough already: keep the decoded picture itself, not a second copy of it. A full-size photo is large.
            return new ShelfImage(decoded, decoded.Width, decoded.Height);
        }

        using (decoded)
        {
            return Upright(decoded, origin, maxEdge);
        }
    }

    private static ShelfImage Upright(SKBitmap decoded, SKEncodedOrigin origin, int maxEdge)
    {
        var turned = origin is SKEncodedOrigin.LeftTop or SKEncodedOrigin.RightTop or SKEncodedOrigin.RightBottom or SKEncodedOrigin.LeftBottom;
        var (width, height) = turned ? (decoded.Height, decoded.Width) : (decoded.Width, decoded.Height);
        var scale = maxEdge <= 0 ? 1f : Math.Min(1f, (float)maxEdge / Math.Max(width, height));
        var upright = new SKBitmap(Math.Max(1, (int)(width * scale)), Math.Max(1, (int)(height * scale)));
        using var canvas = new SKCanvas(upright);
        canvas.Scale(scale);
        var (w, h) = (width, height);
        var matrix = origin switch
        {
            SKEncodedOrigin.TopRight => new SKMatrix(-1, 0, w, 0, 1, 0, 0, 0, 1),
            SKEncodedOrigin.BottomRight => new SKMatrix(-1, 0, w, 0, -1, h, 0, 0, 1),
            SKEncodedOrigin.BottomLeft => new SKMatrix(1, 0, 0, 0, -1, h, 0, 0, 1),
            SKEncodedOrigin.LeftTop => new SKMatrix(0, 1, 0, 1, 0, 0, 0, 0, 1),
            SKEncodedOrigin.RightTop => new SKMatrix(0, -1, w, 1, 0, 0, 0, 0, 1),
            SKEncodedOrigin.RightBottom => new SKMatrix(0, -1, w, -1, 0, h, 0, 0, 1),
            SKEncodedOrigin.LeftBottom => new SKMatrix(0, 1, 0, -1, 0, h, 0, 0, 1),
            _ => SKMatrix.Identity,
        };
        canvas.Concat(in matrix);
        using var image = SKImage.FromBitmap(decoded);
        canvas.DrawImage(image, 0, 0, new SKSamplingOptions(SKCubicResampler.Mitchell));
        canvas.Flush();
        return new ShelfImage(upright, width, height);
    }

    /// <summary>The setting as used: 0 or less keeps every pixel, anything else is kept between 800 and 6000.</summary>
    public static int EdgeSetting(int configured) => configured <= 0 ? 0 : Math.Clamp(configured, 800, 6000);

    public byte[] Jpeg() => Encode(_bitmap);

    /// <summary>The whole picture for the model: at most <see cref="ModelEdge"/> pixels on its long side.</summary>
    public byte[] ModelJpeg()
    {
        var longSide = Math.Max(_bitmap.Width, _bitmap.Height);
        if (longSide <= ModelEdge)
        {
            return Encode(_bitmap);
        }

        var scale = (float)ModelEdge / longSide;
        using var smaller = _bitmap.Resize(new SKImageInfo((int)(_bitmap.Width * scale), (int)(_bitmap.Height * scale)), new SKSamplingOptions(SKCubicResampler.Mitchell));
        return Encode(smaller);
    }

    /// <summary>A photo as the model can take it: unchanged when small enough, else the same picture at <see cref="ModelEdge"/>.</summary>
    public static byte[] ForModel(byte[] photo)
    {
        if (photo.Length <= ModelAsIsBytes)
        {
            return photo;
        }

        using var image = Open(photo, ModelEdge);
        return image?.Jpeg() ?? photo;
    }

    /// <summary>The tag at <paramref name="box"/>, or null when the box covers nothing.</summary>
    public byte[]? Crop(TagBox? box, double margin = Margin)
    {
        if (box is null || !(box.Width > 0 && box.Height > 0))
        {
            return null;
        }

        var left = Pixel(box.X - box.Width * margin, _bitmap.Width);
        var top = Pixel(box.Y - box.Height * margin, _bitmap.Height);
        var right = Pixel(box.X + box.Width * (1 + margin), _bitmap.Width);
        var bottom = Pixel(box.Y + box.Height * (1 + margin), _bitmap.Height);
        if (right - left < 8 || bottom - top < 8)
        {
            return null;
        }

        using var part = new SKBitmap();
        return _bitmap.ExtractSubset(part, new SKRectI(left, top, right, bottom)) ? Encode(part) : null;
    }

    /// <summary>The tag at <paramref name="box"/> by itself, drawn at <paramref name="edge"/> pixels when it is smaller than <paramref name="smallerThan"/> on its long side, so small print can be read.</summary>
    public byte[]? Enlarged(TagBox box, int smallerThan, int edge, double margin = Margin)
    {
        if (Crop(box, margin) is not { } cut)
        {
            return null;
        }

        using var part = SKBitmap.Decode(cut);
        var longSide = Math.Max(part.Width, part.Height);
        if (longSide >= smallerThan)
        {
            return cut;
        }

        var scale = (float)edge / longSide;
        using var larger = part.Resize(new SKImageInfo((int)(part.Width * scale), (int)(part.Height * scale)), new SKSamplingOptions(SKCubicResampler.Mitchell));
        return Encode(larger);
    }

    public void Dispose() => _bitmap.Dispose();

    private static int Pixel(double fraction, int length) => (int)Math.Round(Math.Clamp(fraction, 0, 1) * length);

    private static byte[] Encode(SKBitmap bitmap)
    {
        using var image = SKImage.FromBitmap(bitmap);
        using var encoded = image.Encode(SKEncodedImageFormat.Jpeg, Quality);
        return encoded.ToArray();
    }
}
