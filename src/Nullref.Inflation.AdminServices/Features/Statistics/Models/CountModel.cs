namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class CountModel : AbstractValidatableModel, IModel
{
    [Required, MaxLength(1000)]
    public string Label { get; internal set; } = string.Empty;

    [Required]
    public int Count { get; internal set; }
}
