using Microsoft.Extensions.Configuration;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>
/// Runs only when <c>Anthropic:ApiKey</c> is set in the API's settings files or the <c>Anthropic__ApiKey</c> environment variable. It calls the real API and costs money.
/// </summary>
public sealed class LiveFactAttribute : FactAttribute
{
    public LiveFactAttribute()
    {
        if (!LiveSettings().IsConfigured)
        {
            Skip = "Anthropic:ApiKey is not configured.";
        }
    }

    public static AnthropicSettings LiveSettings()
    {
        var apiFolder = Path.GetFullPath(Path.Combine(Samples.Folder, "..", "src", "Nullref.Inflation.RestApi"));
        var configuration = new ConfigurationBuilder().StandardConfig(apiFolder, []).Build();
        return configuration.GetSection("Anthropic").Get<AnthropicSettings>() ?? new AnthropicSettings();
    }
}

public class ClaudeLabelExtractorLiveTests
{
    [LiveFact]
    public async Task Extract_EverySamplePhoto_ReadsBarcodeAndPrice()
    {
        var sut = new ClaudeLabelExtractor(LiveFactAttribute.LiveSettings(), NullLogger<ClaudeLabelExtractor>.Instance);

        foreach (var (file, expected) in Samples.All())
        {
            var photo = await File.ReadAllBytesAsync(Path.Combine(Samples.Folder, file));
            Assert.True(JpegSanitizer.TryStripMetadata(photo, out var cleaned));

            var result = await sut.Extract(cleaned);

            Assert.Equal(LabelExtractionStatus.Succeeded, result.Status);
            Assert.Equal((expected.Gtin, expected.Price, expected.CurrencyCode), (result.Extraction!.Gtin, result.Extraction.Price, result.Extraction.CurrencyCode));
        }
    }
}
