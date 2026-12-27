using System.Net;
using System.Net.Http.Headers;
using System.Text;
using System.Text.Json;
using System.Text.RegularExpressions;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

/// <summary>
/// Reads a label through an OpenAI-style chat-completions API: DeepSeek, OpenRouter (any of its image models), or another service with the same request shape. With no API key in settings it reports <see cref="LabelExtractionStatus.NotConfigured"/> and sends nothing.
/// </summary>
public partial class ChatCompletionsLabelExtractor : ILabelExtractor
{
    public const int MaxTokens = 4_000;
    public const int ShelfMaxTokens = 12_000;

    private readonly ILogger<ChatCompletionsLabelExtractor> _logger;
    private readonly ChatCompletionsSettings _settings;
    private readonly HttpClient? _client;
    private readonly Uri? _endpoint;
    private readonly IAiCallLog? _calls;

    public ChatCompletionsLabelExtractor(ChatCompletionsSettings settings, ILogger<ChatCompletionsLabelExtractor> logger)
        : this(settings, logger, (HttpClient?)null)
    {
    }

    public ChatCompletionsLabelExtractor(ChatCompletionsSettings settings, ILogger<ChatCompletionsLabelExtractor> logger, IAiCallLog? calls)
        : this(settings, logger, (HttpClient?)null, calls)
    {
    }

    internal ChatCompletionsLabelExtractor(ChatCompletionsSettings settings, ILogger<ChatCompletionsLabelExtractor> logger, HttpClient? httpClient, IAiCallLog? calls = null)
    {
        _calls = calls;
        _settings = settings.ThrowIfArgumentNull();
        _logger = logger.ThrowIfArgumentNull();
        if (!settings.IsConfigured)
        {
            return;
        }

        if (!Uri.TryCreate(settings.BaseUrlOrDefault.TrimEnd('/') + "/chat/completions", UriKind.Absolute, out _endpoint) || _endpoint.Scheme != Uri.UriSchemeHttps)
        {
            throw new InvalidOperationException($"{settings.SectionName}:BaseUrl must be an https address.");
        }

        _client = httpClient ?? new HttpClient { Timeout = TimeSpan.FromSeconds(90) };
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
            using var request = new HttpRequestMessage(HttpMethod.Post, _endpoint)
            {
                Content = new StringContent(JsonSerializer.Serialize(Body(jpeg, LabelPrompt.System + "\n\n" + LabelPrompt.JsonInstruction, LabelPrompt.User, MaxTokens)), Encoding.UTF8, "application/json"),
            };
            request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", _settings.ApiKey);
            using var response = await _client.SendAsync(request, cancellationToken);
            Answered(timer, response);
            if (!response.IsSuccessStatusCode)
            {
                var transient = response.StatusCode is HttpStatusCode.TooManyRequests or >= HttpStatusCode.InternalServerError;
                _logger.LogError("Label extraction was refused with {Status}; transient: {IsTransient}", (int)response.StatusCode, transient);
                return new LabelExtractionResult(LabelExtractionStatus.Failed, IsTransient: transient);
            }

            var body = await response.Content.ReadAsStringAsync(cancellationToken);
            timer.Stop();
            var interpreted = Interpret(body, timer);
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
        catch (Exception exception) when (exception is HttpRequestException or OperationCanceledException)
        {
            timer.Call.ErrorType = exception.GetType().Name;
            _logger.LogError(exception, "Label extraction failed; transient: true");
            return new LabelExtractionResult(LabelExtractionStatus.Failed, IsTransient: true);
        }
        catch (Exception exception)
        {
            timer.Call.ErrorType = exception.GetType().Name;
            _logger.LogError(exception, "Label extraction failed; transient: false");
            return new LabelExtractionResult(LabelExtractionStatus.Failed);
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
            using var request = new HttpRequestMessage(HttpMethod.Post, _endpoint)
            {
                Content = new StringContent(JsonSerializer.Serialize(Body(jpeg, LabelPrompt.LocateSystem, LabelPrompt.LocateUser, MaxTokens)), Encoding.UTF8, "application/json"),
            };
            request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", _settings.ApiKey);
            using var response = await _client.SendAsync(request, cancellationToken);
            Answered(timer, response);
            if (!response.IsSuccessStatusCode)
            {
                _logger.LogError("Finding tags was refused with {Status}", (int)response.StatusCode);
                return [];
            }

            var body = await response.Content.ReadAsStringAsync(cancellationToken);
            timer.Stop();
            if (Answer(body, timer) is not { } text)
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
            timer.Call.ErrorType = exception.GetType().Name;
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
            var system = LabelPrompt.System + "\n\n" + LabelPrompt.ShelfSystem(maxTags) + "\n\n" + LabelPrompt.ShelfJsonInstruction;
            using var request = new HttpRequestMessage(HttpMethod.Post, _endpoint)
            {
                Content = new StringContent(JsonSerializer.Serialize(Body(jpeg, system, LabelPrompt.ShelfUser, ShelfMaxTokens)), Encoding.UTF8, "application/json"),
            };
            request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", _settings.ApiKey);
            using var response = await _client.SendAsync(request, cancellationToken);
            Answered(timer, response);
            if (!response.IsSuccessStatusCode)
            {
                _logger.LogError("Shelf extraction was refused with {Status}", (int)response.StatusCode);
                return ShelfExtractionResult.Failed(ShelfFailure.Unavailable);
            }

            var body = await response.Content.ReadAsStringAsync(cancellationToken);
            timer.Stop();
            if (Answer(body, timer) is not { } text)
            {
                var finish = timer.Call.FinishReason;
                _logger.LogError("Shelf reading not usable: {Length} characters, finish {FinishReason}", body.Length, finish);
                return ShelfExtractionResult.Failed(finish == "length" ? ShelfFailure.TooMany : ShelfFailure.Unusable);
            }

            var dropped = new List<string>();
            try
            {
                var result = ShelfAnswer.Parse(text, dropped);
                if (result.Status != LabelExtractionStatus.Succeeded)
                {
                    _logger.LogError("Shelf reading not usable: {Length} characters, starting {Answer}", text.Length, text[..Math.Min(text.Length, 2_000)]);
                }
                else
                {
                    timer.Call.Outcome = AiCallOutcomeConstants.Succeeded;
                    if (dropped.Count > 0)
                    {
                        _logger.LogWarning("Shelf reading had values left out: {Dropped}", dropped);
                    }
                }

                return result;
            }
            catch (JsonException exception)
            {
                _logger.LogError(exception, "Shelf reading not parsed: {Length} characters, starting {Answer}", text.Length, text[..Math.Min(text.Length, 2_000)]);
                return ShelfExtractionResult.Failed(ShelfFailure.Unusable);
            }
        }
        catch (OperationCanceledException) when (cancellationToken.IsCancellationRequested)
        {
            timer.Call.Outcome = AiCallOutcomeConstants.Cancelled;
            throw;
        }
        catch (Exception exception)
        {
            timer.Call.ErrorType = exception.GetType().Name;
            _logger.LogError(exception, "Shelf extraction failed");
            return ShelfExtractionResult.Failed(ShelfExtractionResult.FailureOf(exception));
        }
        finally
        {
            await timer.Save(_calls);
        }
    }

