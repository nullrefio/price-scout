namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>
/// Whether a reading with no reason for review is clear enough to record without asking. It asks what the app's "Accept all" asks of a waiting capture. A sale or new-price date on the tag, and a barcode that only the label reader saw (it still has to be a valid product code), are not doubts (maintainer, 2026-12-20: "if the data was read then use it and verify").
/// </summary>
public static class AutoVerification
{
    private static readonly string[] MajorFields = ["price", "currency", "deposit", "size", "unit", "name"];

    /// <returns>What is in doubt; empty when the price can be recorded as read.</returns>
    public static List<string> Doubts(DbEntity.Capture capture, DbEntity.CaptureExtraction? read, ProductIdentity identity, CaptureEvaluation evaluation)
    {
        var doubts = new List<string>();
        if (read is null)
        {
            // Nothing was read from a price tag.
            doubts.Add("reading");
            return doubts;
        }

        if (identity.VerifiedGtin is null)
        {
            doubts.Add("product barcode");
        }

        if (ProductIdentity.Disagree(capture.ScannedBarcode, capture.ProductBarcode))
        {
            doubts.Add("barcodes differ");
        }

        var shown = new DbEntity.CaptureExtraction
        {
            NameRaw = capture.NameRaw ?? identity.Product?.NameRaw ?? read.NameRaw,
            Quantity = evaluation.Quantity,
            Unit = evaluation.Unit,
            Price = evaluation.Price,
            CurrencyCode = evaluation.CurrencyCode,
            DepositAmount = capture.DepositAmount ?? read.DepositAmount,
            UnitPriceLabel = evaluation.UnitPriceLabel,
        };
        var checks = FieldChecks.From(read, shown, capture.Price);
        doubts.AddRange(MajorFields.Where(x => checks.GetValueOrDefault(x) == FieldChecks.Check));

        return doubts;
    }
}
