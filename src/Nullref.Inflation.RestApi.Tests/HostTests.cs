using MediatR;
using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Queries;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Photo.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Services;
using Nullref.Inflation.RestApi.Controllers;

namespace Nullref.Inflation.RestApi.Tests;

public class ServiceInstallerTests : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Theory]
    [InlineData(typeof(IAuthService))]
    [InlineData(typeof(IStoreService))]
    [InlineData(typeof(ICaptureService))]
    [InlineData(typeof(ICaptureProcessorService))]
    [InlineData(typeof(IProductService))]
    [InlineData(typeof(IPhotoStorage))]
    [InlineData(typeof(IMediator))]
    [InlineData(typeof(IRequestHandler<FindCaptureQuery, DataStorage.Services.Core.Features.Capture.Models.CaptureModel>))]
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
