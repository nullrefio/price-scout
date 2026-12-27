using System.Net;
using System.Text;
using System.Text.Json;
using Microsoft.Extensions.Configuration;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class ChatCompletionsLabelExtractorTests
{
    private const string Answer = """{"gtin":"4740489001544","nameRaw":"MUNAD","nameEn":"Eggs","nameLanguage":"et","brand":null,"grade":"M","quantity":6,"unit":"Piece","price":2.6,"currencyCode":"EUR","priceType":"Regular","unitPriceLabel":0.43,"unitPriceBasis":"Piece"}""";

    private sealed class StubHandler(HttpStatusCode status, string body) : HttpMessageHandler
    {
        public string? RequestBody { get; private set; }
        public HttpRequestMessage? Request { get; private set; }

        protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
        {
            Request = request;
            RequestBody = await request.Content!.ReadAsStringAsync(cancellationToken);
            return new HttpResponseMessage(status) { Content = new StringContent(body, Encoding.UTF8, "application/json") };
        }
    }

    private static string Completion(string finish, string? content) => JsonSerializer.Serialize(new
    {
        choices = new[] { new { finish_reason = finish, message = new { role = "assistant", content } } },
    });

    private static async Task<(LabelExtractionResult Result, StubHandler Handler)> Extract(HttpStatusCode status, string body, ChatCompletionsSettings? settings = null)
    {
        var handler = new StubHandler(status, body);
        var sut = new ChatCompletionsLabelExtractor(settings ?? new DeepSeekSettings { ApiKey = "test-key" }, NullLogger<ChatCompletionsLabelExtractor>.Instance, new HttpClient(handler));
        return (await sut.Extract(TestPhoto.Jpeg()), handler);
    }

    [Fact]
    public async Task Extract_NoKey_ReportsNotConfigured()
    {
        var sut = new ChatCompletionsLabelExtractor(new DeepSeekSettings(), NullLogger<ChatCompletionsLabelExtractor>.Instance);

        Assert.Equal(LabelExtractionStatus.NotConfigured, (await sut.Extract(TestPhoto.Jpeg())).Status);
    }

    [Fact]
    public async Task Extract_Answer_IsParsedAndTheRequestIsAsDesigned()
    {
        var (result, handler) = await Extract(HttpStatusCode.OK, Completion("stop", Answer));

        Assert.Equal(LabelExtractionStatus.Succeeded, result.Status);
        Assert.Equal((2.6m, UnitConstants.Piece), (result.Extraction!.Price!.Value, result.Extraction.Unit!.Value));
        // A barcode the model volunteers is dropped: a barcode reader reads those.
        Assert.Null(result.Extraction.Gtin);
        Assert.True(handler.Request!.Headers.Authorization is { Scheme: "Bearer", Parameter: "test-key" }, "The request does not carry the configured key.");
        Assert.Equal("https://api.deepseek.com/chat/completions", handler.Request.RequestUri!.ToString());
        using var body = JsonDocument.Parse(handler.RequestBody!);
        Assert.Equal(DeepSeekSettings.DefaultModel, body.RootElement.GetProperty("model").GetString());
        Assert.Equal("json_object", body.RootElement.GetProperty("response_format").GetProperty("type").GetString());
        var user = body.RootElement.GetProperty("messages")[1].GetProperty("content");
        Assert.StartsWith("data:image/jpeg;base64,", user[0].GetProperty("image_url").GetProperty("url").GetString());
        Assert.Contains("json", body.RootElement.GetProperty("messages")[0].GetProperty("content").GetString());
        Assert.False(body.RootElement.TryGetProperty("reasoning", out _), "DeepSeek was sent OpenRouter's reasoning setting.");
    }

    [Fact]
    public async Task Extract_OpenRouter_UsesItsEndpointModelAndReasoningSetting()
    {
        var (result, handler) = await Extract(HttpStatusCode.OK, Completion("stop", Answer), new OpenRouterSettings { ApiKey = "router-key" });

        Assert.Equal(LabelExtractionStatus.Succeeded, result.Status);
        Assert.True(handler.Request!.Headers.Authorization is { Scheme: "Bearer", Parameter: "router-key" }, "The request does not carry the configured key.");
        Assert.Equal("https://openrouter.ai/api/v1/chat/completions", handler.Request.RequestUri!.ToString());
        using var body = JsonDocument.Parse(handler.RequestBody!);
        Assert.Equal("qwen/qwen4-35b-a3b", body.RootElement.GetProperty("model").GetString());
        var reasoning = body.RootElement.GetProperty("reasoning");
        Assert.Equal(("none", true), (reasoning.GetProperty("effort").GetString(), reasoning.GetProperty("exclude").GetBoolean()));
    }

    [Fact]
    public async Task Extract_OpenRouterWithOtherModelAndNoEffort_SendsThatModelAndNoReasoning()
    {
        var (_, handler) = await Extract(HttpStatusCode.OK, Completion("stop", Answer), new OpenRouterSettings { ApiKey = "k", Model = " qwen/qwen4-max ", ReasoningEffort = "" });

        using var body = JsonDocument.Parse(handler.RequestBody!);
        Assert.Equal("qwen/qwen4-max", body.RootElement.GetProperty("model").GetString());
        Assert.False(body.RootElement.TryGetProperty("reasoning", out _), "An empty effort still sent a reasoning setting.");
    }

    [Fact]
    public async Task Extract_AnswerInAMarkdownFence_IsParsed()
    {
        var (result, _) = await Extract(HttpStatusCode.OK, Completion("stop", "```json\n" + Answer + "\n```"));

        Assert.Equal(LabelExtractionStatus.Succeeded, result.Status);
    }

    [Theory]
    [InlineData("length", Answer)]
    [InlineData("stop", "   ")]
    [InlineData("stop", "not json")]
    public async Task Extract_CutOffEmptyOrBrokenAnswer_Fails(string finish, string content)
    {
        var (result, _) = await Extract(HttpStatusCode.OK, Completion(finish, content));

        Assert.Equal((LabelExtractionStatus.Failed, false), (result.Status, result.IsTransient));
    }

    [Theory]
    [InlineData(HttpStatusCode.TooManyRequests, true)]
    [InlineData(HttpStatusCode.BadGateway, true)]
    [InlineData(HttpStatusCode.Unauthorized, false)]
    [InlineData(HttpStatusCode.BadRequest, false)]
    public async Task Extract_RefusedRequest_IsTransientOnlyWhenItMayPass(HttpStatusCode status, bool transient)
    {
        var (result, _) = await Extract(status, "{}");

        Assert.Equal((LabelExtractionStatus.Failed, transient), (result.Status, result.IsTransient));
    }

    [Fact]
    public void Constructor_BaseUrlThatIsNotHttps_IsRefusedNamingTheSection()
    {
        var error = Assert.Throws<InvalidOperationException>(() => new ChatCompletionsLabelExtractor(new OpenRouterSettings { ApiKey = "k", BaseUrl = "http://example.test" }, NullLogger<ChatCompletionsLabelExtractor>.Instance));

        Assert.StartsWith("OpenRouter:BaseUrl", error.Message);
    }

    [Theory]
    [InlineData("anthropic", typeof(ClaudeLabelExtractor))]
    [InlineData("DeepSeek", typeof(ChatCompletionsLabelExtractor))]
    [InlineData("openrouter", typeof(ChatCompletionsLabelExtractor))]
    public void Create_ChoosesTheNamedProvider(string provider, Type expected)
        => Assert.IsType(expected, ConfiguredLabelExtractor.Create(new LabelReadingSettings { Provider = provider }, new AnthropicSettings(), new DeepSeekSettings(), new OpenRouterSettings(), NullLoggerFactory.Instance));

    [Fact]
    public void Create_UnknownProvider_IsRefused()
        => Assert.Throws<InvalidOperationException>(() => ConfiguredLabelExtractor.Create(new LabelReadingSettings { Provider = "Other" }, new AnthropicSettings(), new DeepSeekSettings(), new OpenRouterSettings(), NullLoggerFactory.Instance));

    [Fact]
    public void OpenRouterSettings_AreBoundFromTheirSection()
    {
        var configuration = new ConfigurationBuilder().AddInMemoryCollection(new Dictionary<string, string?>
        {
            ["OpenRouter:ApiKey"] = "k",
            ["OpenRouter:Model"] = "qwen/qwen4-max",
            ["OpenRouter:ReasoningEffort"] = "low",
        }).Build();

        var settings = configuration.GetSection(OpenRouterSettings.SectionKey).Get<OpenRouterSettings>()!;

        Assert.Equal((true, "qwen/qwen4-max", "low", OpenRouterSettings.DefaultBaseUrl), (settings.IsConfigured, settings.ModelOrDefault, settings.ReasoningEffort, settings.BaseUrlOrDefault));
    }
}
