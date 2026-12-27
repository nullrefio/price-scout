using System.Globalization;
using System.Text.RegularExpressions;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Utilities;

/// <summary>
/// What shop tags print, turned into the values the pipeline records. The model only transcribes; the arithmetic is done here, where it can be tested. The layouts these rules come from (Walmart, Target, Publix) are each a handful of samples, not a specification.
/// </summary>
public static partial class TagRules
{
    private const int MaxShelfCodes = 20;
    private const int MaxTextLength = 120;

    private enum Family
    {
        Mass,
        Volume,
        Count,
    }

    /// <param name="Base">How much of the family's base measure (gram, millilitre or piece) one of these is.</param>
    private sealed record Measure(Family Family, decimal Base);

    private static readonly Measure s_fluidOunce = new(Family.Volume, 29.5735295625m);
    private static readonly Measure s_ounce = new(Family.Mass, 28.349523125m);

    public static void Apply(DbEntity.CaptureExtraction read)
    {
        read.RawSize = Text(read.RawSize);
        read.PriceText = Text(read.PriceText);
        read.UnitPriceText = Text(read.UnitPriceText);
        read.PriceBadge = Text(read.PriceBadge);
        read.ValidFrom = Text(read.ValidFrom);
        read.ValidUntil = Text(read.ValidUntil);
        read.TagDate = Text(read.TagDate);
        read.Chain = Text(read.Chain);
        read.ShelfCodes = read.ShelfCodes?.Select(Text).OfType<string>().Take(MaxShelfCodes).ToList() is { Count: > 0 } codes ? codes : null;

        read.DepositText = Text(read.DepositText);
        Deposit(read);
        var unitPrice = Deal(read);
        Size(read);
        UnitPriceOf(read, unitPrice);
        SalePrices(read);
        PriceDateOf(read);
        PriceTypeOf(read);
        read.ValidFromDate = Date(read.ValidFrom, read.CurrencyCode);
        read.ValidUntilDate = Date(read.ValidUntil, read.CurrencyCode);
        read.CandidateGtin = Candidate(read.Chain, read.CandidateUpcDigits);
    }

    /// <summary>
    /// The UPC-A a tag's printed digits would be: 10 or 11 digits, padded to 11, with the check digit added. Null unless the chain is one whose tags are known to print it and the result may name a product.
    /// </summary>
    public static string? Candidate(string? chain, string? printed)
    {
        if (chain?.Contains("walmart", StringComparison.OrdinalIgnoreCase) is not true || printed is null)
        {
            return null;
        }

        var digits = printed.Replace(" ", string.Empty).Replace("-", string.Empty);
        if (digits.Length is not (10 or 11) || !digits.All(char.IsAsciiDigit))
        {
            return null;
        }

        var body = digits.PadLeft(11, '0');
        var gtin = body + Gtin.CheckDigit(body).ToString(CultureInfo.InvariantCulture);
        return Gtin.IsProductCode(gtin) ? gtin : null;
    }

    /// <summary>Takes the deposit from the printed text when the model gave no number. Zero is no deposit.</summary>
    private static void Deposit(DbEntity.CaptureExtraction read)
    {
        if (read.DepositAmount is null && read.DepositText is { } text && DepositPattern().Match(text) is { Success: true } match)
        {
            var cents = match.Groups["cents"].Success;
            read.DepositAmount = Number(match.Groups[cents ? "cents" : "n"].Value) / (cents ? 100m : 1m);
        }

        if (read.DepositAmount is not > 0)
        {
            read.DepositAmount = null;
        }
    }

    /// <summary>Makes the price the price of one. Returns it unrounded, for the unit price check.</summary>
    private static decimal? Deal(DbEntity.CaptureExtraction read)
    {
        if (read.PriceText is { } text && DealPattern().Match(text) is { Success: true } match)
        {
            read.DealQuantity = int.Parse(match.Groups["n"].Value, CultureInfo.InvariantCulture);
            read.DealTotal = Number(match.Groups["total"].Value);
        }

        if (read is not { DealQuantity: > 1 and <= 100, DealTotal: > 0 and <= 999_999m })
        {
            read.DealQuantity = null;
            read.DealTotal = null;
            return read.Price;
        }

        var each = read.DealTotal.Value / read.DealQuantity.Value;
        read.Price = Math.Round(each, 2, MidpointRounding.AwayFromZero);
        return each;
    }

