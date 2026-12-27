namespace Nullref.Inflation.AdminServices.Features.Failures.Models;

/// <summary>A capture that went to review, with the reasons the phone showed for it, as a row of the failures list.</summary>
[ReadOnly(true)]
public class FailureModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid CaptureId { get; internal set; }

    /// <summary>The device, which is a pseudonymous contributor: no name or email.</summary>
    [Required]
    public Guid ContributorId { get; internal set; }

    /// <summary>When the server received the photo. UTC.</summary>
    [Required, LocalDateTimeRange]
    public LocalDateTime ReceivedAt { get; internal set; }

    /// <summary>When processing last ended. UTC. Null while it has not.</summary>
    [LocalDateTimeRange]
    public LocalDateTime? ProcessedAt { get; internal set; }

    /// <summary>Where it stands now: a failure the person has corrected shows Accepted, one read again shows what that gave.</summary>
    [Required]
    public CaptureStatusConstants Status { get; internal set; }

    /// <summary>Word for word what the phone showed (in English; the phone translates by pattern). Falls back to the current review reasons for a capture from before they were kept.</summary>
    [Required]
    public List<string> Reasons { get; internal set; } = [];

    [Required]
    public string StoreName { get; internal set; } = string.Empty;

    [Required]
    public string City { get; internal set; } = string.Empty;

    [Required]
    public string CountryCode { get; internal set; } = string.Empty;

    public string? UploadMode { get; internal set; }

    [Required]
    public int Attempts { get; internal set; }

    /// <summary>True when the photo is still on the server, so it can be shown, downloaded and read again.</summary>
    [Required]
    public bool HasPhoto { get; internal set; }

    /// <summary>The size of the photo as the server stored it.</summary>
    public int? PhotoBytes { get; internal set; }

    /// <summary>What the label reader found, if it found anything.</summary>
    public string? ProductName { get; internal set; }

    public decimal? Price { get; internal set; }

    public string? CurrencyCode { get; internal set; }

    /// <summary>The first barcode on the capture: the product code if there is one, then the shelf code.</summary>
    public string? Barcode { get; internal set; }
}
