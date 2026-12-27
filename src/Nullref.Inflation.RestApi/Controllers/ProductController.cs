using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Queries;
using Nullref.Inflation.DataStorage.Services.Core.Models;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class ProductController : AppControllerBase
{
    internal const string ControllerMainPath = "product";
    internal const string LookupPath = "lookup/{code}";
    internal const string PriceTrendPath = "{productId:guid}/price-trend";
    internal const string PriceSummaryPath = "{productId:guid}/price-summary";

    public ProductController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Searches products by name, brand or barcode")]
    [HttpGet]
    public async Task<ActionResult<PaginatedResponseModel<ProductModel>>> Get([Required, FromQuery] ProductListQueryModel query)
        => Ok(await _mediator.Send(new GetProductQuery(query)));

    [SwaggerOperation(Summary = "Looks up a product by its barcode, or with a storeId also by a shelf code in that store's scope. Finding nothing is inError with no item, not a 404")]
    [HttpGet(LookupPath)]
    public async Task<ActionResult<ResultModel<ProductModel>>> GetByCode([Required, FromRoute] string code, [FromQuery] Guid? storeId)
        => Ok(await _mediator.Send(new FindProductQuery(code, storeId)));

    [SwaggerOperation(Summary = "Monthly median regular unit prices of a product, per country and currency")]
    [HttpGet(PriceTrendPath)]
    public async Task<ActionResult<ListItemsModel<PriceTrendModel>>> GetPriceTrend([Required, FromRoute] Guid productId, [FromQuery] PriceTrendQueryModel query)
        => Ok(await _mediator.Send(new GetPriceTrendProductQuery(productId, query)));

    [SwaggerOperation(Summary = "What a product costs now per country and currency, with its range and the median in each state or region")]
    [HttpGet(PriceSummaryPath)]
    public async Task<ActionResult<ListItemsModel<PriceSummaryCountryModel>>> GetPriceSummary([Required, FromRoute] Guid productId)
        => Ok(await _mediator.Send(new GetPriceSummaryProductQuery(productId)));
}