    private static void Size(DbEntity.CaptureExtraction read)
    {
        if (read.RawSize is not { } raw || Parse(raw, read.OzKind) is not { } size)
        {
            return;
        }

        var amount = Math.Round(size.Amount * size.Measure.Base, 2, MidpointRounding.AwayFromZero);
        (read.Quantity, read.Unit) = size.Measure.Family switch
        {
            Family.Mass => (amount, UnitConstants.Gram),
            Family.Volume => (amount, UnitConstants.Millilitre),
            _ => (size.Amount, UnitConstants.Piece),
        };

        // OZ alone says nothing about weight or volume.
        if (size.BareOunce && read.OzKind is not ("fluid" or "weight"))
        {
            read.Confidence ??= new DbEntity.ExtractionConfidence();
            read.Confidence.Unit = "low";
            read.Confidence.Quantity = "low";
        }
    }

    /// <summary>A printed size. In <c>6-128 OZ</c> the number before the dash is how many came in a case, and is left out.</summary>
    private static (decimal Amount, Measure Measure, bool BareOunce)? Parse(string raw, string? ozKind)
    {
        var text = PackPattern().Replace(raw.ToUpperInvariant().Replace("ONESZ", "1 EA"), string.Empty).Trim();
        var pounds = PoundsAndOunces().Match(text);
        if (pounds.Success)
        {
            return (Number(pounds.Groups["lb"].Value)!.Value * 16 + Number(pounds.Groups["oz"].Value)!.Value, s_ounce, false);
        }

        var match = SizePattern().Match(text);
        if (!match.Success || Number(match.Groups["n"].Value) is not { } amount || amount <= 0)
        {
            return null;
        }

        var unit = match.Groups["unit"].Value.Replace(".", string.Empty).Replace(" ", string.Empty);
        return MeasureOf(unit, ozKind) is { } measure ? (amount, measure, unit == "OZ") : null;
    }

    private static Measure? MeasureOf(string unit, string? ozKind) => unit switch
    {
        "OZ" => ozKind == "fluid" ? s_fluidOunce : s_ounce,
        "FLOZ" => s_fluidOunce,
        "LB" or "LBS" => new(Family.Mass, 453.59237m),
        "GAL" => new(Family.Volume, 3785.411784m),
        "QT" => new(Family.Volume, 946.352946m),
        "PT" => new(Family.Volume, 473.176473m),
        "G" => new(Family.Mass, 1m),
        "KG" => new(Family.Mass, 1000m),
        "ML" => new(Family.Volume, 1m),
        "L" => new(Family.Volume, 1000m),
        "CT" or "EA" or "EACH" or "PK" => new(Family.Count, 1m),
        _ => null,
    };

