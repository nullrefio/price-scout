namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class ShelfCodeStatsModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Total { get; internal set; }

    [Required]
    public int ChainScoped { get; internal set; }

    [Required]
    public int StoreScoped { get; internal set; }

    [Required]
    public int Confirmations { get; internal set; }

    /// <summary>Links only one capture stands behind.</summary>
    [Required]
    public int ConfirmedOnce { get; internal set; }
}
