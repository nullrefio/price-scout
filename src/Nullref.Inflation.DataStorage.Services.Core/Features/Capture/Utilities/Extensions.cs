using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

public static class Extensions
{
    public static IQueryable<DbEntity.Capture> WithCaptureIncludes(this IQueryable<DbEntity.Capture> source)
        => source.Include(x => x.Store).Include(x => x.PriceObservation!).ThenInclude(x => x.Product).Include(x => x.MatchedProduct);

    public static CaptureModel ToModel(this DbEntity.Capture item, TagTrust trust)
    {
        var read = item.Extraction;
        var recorded = item.PriceObservation;
        var product = recorded?.Product ?? item.MatchedProduct;
        var nameEn = recorded is null ? item.NameEn ?? product?.NameEn ?? read?.NameEn : product?.NameEn;
        var nameEnIsMachine = nameEn is not null && (nameEn == product?.NameEn ? product.NameEnIsMachine : nameEn == read?.NameEn);
        var model = new CaptureModel
        {
            CaptureId = item.Id,
            ClientCaptureId = item.ClientCaptureId,
            PhotoClientCaptureId = item.Extraction?.PhotoOf,
            PhotoBox = item.Extraction?.PhotoBox is { } box ? new TagPositionModel { X = box.X, Y = box.Y, Width = box.Width, Height = box.Height } : null,
            Status = item.Status,
            StoreId = item.StoreId,
            StoreName = item.Store.Name,
            ObservedAt = item.ObservedAt.ToLocalDateTime(),
            ScannedBarcode = item.ScannedBarcode,
            ProductBarcode = item.ProductBarcode,
            StoreCountryCode = item.Store.CountryCode,
            ProductGtin = item.ProductGtin,
            TagBarcodeIsProductCode = trust.IsTrusted(item.Store),
            TagBarcodeSource = BarcodeReading.Source(item.ScannedBarcode, item.DetectedBarcodes, read?.PrintedBarcodes),
            ProductBarcodeSource = BarcodeReading.Source(item.ProductBarcode, item.DetectedBarcodes, read?.PrintedBarcodes),
            BarcodesMatch = BarcodeReading.Match(item.ScannedBarcode, item.ProductBarcode),
            Price = recorded?.Price ?? item.Price ?? read?.Price,
            DepositAmount = recorded is null ? item.DepositAmount ?? read?.DepositAmount : recorded.DepositAmount,
            CurrencyCode = recorded?.CurrencyCode ?? item.CurrencyCode ?? read?.CurrencyCode ?? Currencies.ForCountry(item.Store.CountryCode),
            PriceType = recorded?.PriceType ?? item.PriceType ?? read?.PriceType,
            Name = item.NameRaw ?? product?.NameRaw ?? read?.NameRaw,
            NameEn = nameEn,
            NameEnIsMachine = nameEnIsMachine,
            NameLanguage = product?.NameLanguage ?? read?.NameLanguage,
            Brand = item.Brand ?? product?.Brand ?? read?.Brand,
            Quantity = recorded?.Quantity ?? item.Quantity ?? read?.Quantity ?? product?.Quantity,
            Unit = recorded?.Unit ?? item.Unit ?? read?.Unit ?? product?.Unit,
            UnitPriceLabel = recorded?.UnitPriceLabel ?? item.UnitPriceLabel ?? read?.UnitPriceLabel,
            ReviewReasons = [.. item.ReviewReasons],
            ProductId = recorded?.ProductId,
            VerifiedAutomatically = item.VerifiedAutomatically,
        };
        model.Tag = TagOf(read, item.ProductGtin);
        if (item.Status is CaptureStatusConstants.AwaitingVerification or CaptureStatusConstants.NeedsReview)
        {
            var shown = new DbEntity.CaptureExtraction
            {
                NameRaw = model.Name,
                NameEn = model.NameEn,
                Brand = model.Brand,
                Quantity = model.Quantity,
                Unit = model.Unit,
                Price = model.Price,
                CurrencyCode = model.CurrencyCode,
                DepositAmount = model.DepositAmount,
                UnitPriceLabel = model.UnitPriceLabel,
            };
            model.FieldChecks = Utilities.FieldChecks.From(read, shown, item.Price);
        }

        return model;
    }

    private static CaptureTagModel? TagOf(DbEntity.CaptureExtraction? read, string? verified)
    {
        if (read is null)
        {
            return null;
        }

        var tag = new CaptureTagModel
        {
            CandidateGtin = verified is null ? read.CandidateGtin : null,
            PriceBadge = read.PriceBadge,
            Savings = read.Savings,
            ValidFrom = read.ValidFrom,
            ValidUntil = read.ValidUntil,
            ValidUntilDate = read.ValidUntilDate,
            DealQuantity = read.DealQuantity,
            DealTotal = read.DealTotal,
            RegularPrice = read.RegularPrice,
            PriceDate = read.PriceDate,
            RawSize = read.RawSize,
            ShelfCodes = read.ShelfCodes ?? [],
        };
        return tag is { CandidateGtin: null, PriceBadge: null, Savings: null, ValidUntil: null, RegularPrice: null, PriceDate: null, DealQuantity: null, RawSize: null, ShelfCodes.Count: 0 } ? null : tag;
    }

    /// <summary>Replaces every entered field of <paramref name="item"/>. An empty string and an unknown enum value both mean "not entered".</summary>
    public static void SetEnteredFields(this DbEntity.Capture item, CaptureFieldsModel model)
    {
        item.ScannedBarcode = model.ScannedBarcode.EmptyIsNull();
        item.ProductBarcode = model.ProductBarcode.EmptyIsNull();
        item.Price = model.Price;
        item.DepositAmount = model.DepositAmount;
        item.CurrencyCode = model.CurrencyCode.EmptyIsNull()?.ToUpperInvariant();
        item.PriceType = model.PriceType == PriceTypeConstants.Unknown ? null : model.PriceType;
        item.NameRaw = model.Name.EmptyIsNull();
        item.NameEn = model.NameEn.EmptyIsNull();
        item.Brand = model.Brand.EmptyIsNull();
        item.Quantity = model.Quantity;
        item.Unit = model.Unit == UnitConstants.Unknown ? null : model.Unit;
        item.UnitPriceLabel = model.UnitPriceLabel;
    }
}
