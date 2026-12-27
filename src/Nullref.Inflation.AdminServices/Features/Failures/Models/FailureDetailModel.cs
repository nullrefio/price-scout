namespace Nullref.Inflation.AdminServices.Features.Failures.Models;

/// <summary>One failed capture in full: the list row, what the reader returned, the barcodes the phone saw and every model call made for it.</summary>
[ReadOnly(true)]
public class FailureDetailModel : AbstractValidatableModel, IModel
{
    [Required]
    public FailureModel Failure { get; internal set; } = new();

    /// <summary>What the reader returned for the photo, as JSON, or null when it returned nothing.</summary>
    public string? ExtractionJson { get; internal set; }

    /// <summary>The reasons now on the capture. They are empty once the person has corrected it, while <see cref="FailureModel.Reasons"/> still says what went wrong.</summary>
    [Required]
    public List<string> CurrentReasons { get; internal set; } = [];

    /// <summary>The barcodes the phone decoded in the photo, as the phone sent them.</summary>
    [Required]
    public List<string> DetectedBarcodes { get; internal set; } = [];

    [Required]
    public List<FailureCallModel> Calls { get; internal set; } = [];
}

/// <summary>One call to a model about the photo.</summary>
[ReadOnly(true)]
public class FailureCallModel : AbstractValidatableModel, IModel
{
    [Required, LocalDateTimeRange]
    public LocalDateTime StartedAt { get; internal set; }

    [Required]
    public string Model { get; internal set; } = string.Empty;

    [Required]
    public AiCallOutcomeConstants Outcome { get; internal set; }

    public string? ErrorType { get; internal set; }

    public int? HttpStatus { get; internal set; }

    public string? FinishReason { get; internal set; }

    [Required]
    public int DurationMs { get; internal set; }

    public int? InputTokens { get; internal set; }

    public int? OutputTokens { get; internal set; }

    public int? ImageWidth { get; internal set; }

    public int? ImageHeight { get; internal set; }
}
