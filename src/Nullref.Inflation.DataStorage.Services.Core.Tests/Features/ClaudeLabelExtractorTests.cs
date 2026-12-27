using System.Net;
using System.Text;
using System.Text.Json;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class ClaudeLabelExtractorTests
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

    private static string Message(string stopReason, string text) => JsonSerializer.Serialize(new
    {
        id = "msg_test",
        type = "message",
        role = "assistant",
        model = "claude-opus-5-5",
        content = new[] { new { type = "text", text } },
        stop_reason = stopReason,
        stop_sequence = (string?)null,
        usage = new { input_tokens = 1, output_tokens = 1 },
    });

    private static async Task<(LabelExtractionResult Result, StubHandler Handler)> Extract(HttpStatusCode status, string body)
    {
        var handler = new StubHandler(status, body);
        var sut = new ClaudeLabelExtractor(new AnthropicSettings { ApiKey = "test-key" }, NullLogger<ClaudeLabelExtractor>.Instance, new HttpClient(handler));
        return (await sut.Extract(TestPhoto.Jpeg()), handler);
    }

    [Fact]
    public async Task Extract_NoKey_ReportsNotConfigured()
    {
        var sut = new ClaudeLabelExtractor(new AnthropicSettings(), NullLogger<ClaudeLabelExtractor>.Instance);

        Assert.Equal(LabelExtractionStatus.NotConfigured, (await sut.Extract(TestPhoto.Jpeg())).Status);
    }

    [Fact]
    public async Task Extract_Answer_IsParsedAndTheRequestIsAsDesigned()
    {
        var (result, handler) = await Extract(HttpStatusCode.OK, Message("end_turn", Answer));

        Assert.Equal(LabelExtractionStatus.Succeeded, result.Status);
        Assert.Equal((2.6m, UnitConstants.Piece), (result.Extraction!.Price!.Value, result.Extraction.Unit!.Value));
        // A barcode the model volunteers is dropped: a barcode reader reads those.
        Assert.Null(result.Extraction.Gtin);
        // The key from settings must be the only credential sent, whatever the environment holds. Asserted as a boolean so that a failure never prints the value.
        Assert.True(handler.Request!.Headers.Authorization is { Scheme: "Bearer", Parameter: "test-key" }, "The request does not carry the configured key.");
        Assert.False(handler.Request.Headers.Contains("x-api-key"));
        Assert.Equal("api.anthropic.com", handler.Request.RequestUri!.Host);
        Assert.Contains("server-side-fallback-2026-07-01", string.Join(",", handler.Request.Headers.GetValues("anthropic-beta")));

        using var request = JsonDocument.Parse(handler.RequestBody!);
        var root = request.RootElement;
        Assert.Equal("claude-opus-5-5", root.GetProperty("model").GetString());
        Assert.Equal("default", root.GetProperty("fallbacks").GetString());
        Assert.False(root.TryGetProperty("thinking", out _));
        Assert.Equal("low", root.GetProperty("output_config").GetProperty("effort").GetString());
        Assert.Equal("json_schema", root.GetProperty("output_config").GetProperty("format").GetProperty("type").GetString());
        var image = root.GetProperty("messages")[0].GetProperty("content")[0].GetProperty("source");
        Assert.Equal("image/jpeg", image.GetProperty("media_type").GetString());
    }

    [Theory]
    [InlineData("refusal")]
    [InlineData("max_tokens")]
    public async Task Extract_RefusedOrCutOff_IsNotParsed(string stopReason)
    {
        var (result, _) = await Extract(HttpStatusCode.OK, Message(stopReason, Answer));

        Assert.Equal(LabelExtractionStatus.Failed, result.Status);
        Assert.False(result.IsTransient);
    }

    [Theory]
    [InlineData(HttpStatusCode.TooManyRequests, true)]
    [InlineData(HttpStatusCode.InternalServerError, true)]
    [InlineData(HttpStatusCode.BadRequest, false)]
    [InlineData(HttpStatusCode.Unauthorized, false)]
    public async Task Extract_ErrorStatus_NeverThrows(HttpStatusCode status, bool isTransient)
    {
        var (result, _) = await Extract(status, """{"type":"error","error":{"type":"x","message":"x"}}""");

        Assert.Equal(LabelExtractionStatus.Failed, result.Status);
        Assert.Equal(isTransient, result.IsTransient);
    }

    [Fact]
    public async Task Extract_UnparseableAnswer_Fails()
    {
        var (result, _) = await Extract(HttpStatusCode.OK, Message("end_turn", "not json"));

        Assert.Equal(LabelExtractionStatus.Failed, result.Status);
    }
}