    private AiCallTimer Timer(AiCallOperationConstants operation, int maxTokens, byte[] jpeg)
        => new(operation, _settings.SectionName, _settings.ModelOrDefault, maxTokens, jpeg);

    private static void Answered(AiCallTimer timer, HttpResponseMessage response)
    {
        timer.Call.HttpStatus = (int)response.StatusCode;
        if (!response.IsSuccessStatusCode)
        {
            timer.Call.Outcome = AiCallOutcomeConstants.Refused;
        }
    }

    private Dictionary<string, object> Body(byte[] jpeg, string system, string user, int maxTokens)
    {
        var body = new Dictionary<string, object>
        {
            ["model"] = _settings.ModelOrDefault,
            ["max_tokens"] = maxTokens,
            ["temperature"] = 0,
            ["response_format"] = new { type = "json_object" },
            ["messages"] = new object[]
            {
                new { role = "system", content = system },
                new
                {
                    role = "user",
                    content = new object[]
                    {
                        new { type = "image_url", image_url = new { url = "data:image/jpeg;base64," + Convert.ToBase64String(jpeg) } },
                        new { type = "text", text = user },
                    },
                },
            },
        };

        // OpenRouter counts reasoning against max_tokens and returns it beside the answer, so it is capped and left out.
        if (_settings is OpenRouterSettings { ReasoningEffort: var effort } && !string.IsNullOrWhiteSpace(effort))
        {
            body["reasoning"] = new { effort = effort.Trim(), exclude = true };
        }

        return body;
    }

    /// <summary>The answer's json, or null. A cut-off or empty answer is not parsed.</summary>
    private string? Answer(string body, AiCallTimer timer)
    {
        // Answered and charged for, so unusable until it has been read.
        timer.Call.Outcome = AiCallOutcomeConstants.Unusable;
        using var document = JsonDocument.Parse(body);
        timer.ReadChatCompletion(document.RootElement);
        if (document.RootElement.TryGetProperty("usage", out var usage))
        {
            _logger.LogInformation("Label reader used {Usage}", usage.GetRawText());
        }

        var choice = document.RootElement.GetProperty("choices")[0];
        var finish = choice.TryGetProperty("finish_reason", out var reason) ? reason.GetString() : null;
        timer.Call.FinishReason = AiCallTimer.Fit(finish, DbEntity.AiCall.MaxLengthValues.FinishReason);
        var text = choice.GetProperty("message").TryGetProperty("content", out var content) ? content.GetString() : null;
        if (finish != "stop" || string.IsNullOrWhiteSpace(text))
        {
            _logger.LogWarning("Label extraction stopped with {FinishReason}", finish);
            return null;
        }

        // Some models wrap the object in a markdown fence.
        var fenced = Fence().Match(text);
        return fenced.Success ? fenced.Groups[1].Value : text;
    }

    private LabelExtractionResult Interpret(string body, AiCallTimer timer)
    {
        if (Answer(body, timer) is not { } text)
        {
            return new LabelExtractionResult(LabelExtractionStatus.Failed);
        }

        using var document = JsonDocument.Parse(text);
        var extraction = LenientLabel.Read(document.RootElement);
        // Barcodes are read by a barcode reader. One the model volunteers is not used.
        if (extraction is not null)
        {
            extraction.Gtin = null;
        }

        return extraction is null
            ? new LabelExtractionResult(LabelExtractionStatus.Failed)
            : new LabelExtractionResult(LabelExtractionStatus.Succeeded, extraction);
    }

    [GeneratedRegex(@"^\s*```(?:json)?\s*(.*?)\s*```\s*$", RegexOptions.Singleline)]
    private static partial Regex Fence();
}
