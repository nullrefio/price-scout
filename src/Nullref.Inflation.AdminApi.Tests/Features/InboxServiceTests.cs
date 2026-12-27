using Nullref.Inflation.AdminServices.Features.Messages.Models;
using Nullref.Inflation.AdminServices.Features.Messages.Services;

namespace Nullref.Inflation.AdminApi.Tests.Features;

public class InboxServiceTests : TestBase
{
    private InboxService Sut() => new(Configuration());

    private async Task<Guid> Contributor()
    {
        var contributor = new DbEntity.Contributor(Guid.NewGuid()) { SecretHash = "hash" };
        var context = NewContext();
        context.Contributor.Add(contributor);
        await context.SaveChangesAsync();
        return contributor.Id;
    }

    private async Task Add(Guid contributorId, MessageDirectionConstants direction, string body)
    {
        var context = NewContext();
        context.SupportMessage.Add(new DbEntity.SupportMessage { ContributorId = contributorId, Direction = direction, Body = body });
        await context.SaveChangesAsync();
    }

    [Fact]
    public async Task GetConversations_ListsUnreadFirstWithTheNewestMessage()
    {
        var quiet = await Contributor();
        var waiting = await Contributor();
        await Add(quiet, MessageDirectionConstants.FromAdmin, "answered");
        await Add(waiting, MessageDirectionConstants.FromUser, "first");
        await Add(waiting, MessageDirectionConstants.FromUser, "second");

        var list = (await Sut().GetConversations()).Items;

        Assert.Equal(2, list.Count);
        Assert.Equal(waiting, list[0].ContributorId);
        Assert.Equal(2, list[0].UnreadCount);
        Assert.Equal(2, list[0].MessageCount);
        Assert.True(list[0].AwaitingReply);
        Assert.False(list[1].AwaitingReply);
    }

    [Fact]
    public async Task CreateReply_AddsAnAdminMessageTheAppCanSee()
    {
        var person = await Contributor();
        await Add(person, MessageDirectionConstants.FromUser, "help");

        var reply = await Sut().CreateReply(person, new ReplyModel { Body = " Try the torch button. " });

        Assert.True(reply.FromAdmin);
        Assert.Equal("Try the torch button.", reply.Body);
        Assert.Equal(2, (await Sut().GetConversation(person)).Items.Count);
    }

    [Fact]
    public async Task CreateReply_ForAnUnknownPerson_Throws()
    {
        await Assert.ThrowsAnyAsync<Exception>(() => Sut().CreateReply(Guid.NewGuid(), new ReplyModel { Body = "hello" }));
    }

    [Fact]
    public async Task UpdateRead_OpensThePersonsMessagesOnly()
    {
        var person = await Contributor();
        await Add(person, MessageDirectionConstants.FromUser, "help");
        await Add(person, MessageDirectionConstants.FromAdmin, "reply");

        await Sut().UpdateRead(person);

        var list = (await Sut().GetConversations()).Items;
        Assert.Equal(0, list[0].UnreadCount);
        Assert.Contains(NewContext().SupportMessage.Where(x => x.ContributorId == person), x => x.Direction == MessageDirectionConstants.FromAdmin && x.ReadAt == null);
    }
}
