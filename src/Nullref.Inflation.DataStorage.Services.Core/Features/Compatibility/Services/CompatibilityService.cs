using Nullref.Inflation.DataStorage.Services.Core.Features.Compatibility.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Compatibility.Services;

public interface ICompatibilityService
{
    Task<CompatibilityModel> Get();
}

[ScopedLifetime]
public class CompatibilityService : ServiceBase, ICompatibilityService
{
    public CompatibilityService(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration)
    {
    }

    public async Task<CompatibilityModel> Get()
    {
        var settings = await _context.SystemSetting.AsNoTracking().ToDictionaryAsync(x => x.Key, x => x.Value);

        int? Number(string key) => settings.TryGetValue(key, out var value) && int.TryParse(value, out var number) ? number : null;
        string? Words(string key) => settings.TryGetValue(key, out var value) && !string.IsNullOrWhiteSpace(value) ? value : null;

        return new CompatibilityModel
        {
            // With no usable setting nothing is refused.
            MinLevel = Number(ApiCompatibility.Keys.MinAppApiLevel) ?? 0,
            RecommendedLevel = Number(ApiCompatibility.Keys.RecommendedAppApiLevel),
            ServerLevel = ApiCompatibility.Level,
            Message = Words(ApiCompatibility.Keys.UpdateMessage),
            DownloadUrl = Words(ApiCompatibility.Keys.DownloadUrl),
        };
    }
}
