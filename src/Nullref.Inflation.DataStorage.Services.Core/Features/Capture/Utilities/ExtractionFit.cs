using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>What an extractor returns comes from a photo, so it is cut to what the columns can hold before it is stored or used.</summary>
public static class ExtractionFit
{
    private const decimal AmountMaximum = 999_999_999m;

    public static DbEntity.CaptureExtraction Fit(this DbEntity.CaptureExtraction source)
    {
        var nameRaw = Text(source.NameRaw, DbEntity.CaptureExtraction.MaxLengthValues.NameRaw);
        var language = Language(source.NameLanguage);
        var fitted = new DbEntity.CaptureExtraction
        {
        Gtin = Text(source.Gtin, DbEntity.CaptureExtraction.MaxLengthValues.Gtin),
        NameRaw = nameRaw,
        NameEn = Text(source.NameEn, DbEntity.CaptureExtraction.MaxLengthValues.NameEn) ?? (language == "en" ? nameRaw : null),
        NameLanguage = language,
        Brand = Text(source.Brand, DbEntity.CaptureExtraction.MaxLengthValues.Brand),
        Grade = Text(source.Grade, DbEntity.CaptureExtraction.MaxLengthValues.Grade),
        Quantity = Amount(source.Quantity),
        Unit = source.Unit == UnitConstants.Unknown ? null : source.Unit,
        Price = Amount(source.Price),
        RegularPrice = Amount(source.RegularPrice),
        RegularUnitPrice = Amount(source.RegularUnitPrice),
        PriceDateText = source.PriceDateText,
        DepositAmount = Amount(source.DepositAmount),
        DepositText = source.DepositText,
        CurrencyCode = source.CurrencyCode?.Trim() is { Length: DbEntity.CaptureExtraction.MaxLengthValues.CurrencyCode } code ? code.ToUpperInvariant() : null,
        PriceType = source.PriceType == PriceTypeConstants.Unknown ? null : source.PriceType,
        UnitPriceLabel = Amount(source.UnitPriceLabel),
        UnitPriceBasis = source.UnitPriceBasis == UnitConstants.Unknown ? null : source.UnitPriceBasis,
        Confidence = source.Confidence,
        RawSize = source.RawSize,
        PriceText = source.PriceText,
        UnitPriceText = source.UnitPriceText,
        PriceBadge = source.PriceBadge,
        Savings = Amount(source.Savings),
        ValidFrom = source.ValidFrom,
        ValidUntil = source.ValidUntil,
        TagDate = source.TagDate,
        ShelfCodes = source.ShelfCodes,
        PrintedBarcodes = source.PrintedBarcodes?
            .Where(x => x is not null)
            .Select(x => new DbEntity.PrintedBarcode { Value = Text(x.Value, DbEntity.CaptureExtraction.MaxLengthValues.Gtin), Place = Text(x.Place, 20) })
            .Where(x => x.Value is not null)
            .Take(DetectedBarcodes.Max)
            .ToList(),
        Chain = source.Chain,
        CandidateUpcDigits = Text(source.CandidateUpcDigits, 20),
        DealQuantity = source.DealQuantity,
        DealTotal = Amount(source.DealTotal),
        OzKind = source.OzKind?.Trim().ToLowerInvariant(),
        };
        TagRules.Apply(fitted);
        return fitted;
    }

    private static string? Language(string? value)
        => value?.Trim() is { Length: DbEntity.CaptureExtraction.MaxLengthValues.NameLanguage } code && code.All(char.IsAsciiLetter) ? code.ToLowerInvariant() : null;

    private static string? Text(string? value, int maxLength)
    {
        // PostgreSQL text cannot hold a NUL.
        var text = value?.Replace("\0", string.Empty).Trim();
        if (string.IsNullOrEmpty(text))
        {
            return null;
        }

        if (text.Length <= maxLength)
        {
            return text;
        }

        var length = char.IsHighSurrogate(text[maxLength - 1]) ? maxLength - 1 : maxLength;
        return text[..length];
    }

    private static decimal? Amount(decimal? value) => value is >= 0 and <= AmountMaximum ? value : null;
}
