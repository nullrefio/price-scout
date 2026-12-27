using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging.Abstractions;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>
/// Sends real tag photos to the configured model and prints what came back. It costs money, so it is skipped: remove <c>Skip</c> to run it, then put it back.
/// Put the photos in <c>design/tags/</c> (JPEG or PNG converted to JPEG) and have a provider with a key in the RestApi's development settings. Only the answers are printed, never a setting.
/// </summary>
public class LiveTagTests(Xunit.Abstractions.ITestOutputHelper output)
{
    private const string SkipReason = "Live: calls the configured model. Run by hand.";

    private static readonly string s_root = Root();

    private static string Root()
    {
        var folder = new DirectoryInfo(AppContext.BaseDirectory);
        while (folder is not null && !Directory.Exists(Path.Combine(folder.FullName, "samples")))
        {
            folder = folder.Parent;
        }

        return folder?.FullName ?? AppContext.BaseDirectory;
    }

    private static ConfiguredLabelExtractor Extractor()
    {
        var configuration = new ConfigurationBuilder()
            .AddJsonFile(Path.Combine(s_root, "src", "Nullref.Inflation.RestApi", "appsettings.json"))
            .AddJsonFile(Path.Combine(s_root, "src", "Nullref.Inflation.RestApi", "appsettings.development.json"), optional: true)
            .AddEnvironmentVariables()
            .Build();
        T Section<T>(string name) where T : new() => configuration.GetSection(name).Get<T>() ?? new T();
        return new ConfiguredLabelExtractor(Section<AnthropicSettings>("Anthropic"), NullLoggerFactory.Instance, Section<LabelReadingSettings>("LabelReading"), Section<DeepSeekSettings>("DeepSeek"), Section<OpenRouterSettings>("OpenRouter"));
    }

    [Theory(Skip = SkipReason)]
    [InlineData("walmart-tags.jpg", true)]
    [InlineData("target-ad-tag.jpg", false)]
    [InlineData("publix-sample.jpg", false)]
    [InlineData("publix-pizza-sample.jpg", false)]
    [InlineData("publix-cheese-multibuy-sample.jpg", false)]
    [InlineData("publix-shelf-photo.jpg", true)]
    [InlineData("rimi-coca-cola-lemon.jpg", false)]
    [InlineData("rimi-fanta-orange.jpg", false)]
    [InlineData("rimi-sprite.jpg", false)]
    [InlineData("rimi-two-tags-similar.jpg", true)]
    [InlineData("rimi-three-tags-selftan.jpg", true)]
    [InlineData("rimi-three-tags-deodorant.jpg", true)]
    public async Task Print_WhatTheModelReads(string file, bool manyTags)
    {
        var path = Path.Combine(s_root, "design", "tags", file);
        Assert.True(File.Exists(path), $"Put the photo at {path}.");
        var photo = await File.ReadAllBytesAsync(path);
        var reads = new List<DbEntity.CaptureExtraction>();
        if (manyTags)
        {
            var shelf = await Extractor().ExtractShelf(photo, 20);
            output.WriteLine($"{shelf.Status}: {shelf.Tags?.Count ?? 0} tags");
            reads.AddRange((shelf.Tags ?? []).Select(x => x.Label));
        }
        else
        {
            var label = await Extractor().Extract(photo);
            output.WriteLine(label.Status.ToString());
            if (label.Extraction is { } extraction)
            {
                reads.Add(extraction);
            }
        }

        foreach (var read in reads)
        {
            output.WriteLine(System.Text.Json.JsonSerializer.Serialize(read.Fit()));
        }
    }
}
