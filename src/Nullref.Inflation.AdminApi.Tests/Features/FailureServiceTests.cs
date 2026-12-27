using Nullref.Inflation.AdminServices.Features.Failures.Services;

namespace Nullref.Inflation.AdminApi.Tests.Features;

public class FailureServiceTests : TestBase
{
    private readonly MemoryPhotoStorage _photos = new();

    private FailureService Sut() => new(Configuration(), _photos);

    private async Task<Guid> Failed(CaptureStatusConstants status = CaptureStatusConstants.NeedsReview, bool withPhoto = true, string[]? errors = null, string[]? reviewing = null)
    {
        var contributor = await AddContributor();
        var store = await AddStore();
        var context = NewContext();
        var capture = new DbEntity.Capture
        {
            ContributorId = contributor,
            ClientCaptureId = Guid.NewGuid(),
            StoreId = store,
            Status = status,
            Attempts = 3,
            ProcessedAt = DateTime.UtcNow,
            ErrorReasons = [.. errors ?? ["The photo could not be read, so enter the details."]],
            ReviewReasons = [.. reviewing ?? ["The photo could not be read, so enter the details."]],
            ProductGtin = "00000000000000",
            VerifiedAutomatically = true,
            Extraction = new DbEntity.CaptureExtraction { NameRaw = "MILK" },
        };
        context.Capture.Add(capture);
        await context.SaveChangesAsync();
        if (withPhoto)
        {
            capture.PhotoPath = await _photos.Save(capture.Id, DateTime.UtcNow, TestPhoto.Jpeg());
            await context.SaveChangesAsync();
        }

        return capture.Id;
    }

    [Fact]
    public async Task GetFailures_ListsReviewCapturesWithTheirReasonsAndWhetherThePhotoIsThere()
    {
        var kept = await Failed();
        var gone = await Failed(withPhoto: false);
        await Failed(CaptureStatusConstants.Accepted, errors: [], reviewing: []);

        var list = (await Sut().GetFailures()).Items;

        Assert.Equal(2, list.Count);
        var row = list.Single(x => x.CaptureId == kept);
        Assert.True(row.HasPhoto);
        Assert.Equal(["The photo could not be read, so enter the details."], row.Reasons);
        Assert.False(list.Single(x => x.CaptureId == gone).HasPhoto);
    }

    [Fact]
    public async Task GetFailures_AFailureThePersonCorrected_StillSaysWhatWentWrong()
    {
        var id = await Failed(CaptureStatusConstants.Accepted, errors: ["Price is missing."], reviewing: []);

        var row = (await Sut().GetFailures()).Items.Single();

        Assert.Equal(id, row.CaptureId);
        Assert.Equal(CaptureStatusConstants.Accepted, row.Status);
        Assert.Equal(["Price is missing."], row.Reasons);
    }

    [Fact]
    public async Task GetFailures_ACaptureInReviewFromBeforeReasonsWereKept_ShowsItsReviewReasons()
    {
        await Failed(errors: [], reviewing: ["Old reason."]);

        Assert.Equal(["Old reason."], (await Sut().GetFailures()).Items.Single().Reasons);
    }

    [Fact]
    public async Task GetFailure_GivesTheReadingAndTheModelCalls()
    {
        var id = await Failed();
        var context = NewContext();
        context.AiCall.Add(new DbEntity.AiCall { StartedAt = DateTime.UtcNow, DurationMs = 900, Outcome = AiCallOutcomeConstants.Succeeded, Provider = "OpenRouter", Model = "m", CaptureId = id });
        await context.SaveChangesAsync();

        var detail = await Sut().GetFailure(id);

        Assert.Contains("MILK", detail.ExtractionJson);
        Assert.Single(detail.Calls);
        Assert.Equal("m", detail.Calls[0].Model);
        await Assert.ThrowsAsync<EntityNotFoundException>(() => Sut().GetFailure(Guid.NewGuid()));
    }

    [Fact]
    public async Task GetPhoto_GivesTheBytes_AndIsNotFoundWhenThePhotoIsGone()
    {
        var id = await Failed();
        var gone = await Failed(withPhoto: false);

        Assert.Equal(TestPhoto.Jpeg(), (await Sut().GetPhoto(id)).Content);
        await Assert.ThrowsAsync<EntityNotFoundException>(() => Sut().GetPhoto(gone));
    }

    [Fact]
    public async Task UpdateRetry_PutsTheCaptureBackInTheQueueAsAFreshUpload()
    {
        var id = await Failed();

        await Sut().UpdateRetry(id);

        var capture = await NewContext().Capture.AsNoTracking().SingleAsync(x => x.Id == id);
        Assert.Equal(CaptureStatusConstants.Pending, capture.Status);
        Assert.Equal(0, capture.Attempts);
        Assert.Null(capture.ProcessedAt);
        Assert.Null(capture.Extraction);
        Assert.Empty(capture.ReviewReasons);
        Assert.Null(capture.ProductGtin);
        Assert.False(capture.VerifiedAutomatically);
        Assert.NotEmpty(capture.ErrorReasons);
        Assert.NotNull(capture.PhotoPath);
    }

    [Fact]
    public async Task UpdateRetry_WithoutAPhoto_OrOutsideReview_Refuses()
    {
        var gone = await Failed(withPhoto: false);
        var accepted = await Failed(CaptureStatusConstants.Accepted);

        await Assert.ThrowsAsync<EntityInUseException>(() => Sut().UpdateRetry(gone));
        await Assert.ThrowsAsync<EntityInUseException>(() => Sut().UpdateRetry(accepted));
        await Assert.ThrowsAsync<EntityNotFoundException>(() => Sut().UpdateRetry(Guid.NewGuid()));
        Assert.Equal(CaptureStatusConstants.NeedsReview, (await NewContext().Capture.AsNoTracking().SingleAsync(x => x.Id == gone)).Status);
    }
}
