using Microsoft.Extensions.Logging.Abstractions;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class ConfiguredLabelExtractorNotConfiguredTests
{
    [Fact]
    public async Task Extract_ProviderWithoutKey_NamesTheSettingAndTheProviderThatHasOne()
    {
        var sut = new ConfiguredLabelExtractor(new AnthropicSettings(), NullLoggerFactory.Instance, openRouter: new OpenRouterSettings { ApiKey = "test-key" });

        var result = await sut.Extract(TestPhoto.Jpeg());

        Assert.Equal(LabelExtractionStatus.NotConfigured, result.Status);
        Assert.Equal("LabelReading:Provider is Anthropic and Anthropic:ApiKey is empty; OpenRouter:ApiKey is set, so set LabelReading:Provider to OpenRouter", result.Detail);
        Assert.DoesNotContain("test-key", result.Detail);
    }
}
