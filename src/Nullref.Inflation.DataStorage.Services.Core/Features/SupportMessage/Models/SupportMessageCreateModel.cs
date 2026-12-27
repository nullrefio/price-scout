namespace Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Models;

public class SupportMessageCreateModel : AbstractValidatableModel, IModel
{
    [Required, AutoTrim, MinLength(1), MaxLength(DbEntity.SupportMessage.MaxLengthValues.Body)]
    public string Body { get; set; } = string.Empty;
}
