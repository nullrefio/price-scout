namespace Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Models;

/// <summary>What a phone read on the shop's page for a code on a tag it photographed.</summary>
public class CodeBridgeReportModel : AbstractValidatableModel, IModel
{
    /// <summary>The capture whose tag shows the code.</summary>
    [Required]
    public Guid ClientCaptureId { get; set; }

    [Required]
    public Guid StoreId { get; set; }

    [Required, AutoTrim, MaxLength(DbEntity.CodeBridge.MaxLengthValues.Code)]
    public string Code { get; set; } = string.Empty;

    /// <summary>The UPC on the page. Left out when the page gave none.</summary>
    [AutoTrim, MaxLength(DbEntity.CodeBridge.MaxLengthValues.Gtin)]
    public string? Gtin { get; set; }

    /// <summary>The page's own address for the item.</summary>
    [Required, AutoTrim, MaxLength(DbEntity.CodeBridge.MaxLengthValues.Evidence)]
    public string Evidence { get; set; } = string.Empty;
}