    /// <summary>
    /// The printed unit price, per kilogram, litre or piece. It is compared in the unit and to the decimals the tag prints, so that rounding cannot make a right tag look wrong; when it agrees, the exact value is kept for the pipeline's own check.
    /// </summary>
    private static void UnitPriceOf(DbEntity.CaptureExtraction read, decimal? each)
    {
        if (read.UnitPriceText is not { } text || UnitPricePattern().Match(text.ToUpperInvariant()) is not { Success: true } match
            || Number(match.Groups["n"].Value) is not { } printed)
        {
            return;
        }

        var cents = match.Groups["cents"].Success;
        var value = cents ? printed / 100m : printed;
        var unit = match.Groups["unit"].Value.Replace(".", string.Empty).Replace(" ", string.Empty);
        // "PER OZ" means whichever kind of ounce the size is.
        var kind = read.Unit is UnitConstants.Millilitre or UnitConstants.Litre ? "fluid" : "weight";
        if (MeasureOf(unit, kind) is not { } per)
        {
            return;
        }

        var baseSize = per.Family == Family.Count ? 1m : 1000m;
        read.UnitPriceBasis = per.Family switch { Family.Mass => UnitConstants.Kilogram, Family.Volume => UnitConstants.Litre, _ => UnitConstants.Piece };
        read.UnitPriceLabel = Math.Round(value / per.Base * baseSize, 4, MidpointRounding.AwayFromZero);

        if (read is not { Price: > 0, Quantity: > 0, Unit: { } sizeUnit } || each is not { } price)
        {
            return;
        }

        var (family, inBase) = sizeUnit switch
        {
            UnitConstants.Gram => (Family.Mass, read.Quantity.Value),
            UnitConstants.Kilogram => (Family.Mass, read.Quantity.Value * 1000),
            UnitConstants.Millilitre => (Family.Volume, read.Quantity.Value),
            UnitConstants.Litre => (Family.Volume, read.Quantity.Value * 1000),
            _ => (Family.Count, read.Quantity.Value),
        };
        if (family != per.Family)
        {
            return;
        }

        var decimals = match.Groups["n"].Value.Split('.', ',') is [_, var fraction] ? fraction.Length : 0;
        var tolerance = 0.5m * (decimal)Math.Pow(10, -decimals) / (cents ? 100m : 1m);
        // The stored size is rounded, so a hair more than the printed rounding is allowed.
        if (Math.Abs(price / (inBase / per.Base) - value) <= tolerance * 1.01m)
        {
            read.UnitPriceLabel = Math.Round(read.Price.Value / (inBase / baseSize), 4, MidpointRounding.AwayFromZero);
        }
    }

    /// <summary>A tag with a struck-through price: the lower price is charged now, and each printed unit price belongs to the price it was worked from.</summary>
    private static void SalePrices(DbEntity.CaptureExtraction read)
    {
        if (read.RegularPrice is not > 0 || read.RegularPrice == read.Price)
        {
            read.RegularPrice = null;
            read.RegularUnitPrice = null;
            return;
        }

        // The struck-through price is never the lower one, so the two were read the wrong way round.
        if (read.Price > read.RegularPrice)
        {
            (read.Price, read.RegularPrice) = (read.RegularPrice, read.Price);
            (read.UnitPriceLabel, read.RegularUnitPrice) = (read.RegularUnitPrice, read.UnitPriceLabel);
            Doubt(read);
        }

        if (read is not { Price: { } price, RegularPrice: { } regular, Quantity: > 0, Unit: { } unit })
        {
            return;
        }

        if (read.UnitPriceLabel is { } printed && !Fits(price, printed) && Fits(regular, printed))
        {
            (read.UnitPriceLabel, read.RegularUnitPrice) = (read.RegularUnitPrice, printed);
        }

        if ((read.UnitPriceLabel is { } now && !Fits(price, now)) || (read.RegularUnitPrice is { } before && !Fits(regular, before)))
        {
            Doubt(read);
        }

        bool Fits(decimal amount, decimal perUnit)
            => UnitPrice.Calculate(amount, read.Quantity.Value, unit) is not { } calculated || Math.Abs(calculated - perUnit) <= UnitPrice.LabelTolerance;
    }

    private static void Doubt(DbEntity.CaptureExtraction read)
    {
        read.Confidence ??= new DbEntity.ExtractionConfidence();
        read.Confidence.Price = "low";
    }

    /// <summary>The date beside "Uus hind" (new price) says neither that the price starts then nor that it ends, so it is not a validity date.</summary>
    private static void PriceDateOf(DbEntity.CaptureExtraction read)
    {
        read.PriceDateText = Text(read.PriceDateText);
        if (read.ValidFrom is { } from && NewPricePattern().IsMatch(from))
        {
            read.PriceDateText ??= from;
            read.ValidFrom = null;
        }

        if (read.ValidUntil is { } until && NewPricePattern().IsMatch(until))
        {
            read.PriceDateText ??= until;
            read.ValidUntil = null;
        }

        read.PriceDate = Date(read.PriceDateText, read.CurrencyCode);
    }

