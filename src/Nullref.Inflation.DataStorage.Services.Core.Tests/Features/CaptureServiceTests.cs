using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class CaptureServiceTests : TestBase
{
    private readonly MemoryPhotoStorage _photos = new();

    private CaptureService Sut() => new(Configuration(), _photos);

    private static CaptureCreateModel Model(Guid storeId) => new()
    {
        ClientCaptureId = Guid.NewGuid(),
        StoreId = storeId,
        ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5),
        ScannedBarcode = "4740489001544",
    };

    private async Task<Guid> Arrange()
    {
        User.UserId = await AddContributor();
        return await AddStore();
    }

    [Fact]
    public async Task Create_SameClientCaptureIdTwice_ReturnsTheFirstAndSavesOnePhoto()
    {
        var model = Model(await Arrange());

        var first = await Sut().Create(model, TestPhoto.Jpeg());
        var second = await Sut().Create(model, TestPhoto.Jpeg());

        Assert.Equal(first.CaptureId, second.CaptureId);
        Assert.Single(_photos.Files);
        Assert.Equal(1, await NewContext().Capture.CountAsync());
    }

    [Fact]
    public async Task Create_NeitherPhotoNorBarcode_IsRefused()
    {
        var model = Model(await Arrange());
        model.ScannedBarcode = "  ";

        await Assert.ThrowsAsync<RequestValidationException>(() => Sut().Create(model, []));
    }

    [Fact]
    public async Task Create_UnknownStore_IsRefused()
    {
        await Arrange();

        await Assert.ThrowsAsync<RequestValidationException>(() => Sut().Create(Model(Guid.NewGuid()), []));
    }

    [Fact]
    public async Task Create_NotAJpeg_IsRefused()
    {
        var model = Model(await Arrange());

        await Assert.ThrowsAsync<RequestValidationException>(() => Sut().Create(model, [0x89, 0x50, 0x4E, 0x47]));
        Assert.Empty(_photos.Files);
    }

    [Fact]
    public async Task Create_BlockedContributor_IsForbidden()
    {
        var storeId = await AddStore();
        User.UserId = await AddContributor(blocked: true);

        await Assert.ThrowsAsync<ForbiddenException>(() => Sut().Create(Model(storeId), []));
    }

    [Fact]
    public async Task Get_AnotherContributorsCapture_IsNotFound()
    {
        var mine = await Sut().Create(Model(await Arrange()), []);
        User.UserId = await AddContributor();

        await Assert.ThrowsAsync<EntityNotFoundException>(() => Sut().Get(mine.CaptureId));
        await Assert.ThrowsAsync<EntityNotFoundException>(() => Sut().Update(mine.CaptureId, new CaptureUpdateModel()));
        Assert.Empty((await Sut().Get(new CaptureListQueryModel())).Items);
    }

    [Theory]
    [InlineData("5000112694760", "not a valid UPC or EAN barcode")]
    [InlineData("2000000000008", "own number, not a UPC")]
    public async Task Update_ProductBarcodeThatCannotBeOne_IsRefusedWithWhy(string code, string why)
    {
        var mine = await Sut().Create(Model(await Arrange()), []);

        var error = await Assert.ThrowsAsync<RequestValidationException>(() => Sut().Update(mine.CaptureId, new CaptureUpdateModel { ScannedBarcode = "4740489001544", ProductBarcode = code }));

        Assert.Contains(why, System.Text.Json.JsonSerializer.Serialize(error.Errors));
    }

    [Fact]
    public async Task Update_PendingCapture_IsAConflict()
    {
        var mine = await Sut().Create(Model(await Arrange()), []);

        await Assert.ThrowsAsync<EntityInUseException>(() => Sut().Update(mine.CaptureId, new CaptureUpdateModel { ScannedBarcode = "4740489001544" }));
    }

    [Fact]
    public async Task Get_FilteredByStatus_ReturnsNewestFirst()
    {
        var storeId = await Arrange();
        var older = Model(storeId);
        older.ObservedAt = new LocalDateTime(2026, 11, 1, 8, 0);
        await Sut().Create(older, []);
        await Sut().Create(Model(storeId), []);

        var page = await Sut().Get(new CaptureListQueryModel { Status = CaptureStatusConstants.Pending });
        var none = await Sut().Get(new CaptureListQueryModel { Status = CaptureStatusConstants.Accepted });

        Assert.Equal(2, page.Items.Count());
        Assert.Equal(new LocalDateTime(2026, 12, 14, 11, 5), page.Items.First().ObservedAt);
        Assert.Empty(none.Items);
    }

    [Fact]
    public async Task Get_PageSizeOverTheCap_IsRefused()
    {
        await Arrange();

        await Assert.ThrowsAsync<RequestValidationException>(() => Sut().Get(new CaptureListQueryModel { PageSize = 101 }));
    }
}
