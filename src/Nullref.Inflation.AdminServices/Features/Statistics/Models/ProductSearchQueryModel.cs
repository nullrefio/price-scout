namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

public class ProductSearchQueryModel : AbstractValidatableModel, IModel
{
    [AutoTrim, MaxLength(DbEntity.Product.MaxLengthValues.NameRaw)]
    public string? Search { get; set; }
}
