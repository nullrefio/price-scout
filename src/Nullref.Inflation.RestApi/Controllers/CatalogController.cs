using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Queries;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Models;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class CatalogController : AppControllerBase
{
    internal const string ControllerMainPath = "catalog";
    internal const string ProductPath = "product";
    internal const string ShelfCodePath = "shelf-code";
    internal const string CodeBridgePath = "code-bridge";

    public CatalogController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Pages through the products for the phone's catalog, oldest change first")]
    [HttpGet(ProductPath)]
    public async Task<ActionResult<CatalogPageModel<CatalogProductModel>>> GetProducts([FromQuery] CatalogQueryModel query)
        => Ok(await _mediator.Send(new GetProductsCatalogQuery(query)));

    [SwaggerOperation(Summary = "Pages through the shelf codes for the phone's catalog, oldest change first")]
    [HttpGet(ShelfCodePath)]
    public async Task<ActionResult<CatalogPageModel<CatalogShelfCodeModel>>> GetShelfCodes([FromQuery] CatalogQueryModel query)
        => Ok(await _mediator.Send(new GetShelfCodesCatalogQuery(query)));

    [SwaggerOperation(Summary = "Pages through the shop codes tied to UPCs, oldest change first")]
    [HttpGet(CodeBridgePath)]
    public async Task<ActionResult<CatalogPageModel<CodeBridgeModel>>> GetCodeBridges([FromQuery] CatalogQueryModel query)
        => Ok(await _mediator.Send(new GetCodeBridgesCatalogQuery(query)));
}
