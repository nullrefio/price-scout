namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>Which barcode in a photo is the shelf tag's and which the package's, from what the phone decoded and what the label reader saw printed.</summary>
public static class BarcodeReading
{
    public const string Decoded = "Decoded";
    public const string PrintedDigits = "PrintedDigits";

    /// <param name="scanned">The tag's code as the phone sent it.</param>
    /// <param name="product">The package's code as the phone sent it.</param>
    /// <returns>A code is added only when it passes the GTIN rule; what the phone sent is otherwise left as it is.</returns>
    public static (string? Tag, string? Package) Resolve(string? scanned, string? product, IReadOnlyList<DbEntity.DetectedBarcode>? detected, IReadOnlyList<DbEntity.PrintedBarcode>? printed)
    {
        var codes = (detected ?? []).Select(x => x.Value).Where(Gtin.IsProductCode).ToList();
        var onTag = Printed(printed, DbEntity.PrintedBarcode.ShelfTag);
        var onPackage = Printed(printed, DbEntity.PrintedBarcode.ProductPackage);

        var tag = scanned;
        var package = product;

        // The phone found one code and took it for the tag's, but the reader saw that number only on the package.
        if (package is null && tag is not null && codes.Count(x => Same(x, tag)) == 1
            && onPackage.Any(x => Same(x, tag)) && !onTag.Any(x => Same(x, tag)))
        {
            package = tag;
            tag = null;
        }

        tag ??= onTag.FirstOrDefault();

        // Another price tag's barcode is not this product's, whoever called it the package's.
        if (package is not null && AnotherTags(package))
        {
            package = null;
        }

        package ??= onPackage.FirstOrDefault();

        // With no position from the reader, a second decoded code is the package's: another number, or the same one somewhere else.
        if (package is null && tag is not null && codes.Count >= 2)
        {
            package = codes.FirstOrDefault(x => !Same(x, tag) && !AnotherTags(x))
                // The same number twice: the tag's and the package's own.
                ?? (codes.Count(x => Same(x, tag)) >= 2 ? codes.First(x => Same(x, tag)) : null);
        }

        return (tag, package);

        // A different number from this tag's that was read on a tag and on no package, or that sits beside this tag's barcode as tags on a shelf edge do.
        bool AnotherTags(string code)
            => tag is not null && !Same(code, tag)
                && ((onTag.Any(x => Same(x, tag)) && onTag.Any(x => Same(x, code)) && !onPackage.Any(x => Same(x, code))) || SideBySide(detected, tag, code));
    }

    /// <summary>Two barcodes of one printed size, level with each other and apart: the tags of a shelf edge.</summary>
    private static bool SideBySide(IReadOnlyList<DbEntity.DetectedBarcode>? detected, string first, string second)
    {
        var a = detected?.FirstOrDefault(x => Same(x.Value, first));
        var b = detected?.FirstOrDefault(x => Same(x.Value, second));
        if (a is not { Width: > 0, Height: > 0 } || b is not { Width: > 0, Height: > 0 })
        {
            return false;
        }

        return Alike(a.Width, b.Width) && Alike(a.Height, b.Height)
            && Math.Abs(a.Top + a.Height / 2 - (b.Top + b.Height / 2)) < Math.Min(a.Height, b.Height) / 2
            && Math.Abs(a.Left - b.Left) > Math.Max(a.Width, b.Width);

        static bool Alike(double x, double y) => Math.Min(x, y) >= Math.Max(x, y) * 0.8;
    }

    /// <summary>How a code on a capture was come by, or null when neither the decoder nor the reader saw it.</summary>
    public static string? Source(string? code, IReadOnlyList<DbEntity.DetectedBarcode>? detected, IReadOnlyList<DbEntity.PrintedBarcode>? printed)
        => code is null ? null
            : detected?.Any(x => Same(x.Value, code)) == true ? Decoded
            : printed?.Any(x => Same(x.Value, code)) == true ? PrintedDigits
            : null;

    /// <summary>
    /// The digits of one barcode that the reader returned as several short numbers, such as <c>000112</c> and <c>677973</c> for a tag printing <c>5 000112 677973</c>: the digits of each run of two to four neighbouring numbers joined, when the join has the length of a barcode (8, 12 or 13 digits). Longest first. The caller decides which of them stands for a product.
    /// </summary>
    public static List<string> Joined(IReadOnlyList<string>? groups)
    {
        var digits = (groups ?? []).Select(x => new string((x ?? string.Empty).Where(char.IsAsciiDigit).ToArray())).ToList();
        var found = new List<string>();
        for (var start = 0; start < digits.Count; start++)
        {
            var joined = digits[start];
            for (var end = start + 1; end < digits.Count && end < start + 4; end++)
            {
                joined += digits[end];
                if (joined.Length is 8 or 12 or 13 && !found.Contains(joined))
                {
                    found.Add(joined);
                }
            }
        }

        return [.. found.OrderByDescending(x => x.Length)];
    }

    /// <summary>Both are product codes, and the same one.</summary>
    public static bool Match(string? tag, string? package)
        => Gtin.IsProductCode(tag) && Gtin.IsProductCode(package) && Same(tag, package);

    private static List<string> Printed(IReadOnlyList<DbEntity.PrintedBarcode>? printed, string place)
        => (printed ?? []).Where(x => x.Place == place)
            .Select(x => new string((x.Value ?? string.Empty).Where(char.IsAsciiDigit).ToArray()))
            .Where(Gtin.IsProductCode)
            .ToList();

    private static bool Same(string? first, string? second)
        => Gtin.TryNormalize(first, out var a) && Gtin.TryNormalize(second, out var b) && a == b;
}
