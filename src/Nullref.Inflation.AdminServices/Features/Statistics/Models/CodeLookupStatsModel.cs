namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>The code bridge (shelf code to product barcode) and the tag-barcode evidence, over everything.</summary>
[ReadOnly(true)]
public class CodeLookupStatsModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Bridges { get; internal set; }

    /// <summary>Bridges that resolved to a product barcode.</summary>
    [Required]
    public int BridgesWithGtin { get; internal set; }

    public List<CountModel> BridgesBySource { get; internal set; } = [];

    /// <summary>Chain and country scopes the server has evidence for.</summary>
    [Required]
    public int EvidenceScopes { get; internal set; }

    /// <summary>Scopes trusted to carry the product barcode on the tag.</summary>
    [Required]
    public int TrustedScopes { get; internal set; }

    [Required]
    public int EvidenceMatches { get; internal set; }

    [Required]
    public int EvidenceMismatches { get; internal set; }
}
