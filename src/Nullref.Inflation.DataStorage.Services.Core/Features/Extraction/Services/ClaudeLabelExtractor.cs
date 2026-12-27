using System.Text.Json;
using System.Text.Json.Serialization;
using Anthropic;
using Anthropic.Exceptions;
using Anthropic.Models.Beta.Messages;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

/// <summary>Reads a label with Claude. With no API key in settings it reports <see cref="LabelExtractionStatus.NotConfigured"/> and sends nothing.</summary>
public class ClaudeLabelExtractor : ILabelExtractor
{
    public const string FallbackBeta = "server-side-fallback-2026-07-01";
    public const int MaxTokens = 16_000;
    public const int ShelfMaxTokens = 12_000;
    public const string BaseUrl = "https://api.anthropic.com";

    private static readonly JsonSerializerOptions s_json = new(JsonSerializerDefaults.Web) { Converters = { new JsonStringEnumConverter() } };

    private readonly ILogger<ClaudeLabelExtractor> _logger;
    private readonly string _model;
    private readonly AnthropicClient? _client;
    private readonly IAiCallLog? _calls;

    public ClaudeLabelExtractor(AnthropicSettings settings, ILogger<ClaudeLabelExtractor> logger)
        : this(settings, logger, (HttpClient?)null)
    {
    }

    public ClaudeLabelExtractor(AnthropicSettings settings, ILogger<ClaudeLabelExtractor> logger, IAiCallLog? calls)
        : this(settings, logger, (HttpClient?)null, calls)
    {
    }

    internal ClaudeLabelExtractor(AnthropicSettings settings, ILogger<ClaudeLabelExtractor> logger, HttpClient? httpClient, IAiCallLog? calls = null)
    {
        _calls = calls;
        settings.ThrowIfArgumentNull();
        _logger = logger.ThrowIfArgumentNull();
        _model = string.IsNullOrWhiteSpace(settings.Model) ? AnthropicSettings.DefaultModel : settings.Model;
        if (!settings.IsConfigured)
        {
            return;
        }

        // Passing ApiKey stops the SDK reading any credential from the environment, and BaseUrl is pinned so that the environment cannot redirect the key.
        _client = httpClient is null
            ? new AnthropicClient { ApiKey = settings.ApiKey, BaseUrl = BaseUrl }
            : new AnthropicClient { ApiKey = settings.ApiKey, BaseUrl = BaseUrl, HttpClient = httpClient, MaxRetries = 0 };
    }

    public async Task<LabelExtractionResult> Extract(byte[] jpeg, CancellationToken cancellationToken = default)
    {
        if (_client is null)
        {
            return new LabelExtractionResult(LabelExtractionStatus.NotConfigured);
        }

        var timer = Timer(AiCallOperationConstants.ReadLabel, MaxTokens, jpeg);
        try
        {
            var response = await _client.Beta.Messages.Create(Request(jpeg, LabelPrompt.System, LabelPrompt.User, LabelPrompt.Schema(), MaxTokens), cancellationToken);
            Answered(timer, response);
            var interpreted = Interpret(response);
            if (interpreted.Status == LabelExtractionStatus.Succeeded)
            {
                timer.Call.Outcome = AiCallOutcomeConstants.Succeeded;
            }

            return interpreted;
        }
        catch (OperationCanceledException) when (cancellationToken.IsCancellationRequested)
        {
            timer.Call.Outcome = AiCallOutcomeConstants.Cancelled;
            throw;
        }
        catch (Exception exception)
        {
            Threw(timer, exception);
            var isTransient = exception is AnthropicRateLimitException or Anthropic5xxException or AnthropicIOException or HttpRequestException or OperationCanceledException;
            _logger.LogError(exception, "Label extraction failed; transient: {IsTransient}", isTransient);
            return new LabelExtractionResult(LabelExtractionStatus.Failed, IsTransient: isTransient);
        }
        finally
        {
            await timer.Save(_calls);
        }
    }

    public async Task<IReadOnlyList<TagBox>> LocateTags(byte[] jpeg, int maxTags, CancellationToken cancellationToken = default)
    {
        if (_client is null)
        {
            return [];
        }

        var timer = Timer(AiCallOperationConstants.LocateTags, MaxTokens, jpeg);
        try
        {
            var schema = JsonSerializer.Deserialize<Dictionary<string, JsonElement>>(LabelPrompt.LocateSchemaJson)!;
            var response = await _client.Beta.Messages.Create(Request(jpeg, LabelPrompt.LocateSystem, LabelPrompt.LocateUser, schema, MaxTokens), cancellationToken);
            Answered(timer, response);
            if (Text(response) is not { } text)
            {
                return [];
            }

            var boxes = ShelfAnswer.Boxes(text, maxTags);
            timer.Call.Outcome = AiCallOutcomeConstants.Succeeded;
            return boxes;
        }
        catch (OperationCanceledException) when (cancellationToken.IsCancellationRequested)
        {
            timer.Call.Outcome = AiCallOutcomeConstants.Cancelled;
            throw;
        }
        catch (Exception exception)
        {
            Threw(timer, exception);
            _logger.LogError(exception, "Finding tags failed");
            return [];
        }
        finally
        {
            await timer.Save(_calls);
        }
    }

