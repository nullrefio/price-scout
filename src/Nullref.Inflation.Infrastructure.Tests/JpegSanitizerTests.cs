using System.Text;

namespace Nullref.Inflation.Infrastructure.Tests;

public class JpegSanitizerTests
{
    private static byte[] Segment(byte code, byte[] payload) => [0xFF, code, (byte)((payload.Length + 2) >> 8), (byte)(payload.Length + 2), .. payload];

    private static byte[] Exif(ushort orientation, bool littleEndian)
    {
        byte[] tiff = littleEndian
            ? [0x49, 0x49, 0x2A, 0x00, 0x08, 0, 0, 0, 0x02, 0x00, 0x25, 0x88, 0x04, 0x00, 0x01, 0, 0, 0, 0x26, 0, 0, 0, 0x12, 0x01, 0x03, 0x00, 0x01, 0, 0, 0, (byte)orientation, 0, 0, 0]
            : [0x4D, 0x4D, 0x00, 0x2A, 0, 0, 0, 0x08, 0x00, 0x02, 0x88, 0x25, 0x00, 0x04, 0, 0, 0, 0x01, 0, 0, 0, 0x26, 0x01, 0x12, 0x00, 0x03, 0, 0, 0, 0x01, 0, (byte)orientation, 0, 0];
        return [.. "Exif\0\0"u8, .. tiff, .. "GPS-SECRET"u8];
    }

    private static byte[] Jpeg(params byte[][] metadata) =>
    [
        0xFF, 0xD8,
        .. metadata.SelectMany(x => x),
        .. Segment(0xC0, [1, 2]),
        .. Segment(0xDA, [1, 2]), 0x11, 0xFF, 0x00, 0xFF, 0xD0, 0x22,
        .. Segment(0xC4, [3]),
        .. Segment(0xDA, [4]), 0x33,
        0xFF, 0xD9,
    ];

    private static string Text(byte[] data) => Encoding.Latin1.GetString(data);

    [Theory]
    [InlineData(true)]
    [InlineData(false)]
    public void TryStripMetadata_ExifAndComments_KeepOnlyTheOrientation(bool littleEndian)
    {
        var input = Jpeg(
            Segment(0xE0, [.. "JFIF"u8]),
            Segment(0xE1, Exif(6, littleEndian)),
            Segment(0xE1, [.. "http://ns.adobe.com/xap/1.0/ XMP-SECRET"u8]),
            Segment(0xED, [.. "IPTC-SECRET"u8]),
            Segment(0xFE, [.. "COMMENT-SECRET"u8]));

        Assert.True(JpegSanitizer.TryStripMetadata([.. input, .. "TRAILING-SECRET"u8], out var result));

        Assert.DoesNotContain("SECRET", Text(result));
        Assert.DoesNotContain("JFIF", Text(result));
        Assert.Equal((byte)0xE1, result[3]);
        Assert.Equal((ushort)6, JpegSanitizer.ReadOrientation(result.AsSpan(6, 32)));
        Assert.Equal([0xFF, 0xD9], result[^2..]);
        Assert.Contains(Text(new byte[] { 0x11, 0xFF, 0x00, 0xFF, 0xD0, 0x22 }), Text(result));
        Assert.Equal((byte)0x33, result[^3]);
    }

    [Fact]
    public void TryStripMetadata_NoExif_WritesNone()
    {
        var input = Jpeg();

        Assert.True(JpegSanitizer.TryStripMetadata(input, out var result));

        Assert.Equal(input, result);
    }

    [Fact]
    public void TryStripMetadata_AdobeColourSegment_IsKept()
    {
        Assert.True(JpegSanitizer.TryStripMetadata(Jpeg(Segment(0xEE, [.. "Adobe"u8])), out var result));

        Assert.Contains("Adobe", Text(result));
    }

    [Theory]
    [InlineData(new byte[] { })]
    [InlineData(new byte[] { 0x89, 0x50, 0x4E, 0x47 })]
    [InlineData(new byte[] { 0xFF, 0xD8, 0xFF, 0xD9 })]
    [InlineData(new byte[] { 0xFF, 0xD8, 0xFF, 0xE1, 0xFF, 0xFF, 0x00 })]
    [InlineData(new byte[] { 0xFF, 0xD8, 0xFF, 0xC0, 0x00, 0x04, 0x01, 0x02, 0xFF, 0xDA, 0x00, 0x04, 0x01, 0x02, 0x11 })]
    public void TryStripMetadata_NotACompleteJpeg_IsFalse(byte[] input)
        => Assert.False(JpegSanitizer.TryStripMetadata(input, out _));
}