    /// <summary>A deal, a saving, an end date or sale wording makes it a promotion, so that it is kept out of the regular price trend. A shop's "low price" does not.</summary>
    private static void PriceTypeOf(DbEntity.CaptureExtraction read)
    {
        var wording = read.PriceBadge is { } badge && SalePattern().IsMatch(badge);
        if ((read.DealQuantity is not null || read.RegularPrice > read.Price || read.Savings > 0 || read.ValidUntil is not null || wording) && read.PriceType != PriceTypeConstants.Loyalty)
        {
            read.PriceType = PriceTypeConstants.Promotion;
        }
    }

    /// <summary>Only a date printed with its year: none is made up.</summary>
    private static string? Date(string? text, string? currency)
    {
        if (text is null || DatePattern().Match(text) is not { Success: true } match)
        {
            return null;
        }

        var first = int.Parse(match.Groups["a"].Value, CultureInfo.InvariantCulture);
        var second = int.Parse(match.Groups["b"].Value, CultureInfo.InvariantCulture);
        var year = int.Parse(match.Groups["y"].Value, CultureInfo.InvariantCulture);
        year = year < 100 ? 2000 + year : year;
        var (month, day) = currency == "USD" || second > 12 ? (first, second) : (second, first);
        return month is >= 1 and <= 12 && day >= 1 && day <= DateTime.DaysInMonth(year, month)
            ? new DateOnly(year, month, day).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)
            : null;
    }

    private static decimal? Number(string value)
        => decimal.TryParse(value.Replace(',', '.'), NumberStyles.AllowDecimalPoint, CultureInfo.InvariantCulture, out var number) ? number : null;

    private static string? Text(string? value)
    {
        var text = value?.Replace("\0", string.Empty).Trim();
        return string.IsNullOrEmpty(text) ? null : text.Length <= MaxTextLength ? text : text[..MaxTextLength];
    }

    [GeneratedRegex(@"^\s*(?:BUY\s+)?(?<n>\d{1,2})\s*(?:/|\s+FOR\s+)\s*\$?\s*(?<total>\d+(?:[.,]\d{1,2})?)", RegexOptions.IgnoreCase)]
    private static partial Regex DealPattern();

    [GeneratedRegex(@"(?<cents>\d{1,3})\s*[¢c]\b|(?<cents>\d{1,3})\s*¢|(?<n>\d+[.,]\d{1,2})")]
    private static partial Regex DepositPattern();

    [GeneratedRegex(@"^\s*\d+\s*-\s*(?=\d)")]
    private static partial Regex PackPattern();

    [GeneratedRegex(@"^(?<lb>\d+(?:[.,]\d+)?)\s*LBS?\.?\s+(?<oz>\d+(?:[.,]\d+)?)\s*OZ\.?$")]
    private static partial Regex PoundsAndOunces();

    [GeneratedRegex(@"^(?<n>\d+(?:[.,]\d+)?)\s*(?<unit>FL\.?\s*OZ|OZ|LBS?|GAL|QT|PT|KG|ML|G|L|CT|EACH|EA|PK)\.?(?:\s.*)?$")]
    private static partial Regex SizePattern();

    [GeneratedRegex(@"(?<n>\d+(?:[.,]\d+)?)\s*(?<cents>¢)?\s*(?:PER|/)\s*(?<unit>FL\.?\s*OZ|OZ|LB|EACH|EA|CT|KG|ML|G|L|GAL|QT|PT)\b")]
    private static partial Regex UnitPricePattern();

    [GeneratedRegex(@"UUS\s+HIND", RegexOptions.IgnoreCase)]
    private static partial Regex NewPricePattern();

    [GeneratedRegex(@"\b(SAVE|SALE|CLEARANCE|ROLLBACK|WAS|DEAL|BOGO|AS ADVERTISED|SOODUSHIND|SOODUS|KAMPAANIA)\b", RegexOptions.IgnoreCase)]
    private static partial Regex SalePattern();

    [GeneratedRegex(@"(?<a>\d{1,2})[/.](?<b>\d{1,2})[/.](?<y>\d{4}|\d{2})(?!\d)")]
    private static partial Regex DatePattern();
}
