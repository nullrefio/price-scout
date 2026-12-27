namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>How a photo came to be sent, for counting bandwidth.</summary>
public static class UploadModes
{
    public const string Single = "single";
    public const string Batch = "batch";
    public const string Upload = "upload";
    public const string Shelf = "shelf";

    /// <summary>The mode as the phone named it, or null for one that is not known: a count is no reason to refuse a capture.</summary>
    public static string? Known(string? mode) => mode is Single or Batch or Upload or Shelf ? mode : null;
}
