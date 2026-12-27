namespace Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Models;

/// <summary>A shop code within a chain, and the UPC it stands for.</summary>
[ReadOnly(true)]
public class CodeBridgeModel : AbstractValidatableModel, IModel
{
    [Required, MaxLength(DbEntity.CodeBridge.MaxLengthValues.ScopeKey)]
    public string ScopeKey { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.CodeBridge.MaxLengthValues.Code)]
    public string Code { get; internal set; } = string.Empty;

    /// <summary>Null when the shop's page gave no UPC.</summary>
    [MaxLength(DbEntity.CodeBridge.MaxLengthValues.Gtin)]
    public string? Gtin { get; internal set; }

    [Required]
    public CodeBridgeSourceConstants Source { get; internal set; }

    [Required]
    public DateTime FetchedAt { get; internal set; }
}