    public async Task<ShelfExtractionResult> ExtractShelf(byte[] jpeg, int maxTags, CancellationToken cancellationToken = default)
    {
        if (_client is null)
        {
            return new ShelfExtractionResult(LabelExtractionStatus.NotConfigured);
        }

        var timer = Timer(AiCallOperationConstants.ReadShelf, ShelfMaxTokens, jpeg);
        try
        {
            var request = Request(jpeg, LabelPrompt.System + "\n\n" + LabelPrompt.ShelfSystem(maxTags), LabelPrompt.ShelfUser, LabelPrompt.ShelfSchema(), ShelfMaxTokens);
            var response = await _client.Beta.Messages.Create(request, cancellationToken);
            Answered(timer, response);
            var result = Text(response) is { } text
                ? ShelfAnswer.Parse(text)
                : ShelfExtractionResult.Failed(response.StopReason?.Raw() == "max_tokens" ? ShelfFailure.TooMany : ShelfFailure.Unusable);
            if (result.Status == LabelExtractionStatus.Succeeded)
            {
                timer.Call.Outcome = AiCallOutcomeConstants.Succeeded;
            }

            return result;
        }
        catch (OperationCanceledException) when (cancellationToken.IsCancellationRequested)
        {
            timer.Call.Outcome = AiCallOutcomeConstants.Cancelled;
            throw;
        }
        catch (Exception exception)
        {
            Threw(timer, exception);
            _logger.LogError(exception, "Shelf extraction failed");
            return ShelfExtractionResult.Failed(ShelfExtractionResult.FailureOf(exception));
        }
        finally
        {
            await timer.Save(_calls);
        }
    }

    private AiCallTimer Timer(AiCallOperationConstants operation, int maxTokens, byte[] jpeg)
        => new(operation, LabelReadingSettings.Anthropic, _model, maxTokens, jpeg);

    private static void Answered(AiCallTimer timer, BetaMessage response)
    {
        timer.Stop();
        var call = timer.Call;
        // Answered and charged for, so unusable until it has been read.
        call.Outcome = AiCallOutcomeConstants.Unusable;
        call.HttpStatus = 200;

        // A field missing from the answer costs that column, not the reading.
        try
        {
            call.ResponseId = AiCallTimer.Fit(response.ID, DbEntity.AiCall.MaxLengthValues.ResponseId);
            call.Model = AiCallTimer.Fit(response.Model.Raw(), DbEntity.AiCall.MaxLengthValues.Model)!;
            call.FinishReason = AiCallTimer.Fit(response.StopReason?.Raw(), DbEntity.AiCall.MaxLengthValues.FinishReason);
            var usage = response.Usage;
            call.RawUsage = AiCallTimer.Fit(JsonSerializer.Serialize(usage.RawData), DbEntity.AiCall.MaxLengthValues.RawUsage);
            call.InputTokens = (int)usage.InputTokens;
            call.OutputTokens = (int)usage.OutputTokens;
            call.CacheReadTokens = (int?)usage.CacheReadInputTokens;
            call.CacheWriteTokens = (int?)usage.CacheCreationInputTokens;
        }
        catch (AnthropicInvalidDataException)
        {
        }
    }

    private static void Threw(AiCallTimer timer, Exception exception)
    {
        timer.Call.ErrorType = exception.GetType().Name;
        if (exception is AnthropicApiException refused)
        {
            timer.Call.HttpStatus = (int)refused.StatusCode;
            timer.Call.Outcome = AiCallOutcomeConstants.Refused;
        }
    }

    private MessageCreateParams Request(byte[] jpeg, string system, string user, Dictionary<string, System.Text.Json.JsonElement> schema, int maxTokens) => new()
    {
        Model = _model,
        MaxTokens = maxTokens,
        System = system,
        Betas = [FallbackBeta],
        Fallbacks = new Default(),
        OutputConfig = new BetaOutputConfig
        {
            Effort = Effort.Low,
            Format = new BetaJsonOutputFormat { Schema = schema },
        },
        Messages =
        [
            new BetaUserMessageParam
            {
                Content = new List<BetaContentBlockParam>
                {
                    new BetaImageBlockParam { Source = new BetaBase64ImageSource { Data = Convert.ToBase64String(jpeg), MediaType = MediaType.ImageJpeg } },
                    new BetaTextBlockParam { Text = user },
                },
            },
        ],
    };

    /// <summary>The answer's json, or null. A refused or cut-off answer is not parsed.</summary>
    private string? Text(BetaMessage response)
    {
        var stopReason = response.StopReason?.Raw();
        if (stopReason != "end_turn")
        {
            _logger.LogWarning("Label extraction stopped with {StopReason}", stopReason);
            return null;
        }

        // Where a fallback model took over, its answer follows the last fallback block.
        var text = new System.Text.StringBuilder();
        foreach (var block in response.Content)
        {
            if (block.TryPickFallback(out _))
            {
                text.Clear();
            }
            else if (block.TryPickText(out var part))
            {
                text.Append(part.Text);
            }
        }

        return text.ToString();
    }

    private LabelExtractionResult Interpret(BetaMessage response)
    {
        if (Text(response) is not { } answer)
        {
            return new LabelExtractionResult(LabelExtractionStatus.Failed);
        }

        var extraction = JsonSerializer.Deserialize<DbEntity.CaptureExtraction>(answer, s_json);
        // Barcodes are read by a barcode reader. One the model volunteers is not used.
        if (extraction is not null)
        {
            extraction.Gtin = null;
        }

        return extraction is null
            ? new LabelExtractionResult(LabelExtractionStatus.Failed)
            : new LabelExtractionResult(LabelExtractionStatus.Succeeded, extraction);
    }
}
