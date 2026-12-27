namespace Nullref.Inflation.AdminServices.Features.Failures.Models;

/// <summary>The kept photo of a failed capture. Only the host's photo route sends it; it is not part of the JSON contract.</summary>
[ReadOnly(true)]
public class FailurePhotoModel : AbstractValidatableModel, IModel
{
    [Required]
    public byte[] Content { get; internal set; } = [];
}
