namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>
/// One call to a model about a photo, kept for cost analysis. The photo and the answer are not kept. The ids are not foreign keys: a row outlives its capture, and a call for a shelf has none.
/// </summary>
public class AiCall : AuditableEntityBase
{
    public static class MaxLengthValues
    {
        public const int Provider = 50;
        public const int Model = 200;
        public const int ResponseId = 200;
        public const int FinishReason = 50;
        public const int ErrorType = 200;
        public const int RawUsage = 4000;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    public DateTime StartedAt { get; set; }

    /// <summary>From sending the request to having the whole answer, any retries by the client library included.</summary>
    [Required]
    public int DurationMs { get; set; }

    [Required]
    public AiCallOperationConstants Operation { get; set; }

    [Required]
    public AiCallOutcomeConstants Outcome { get; set; }

    /// <summary>The settings section used: Anthropic, DeepSeek or OpenRouter.</summary>
    [Required]
    [MaxLength(MaxLengthValues.Provider)]
    public string Provider { get; set; } = string.Empty;

    /// <summary>The model that answered, or the one asked for when the answer names none.</summary>
    [Required]
    [MaxLength(MaxLengthValues.Model)]
    public string Model { get; set; } = string.Empty;

    /// <summary>For OpenRouter, the company that ran the model.</summary>
    [MaxLength(MaxLengthValues.Provider)]
    public string? UpstreamProvider { get; set; }

    [MaxLength(MaxLengthValues.ResponseId)]
    public string? ResponseId { get; set; }

    public int? HttpStatus { get; set; }

    [MaxLength(MaxLengthValues.FinishReason)]
    public string? FinishReason { get; set; }

    [MaxLength(MaxLengthValues.ErrorType)]
    public string? ErrorType { get; set; }

    /// <summary>As the provider counts them. Claude's leaves out cached tokens; the others include them.</summary>
    public int? InputTokens { get; set; }

    public int? OutputTokens { get; set; }

    public int? ReasoningTokens { get; set; }

    public int? CacheReadTokens { get; set; }

    public int? CacheWriteTokens { get; set; }

    /// <summary>US dollars, only as reported by the provider (OpenRouter).</summary>
    public decimal? CostUsd { get; set; }

    /// <summary>The provider's usage object, for counts that have no column.</summary>
    [MaxLength(MaxLengthValues.RawUsage)]
    public string? RawUsage { get; set; }

    [Required]
    public int MaxTokens { get; set; }

    /// <summary>The size of the image sent to the model.</summary>
    [Required]
    public int ImageBytes { get; set; }

    public int? ImageWidth { get; set; }

    public int? ImageHeight { get; set; }

    public Guid? ContributorId { get; set; }

    /// <summary>The capture being read in the background. Null for a shelf request.</summary>
    public Guid? CaptureId { get; set; }

    /// <summary>The id the phone gave the photo or the shelf request.</summary>
    public Guid? ClientRequestId { get; set; }
}
