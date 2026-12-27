namespace Nullref.Inflation.Domain.Types;

/// <summary>Where a capture sits in the processing pipeline. Stored as <c>int</c>: append, never renumber.</summary>
public enum CaptureStatusConstants
{
    [Display(Name = "Unknown")]
    [Description("The status is not known.")]
    Unknown = 0,

    [Display(Name = "Pending")]
    [Description("Waiting to be processed.")]
    Pending = 1,

    [Display(Name = "Accepted")]
    [Description("Validated and recorded as a price observation.")]
    Accepted = 2,

    [Display(Name = "Needs review")]
    [Description("Failed validation; the contributor can correct it.")]
    NeedsReview = 3,

    [Display(Name = "Rejected")]
    [Description("Will not be used.")]
    Rejected = 4,

    [Display(Name = "Awaiting verification")]
    [Description("Read and valid; recorded once the contributor verifies it.")]
    AwaitingVerification = 5,
}
