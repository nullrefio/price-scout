namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class ProductStatsModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Total { get; internal set; }

    /// <summary>Products with no price data point.</summary>
    [Required]
    public int WithoutPrice { get; internal set; }

    [Required]
    public int WithoutBrand { get; internal set; }

    [Required]
    public int WithoutEnglishName { get; internal set; }

    [Required]
    public int WithGrade { get; internal set; }

    /// <summary>The English name was translated by the model, not read from the label.</summary>
    [Required]
    public int MachineTranslatedNames { get; internal set; }

    /// <summary>The original name's language, as the model reported it.</summary>
    public List<CountModel> ByNameLanguage { get; internal set; } = [];

    public List<CountModel> ByUnit { get; internal set; } = [];
}
