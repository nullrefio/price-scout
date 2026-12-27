namespace Nullref.Inflation.AdminServices.Features.Messages.Models;

public class ReplyModel : AbstractValidatableModel, IModel
{
    [Required, AutoTrim, MinLength(1), MaxLength(DbEntity.SupportMessage.MaxLengthValues.Body)]
    public string Body { get; set; } = string.Empty;
}
