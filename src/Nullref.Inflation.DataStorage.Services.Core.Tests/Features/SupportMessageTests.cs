using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class SupportMessageTests : TestBase
{
    private async Task Add(Guid contributorId, MessageDirectionConstants direction, string body, DateTime? readAt = null)
    {
        var context = NewContext();
        context.SupportMessage.Add(new DbEntity.SupportMessage { ContributorId = contributorId, Direction = direction, Body = body, ReadAt = readAt });
        await context.SaveChangesAsync();
    }

    [Fact]
    public async Task Create_StoresTheTrimmedMessage()
    {
        var caller = await AddContributor();
        User.UserId = caller;
        var _sut = new SupportMessageService(Configuration());

        var created = await _sut.Create(new SupportMessageCreateModel { Body = "  The scanner misses my barcode.  " });

        Assert.Equal("The scanner misses my barcode.", created.Body);
        Assert.False(created.FromAdmin);
        Assert.Single(NewContext().SupportMessage.Where(x => x.ContributorId == caller));
    }

    [Fact]
    public async Task Create_RefusesAnEmptyMessage()
    {
        var caller = await AddContributor();
        User.UserId = caller;
        var _sut = new SupportMessageService(Configuration());

        await Assert.ThrowsAnyAsync<Exception>(() => _sut.Create(new SupportMessageCreateModel { Body = "   " }));
    }

    [Fact]
    public async Task Create_RefusesTheMessageAfterTheDailyLimit()
    {
        var caller = await AddContributor();
        User.UserId = caller;
        var _sut = new SupportMessageService(Configuration());
        for (var i = 0; i < SupportMessageService.DailyLimit; i++)
        {
            await _sut.Create(new SupportMessageCreateModel { Body = $"message {i}" });
        }

        await Assert.ThrowsAsync<MessageLimitedException>(() => _sut.Create(new SupportMessageCreateModel { Body = "one more" }));
    }

    [Fact]
    public async Task Get_ReturnsOnlyTheCallersConversationAndCountsUnreadReplies()
    {
        var caller = await AddContributor();
        var other = await AddContributor();
        await Add(caller, MessageDirectionConstants.FromUser, "question");
        await Add(caller, MessageDirectionConstants.FromAdmin, "answer");
        await Add(caller, MessageDirectionConstants.FromAdmin, "read answer", readAt: Dates.CurrentDate);
        await Add(other, MessageDirectionConstants.FromAdmin, "someone else's reply");
        User.UserId = caller;
        var _sut = new SupportMessageService(Configuration());

        var list = await _sut.Get();

        Assert.Equal(3, list.Items.Count);
        Assert.Equal(1, list.UnreadCount);
    }

    [Fact]
    public async Task MarkRead_OpensTheCallersRepliesOnly()
    {
        var caller = await AddContributor();
        var other = await AddContributor();
        await Add(caller, MessageDirectionConstants.FromAdmin, "answer");
        await Add(other, MessageDirectionConstants.FromAdmin, "someone else's reply");
        User.UserId = caller;
        var _sut = new SupportMessageService(Configuration());

        await _sut.MarkRead();

        Assert.Equal(0, (await _sut.Get()).UnreadCount);
        Assert.Single(NewContext().SupportMessage.Where(x => x.ContributorId == other && x.ReadAt == null));
    }

    [Fact]
    public async Task Delete_RemovesTheCallersMessages()
    {
        var caller = await AddContributor();
        await Add(caller, MessageDirectionConstants.FromUser, "question");
        User.UserId = caller;

        await new ProfileService(Configuration(), new MemoryPhotoStorage()).Delete();

        Assert.Empty(NewContext().SupportMessage.Where(x => x.ContributorId == caller));
    }
}
