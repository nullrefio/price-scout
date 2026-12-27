using System.Net;
using System.Text;
using System.Text.Json;
using Microsoft.Extensions.DependencyInjection;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class AiCallLogTests : TestBase
{
    private const string Label = """{"nameRaw":"MUNAD","price":2.6,"currencyCode":"EUR"}""";

    private sealed class StubHandler(HttpStatusCode status, string body) : HttpMessageHandler
    {
        protected override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
            => Task.FromResult(new HttpResponseMessage(status) { Content = new StringContent(body, Encoding.UTF8, "application/json") });
    }

    private sealed class ListLog : IAiCallLog
    {
        public List<DbEntity.AiCall> Calls { get; } = [];

        public Task Record(DbEntity.AiCall call)
        {
            Calls.Add(call);
            return Task.CompletedTask;
        }
    }

    private static string Completion(string finish, string content) => JsonSerializer.Serialize(new
    {
        id = "gen-1",
        model = "qwen/answered",
        provider = "SomeHost",
        choices = new[] { new { finish_reason = finish, message = new { content } } },
        usage = new { prompt_tokens = 900, completion_tokens = 80, cost = 0.0000421m, prompt_tokens_details = new { cached_tokens = 100 }, completion_tokens_details = new { reasoning_tokens = 5 } },
    });

    private static ChatCompletionsLabelExtractor Chat(IAiCallLog log, HttpStatusCode status, string body)
        => new(new OpenRouterSettings { ApiKey = "test-key" }, NullLogger<ChatCompletionsLabelExtractor>.Instance, new HttpClient(new StubHandler(status, body)), log);

    [Fact]
    public async Task Extract_Answer_RecordsTheUsageAndWhoseItWas()
    {
        var log = new ListLog();
        var (contributor, capture, request) = (Guid.NewGuid(), Guid.NewGuid(), Guid.NewGuid());
        AiCallSubject.Set(contributor, capture, request);

        await Chat(log, HttpStatusCode.OK, Completion("stop", Label)).Extract(TestPhoto.Jpeg());

        var call = Assert.Single(log.Calls);
        Assert.Equal((AiCallOperationConstants.ReadLabel, AiCallOutcomeConstants.Succeeded, "OpenRouter", "qwen/answered", "SomeHost", "gen-1"), (call.Operation, call.Outcome, call.Provider, call.Model, call.UpstreamProvider, call.ResponseId));
        Assert.Equal((900, 80, 5, 100, 0.0000421m), (call.InputTokens!.Value, call.OutputTokens!.Value, call.ReasoningTokens!.Value, call.CacheReadTokens!.Value, call.CostUsd!.Value));
        Assert.Equal((contributor, capture, request), (call.ContributorId!.Value, call.CaptureId!.Value, call.ClientRequestId!.Value));
        Assert.Equal((200, "stop", TestPhoto.Jpeg().Length), (call.HttpStatus!.Value, call.FinishReason, call.ImageBytes));
        Assert.Contains("prompt_tokens", call.RawUsage);
    }

    [Fact]
    public async Task Extract_CutOff_IsRecordedWithItsTokens()
    {
        var log = new ListLog();

        await Chat(log, HttpStatusCode.OK, Completion("length", Label)).Extract(TestPhoto.Jpeg());

        var call = Assert.Single(log.Calls);
        Assert.Equal((AiCallOutcomeConstants.Unusable, "length", 80), (call.Outcome, call.FinishReason, call.OutputTokens!.Value));
    }

    [Fact]
    public async Task ExtractShelf_Refused_IsRecorded()
    {
        var log = new ListLog();

        await Chat(log, HttpStatusCode.TooManyRequests, "{}").ExtractShelf(TestPhoto.Jpeg(), 5);

        var call = Assert.Single(log.Calls);
        Assert.Equal((AiCallOperationConstants.ReadShelf, AiCallOutcomeConstants.Refused, 429), (call.Operation, call.Outcome, call.HttpStatus!.Value));
    }

    [Fact]
    public async Task ClaudeExtract_Answer_RecordsTheUsage()
    {
        var log = new ListLog();
        var body = JsonSerializer.Serialize(new
        {
            id = "msg_1",
            type = "message",
            role = "assistant",
            model = "claude-opus-5-5",
            content = new[] { new { type = "text", text = Label } },
            stop_reason = "end_turn",
            stop_sequence = (string?)null,
            usage = new { input_tokens = 1200, output_tokens = 60, cache_read_input_tokens = 7, cache_creation_input_tokens = 3 },
        });
        var sut = new ClaudeLabelExtractor(new AnthropicSettings { ApiKey = "test-key" }, NullLogger<ClaudeLabelExtractor>.Instance, new HttpClient(new StubHandler(HttpStatusCode.OK, body)), log);

        await sut.Extract(TestPhoto.Jpeg());

        var call = Assert.Single(log.Calls);
        Assert.Equal((AiCallOutcomeConstants.Succeeded, "Anthropic", "claude-opus-5-5", "msg_1", "end_turn"), (call.Outcome, call.Provider, call.Model, call.ResponseId, call.FinishReason));
        Assert.Equal((1200, 60, 7, 3), (call.InputTokens!.Value, call.OutputTokens!.Value, call.CacheReadTokens!.Value, call.CacheWriteTokens!.Value));
        Assert.Contains("input_tokens", call.RawUsage);
        Assert.Null(call.CostUsd);
    }

    [Fact]
    public async Task Record_SavesARow()
    {
        var services = new ServiceCollection();
        services.AddScoped(_ => NewContext());
        services.AddSingleton<IDateService>(Dates);
        await using var provider = services.BuildServiceProvider();
        var sut = new AiCallLog(provider.GetRequiredService<IServiceScopeFactory>(), NullLogger<AiCallLog>.Instance);

        await sut.Record(new DbEntity.AiCall { Provider = "OpenRouter", Model = "m", DurationMs = 1500, CostUsd = 0.0000421m });

        var saved = await NewContext().AiCall.SingleAsync();
        Assert.Equal((Dates.CurrentDate.AddMilliseconds(-1500), 0.0000421m), (saved.StartedAt, saved.CostUsd!.Value));
    }
}
