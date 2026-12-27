namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>One contributor's photo uploads in the range: the phone's network use.</summary>
[ReadOnly(true)]
public class UploadLeaderModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid ContributorId { get; internal set; }

    [Required]
    public bool IsBlocked { get; internal set; }

    /// <summary>Captures with a reported upload size.</summary>
    [Required]
    public int Images { get; internal set; }

    /// <summary>The bytes the phone sent, as it reported them.</summary>
    [Required]
    public long UploadedBytes { get; internal set; }

    /// <summary>The bytes kept on the server after any resizing.</summary>
    [Required]
    public long StoredBytes { get; internal set; }
}
