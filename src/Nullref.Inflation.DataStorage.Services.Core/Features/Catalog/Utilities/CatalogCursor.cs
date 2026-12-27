using System.Buffers.Binary;
using System.Buffers.Text;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;

/// <summary>The last row a catalog page returned: its last-modified time and id. Travels as opaque base64url text.</summary>
public readonly record struct CatalogCursor(DateTime ModifiedTimestamp, Guid Id)
{
    private const int TicksBytes = sizeof(long);
    private const int GuidBytes = 16;
    private const int Length = TicksBytes + GuidBytes;

    public string Encode()
    {
        Span<byte> bytes = stackalloc byte[Length];
        BinaryPrimitives.WriteInt64BigEndian(bytes, ModifiedTimestamp.ToUniversalTime().Ticks);
        Id.TryWriteBytes(bytes[TicksBytes..], bigEndian: true, out _);
        return Base64Url.EncodeToString(bytes);
    }

    public static bool TryDecode(string? value, out CatalogCursor cursor)
    {
        cursor = default;
        if (string.IsNullOrEmpty(value) || value.Length > 64)
        {
            return false;
        }

        Span<byte> bytes = stackalloc byte[48];
        if (!Base64Url.IsValid(value) || Base64Url.DecodeFromChars(value, bytes, out _, out var written) != System.Buffers.OperationStatus.Done || written != Length)
        {
            return false;
        }

        var ticks = BinaryPrimitives.ReadInt64BigEndian(bytes);
        if (ticks is <= 0 || ticks > DateTime.MaxValue.Ticks)
        {
            return false;
        }

        cursor = new CatalogCursor(new DateTime(ticks, DateTimeKind.Utc), new Guid(bytes.Slice(TicksBytes, GuidBytes), bigEndian: true));
        return true;
    }
}
