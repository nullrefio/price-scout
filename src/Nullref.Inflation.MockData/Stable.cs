using System.Security.Cryptography;
using System.Text;

namespace Nullref.Inflation.MockData;

/// <summary>
/// Every random-looking value is a function of its name, not of the order it was asked for in, so adding one thing does not reshuffle the rest. <c>Random</c> and <c>string.GetHashCode</c> are not stable across runs or runtimes.
/// </summary>
public static class Stable
{
    private static byte[] Hash(string key) => SHA256.HashData(Encoding.UTF8.GetBytes("inflation-mock:" + key));

    /// <summary>A number in [0, 1).</summary>
    public static double Unit(string key) => (BitConverter.ToUInt64(Hash(key)) >> 11) * (1.0 / (1UL << 53));

    public static double Between(string key, double low, double high) => low + (high - low) * Unit(key);

    public static int Next(string key, int count) => (int)(Unit(key) * count);

    public static Guid Id(string key) => new(Hash(key).AsSpan(0, 16));
}
