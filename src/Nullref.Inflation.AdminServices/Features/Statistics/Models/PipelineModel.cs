namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class PipelineModel : AbstractValidatableModel, IModel
{
    [Required]
    public StatusCountsModel InRange { get; internal set; } = new();

    [Required]
    public StatusCountsModel AllTime { get; internal set; } = new();

    [Required]
    public ReviewAgeModel ReviewAge { get; internal set; } = new();

    /// <summary>Why captures are waiting for review now, numbers replaced by an ellipsis so like reasons count together.</summary>
    public List<CountModel> ReviewReasons { get; internal set; } = [];

    [Required]
    public ReadingStatsModel Reading { get; internal set; } = new();

    [Required]
    public CaptureMetadataModel Metadata { get; internal set; } = new();
}
