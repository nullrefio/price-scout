using MediatR;
using Nullref.Inflation.AdminApi.Controllers;
using Nullref.Inflation.AdminServices.Features.AdminAuth.Services;
using Nullref.Inflation.AdminServices.Features.Statistics.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Services;

namespace Nullref.Inflation.AdminApi.Tests;

public class ServiceInstallerTests : IDisposable
{
    private readonly AdminApiFactory _factory = new();

    [Theory]
    [InlineData(typeof(IAdminAuthService))]
    [InlineData(typeof(IStatisticsService))]
    [InlineData(typeof(IProductService))]
    [InlineData(typeof(IMediator))]
    public void Services_AreRegistered(Type type)
    {
        using var scope = _factory.Services.CreateScope();

        Assert.NotNull(scope.ServiceProvider.GetService(type));
    }

    [Fact]
    public void Controllers_UseActionNamesTheResponseConventionsCover()
        => DefaultApiResponses.CheckControllerActions(typeof(Startup).Assembly);

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
