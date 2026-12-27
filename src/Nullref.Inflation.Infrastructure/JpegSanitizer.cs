namespace Nullref.Inflation.Infrastructure;

/// <summary>
/// Removes metadata from a JPEG without re-encoding it. Every APPn and comment segment is dropped except Adobe's APP14 (the decoder needs it to read the colours), anything after the end-of-image marker is dropped, and the EXIF orientation is written back as the only EXIF tag.
/// </summary>
public static class JpegSanitizer
{
    private const byte Marker = 0xFF;
    private const byte StartOfImage = 0xD8;
    private const byte EndOfImage = 0xD9;
    private const byte StartOfScan = 0xDA;
    private const byte App0 = 0xE0;
    private const byte App1 = 0xE1;
    private const byte App14 = 0xEE;
    private const byte App15 = 0xEF;
    private const byte Comment = 0xFE;
    private const ushort OrientationTag = 0x0112;

    public static bool HasJpegMagic(ReadOnlySpan<byte> data) => data.Length >= 3 && data[0] == Marker && data[1] == StartOfImage && data[2] == Marker;

    /// <summary>False when the data is not a complete, well-formed JPEG.</summary>
    public static bool TryStripMetadata(ReadOnlySpan<byte> data, out byte[] result)
    {
        result = [];
        if (!HasJpegMagic(data))
        {
            return false;
        }

        var body = new MemoryStream(data.Length);
        ushort? orientation = null;
        var hasFrame = false;
        var hasScan = false;
        var position = 2;

        while (position < data.Length)
        {
            if (data[position] != Marker)
            {
                return false;
            }

            // Any number of fill bytes may precede a marker.
            while (position < data.Length && data[position] == Marker)
            {
                position++;
            }

            if (position >= data.Length)
            {
                return false;
            }

            var code = data[position++];
            if (code == EndOfImage)
            {
                if (!hasFrame || !hasScan)
                {
                    return false;
                }

                body.WriteByte(Marker);
                body.WriteByte(EndOfImage);
                result = Assemble(orientation, body);
                return true;
            }

            // Markers with no payload.
            if (code is 0x01 or (>= 0xD0 and <= 0xD7))
            {
                body.WriteByte(Marker);
                body.WriteByte(code);
                continue;
            }

            if (code is 0x00 or StartOfImage || position + 2 > data.Length)
            {
                return false;
            }

            var length = (data[position] << 8) | data[position + 1];
            if (length < 2 || position + length > data.Length)
            {
                return false;
            }

            var payload = data.Slice(position + 2, length - 2);
            if (code == App1)
            {
                orientation ??= ReadOrientation(payload);
            }

            var isMetadata = code == Comment || (code is >= App0 and <= App15 && code != App14);
            if (!isMetadata)
            {
                body.WriteByte(Marker);
                body.WriteByte(code);
                body.Write(data.Slice(position, length));
            }

            position += length;
            hasFrame |= code is >= 0xC0 and <= 0xCF and not (0xC4 or 0xC8 or 0xCC);

            if (code == StartOfScan)
            {
                hasScan = true;
                var start = position;
                position = FindEndOfScan(data, position);
                body.Write(data[start..position]);
            }
        }

        return false;
    }

    /// <summary>The position of the first marker after the entropy-coded data. A stuffed byte (FF 00) and a restart marker belong to the data.</summary>
    private static int FindEndOfScan(ReadOnlySpan<byte> data, int position)
    {
        while (position + 1 < data.Length)
        {
            if (data[position] == Marker && data[position + 1] != 0x00 && data[position + 1] is not (>= 0xD0 and <= 0xD7) && data[position + 1] != Marker)
            {
                return position;
            }

            position++;
        }

        return data.Length;
    }

    /// <summary>The orientation (1 to 8) in an EXIF APP1 payload, or null.</summary>
    public static ushort? ReadOrientation(ReadOnlySpan<byte> payload)
    {
        if (payload.Length < 14 || !payload[..6].SequenceEqual("Exif\0\0"u8))
        {
            return null;
        }

        var tiff = payload[6..];
        var little = tiff[0] == (byte)'I';
        var ifd = ReadUInt32(tiff, 4, little);
        if (ifd > (uint)tiff.Length - 2)
        {
            return null;
        }

        var count = ReadUInt16(tiff, (int)ifd, little);
        for (var i = 0; i < count; i++)
        {
            var entry = (int)ifd + 2 + (i * 12);
            if (entry + 12 > tiff.Length)
            {
                return null;
            }

            if (ReadUInt16(tiff, entry, little) == OrientationTag)
            {
                var value = ReadUInt16(tiff, entry + 8, little);
                return value is >= 1 and <= 8 ? value : null;
            }
        }

        return null;
    }

    private static byte[] Assemble(ushort? orientation, MemoryStream body)
    {
        var output = new MemoryStream((int)body.Length + 40);
        output.WriteByte(Marker);
        output.WriteByte(StartOfImage);
        if (orientation is { } value)
        {
            // APP1, big-endian TIFF, one IFD holding the orientation as a SHORT.
            output.Write([Marker, App1, 0x00, 0x22, (byte)'E', (byte)'x', (byte)'i', (byte)'f', 0x00, 0x00, (byte)'M', (byte)'M', 0x00, 0x2A, 0x00, 0x00, 0x00, 0x08, 0x00, 0x01, 0x01, 0x12, 0x00, 0x03, 0x00, 0x00, 0x00, 0x01, 0x00, (byte)value, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]);
        }

        body.WriteTo(output);
        return output.ToArray();
    }

    private static ushort ReadUInt16(ReadOnlySpan<byte> data, int offset, bool little)
        => little ? (ushort)(data[offset] | (data[offset + 1] << 8)) : (ushort)((data[offset] << 8) | data[offset + 1]);

    private static uint ReadUInt32(ReadOnlySpan<byte> data, int offset, bool little)
        => little
            ? (uint)(ReadUInt16(data, offset, little) | (ReadUInt16(data, offset + 2, little) << 16))
            : (uint)((ReadUInt16(data, offset, little) << 16) | ReadUInt16(data, offset + 2, little));
}
