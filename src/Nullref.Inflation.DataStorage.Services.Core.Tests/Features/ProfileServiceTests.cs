using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class ProfileServiceTests : TestBase
{
    private async Task AddCapture(Guid contributorId, Guid storeId, CaptureStatusConstants status)
    {
        var context = NewContext();
        context.Capture.Add(new DbEntity.Capture { ContributorId = contributorId, ClientCaptureId = Guid.NewGuid(), StoreId = storeId, ObservedAt = Dates.CurrentDate, Status = status });
        await context.SaveChangesAsync();
    }

    [Fact]
    public async Task Get_CountsOnlyTheCallersCaptures()
    {
        // Arrange
        var caller = await AddContributor();
        var other = await AddContributor();
        var first = await AddStore();
        var second = await AddStore(name: "TEST second");
        await AddCapture(caller, first, CaptureStatusConstants.Accepted);
        await AddCapture(caller, first, CaptureStatusConstants.NeedsReview);
        await AddCapture(caller, second, CaptureStatusConstants.Pending);
        await AddCapture(other, second, CaptureStatusConstants.Accepted);
        User.UserId = caller;
        var _sut = new ProfileService(Configuration(), new MemoryPhotoStorage());

        // Act
        var profile = await _sut.Get();

        // Assert
        Assert.Equal(caller, profile.ContributorId);
        Assert.Equal(3, profile.CaptureCount);
        Assert.Equal(1, profile.AcceptedCount);
        Assert.Equal(1, profile.NeedsReviewCount);
        Assert.Equal(1, profile.PendingCount);
        Assert.Equal(2, profile.StoreCount);
        Assert.Equal(0, profile.ProductCount);
    }

    private async Task<Guid> AddProduct()
    {
        var context = NewContext();
        var product = new DbEntity.Product { Gtin = "04740489001544", NameRaw = "EGGS", Quantity = 6, Unit = UnitConstants.Piece };
        context.Product.Add(product);
        await context.SaveChangesAsync();
        return product.Id;
    }

    private async Task Observe(Guid contributorId, Guid productId, Guid storeId, decimal price, int month)
    {
        var context = NewContext();
        var capture = new DbEntity.Capture { ContributorId = contributorId, ClientCaptureId = Guid.NewGuid(), StoreId = storeId, ObservedAt = Dates.CurrentDate, Status = CaptureStatusConstants.Accepted };
        context.Capture.Add(capture);
        context.PriceObservation.Add(new DbEntity.PriceObservation
        {
            CaptureId = capture.Id,
            ProductId = productId,
            StoreId = storeId,
            ContributorId = contributorId,
            ObservedAt = new DateTime(2026, month, 10, 9, 0, 0, DateTimeKind.Utc),
            Price = price,
            CurrencyCode = "EUR",
            PriceType = PriceTypeConstants.Regular,
            Quantity = 6,
            Unit = UnitConstants.Piece,
        });
        await context.SaveChangesAsync();
    }

    [Fact]
    public async Task GetPriceChange_ComparesTheFirstMonthWithTheLatest()
    {
        var caller = await AddContributor();
        var other = await AddContributor();
        var store = await AddStore();
        var product = await AddProduct();
        await Observe(other, product, store, 2.00m, 10);
        await Observe(caller, product, store, 2.50m, 12);
        User.UserId = caller;

        var change = await new ProfileService(Configuration(), new MemoryPhotoStorage()).GetPriceChange();

        var item = Assert.Single(change.Items);
        Assert.Equal(("EGGS", 25.0m, 25.0m), (item.Name, item.ChangePercent, change.MedianChangePercent));
    }

    [Fact]
    public async Task Delete_RemovesTheCallersRecordsAndNobodyElses()
    {
        var caller = await AddContributor();
        var other = await AddContributor();
        var store = await AddStore();
        var product = await AddProduct();
        await Observe(caller, product, store, 2.50m, 12);
        await Observe(other, product, store, 2.00m, 12);
        User.UserId = caller;

        await new ProfileService(Configuration(), new MemoryPhotoStorage()).Delete();

        var context = NewContext();
        Assert.Equal(other, (await context.Contributor.SingleAsync()).Id);
        Assert.Equal(other, (await context.Capture.SingleAsync()).ContributorId);
        Assert.Equal(other, (await context.PriceObservation.SingleAsync()).ContributorId);
        Assert.Equal(1, await context.Product.CountAsync());
    }

    [Fact]
    public async Task CheckIdChange_RefusesAnAccountUnderADayOldAndAllowsOlderOnes()
    {
        var caller = await AddContributor();
        User.UserId = caller;
        var _sut = new ProfileService(Configuration(), new MemoryPhotoStorage());
        // The registration time comes from the real clock, so start the fake one there.
        var registered = (await NewContext().Contributor.SingleAsync(x => x.Id == caller)).CreatedTimestamp;

        Dates.CurrentDate = registered.AddHours(23);
        var refused = await Assert.ThrowsAsync<IdChangeLimitedException>(_sut.CheckIdChange);

        Dates.CurrentDate = registered.AddHours(25);
        await _sut.CheckIdChange();

        Assert.Equal((IdChangeLimitedException.LimitedCode, 429), (refused.Code, refused.Status));
    }
}
