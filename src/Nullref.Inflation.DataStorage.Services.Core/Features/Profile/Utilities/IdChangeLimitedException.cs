using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Utilities;

/// <summary>The caller's account is under a day old, so it may not be swapped for a new one yet. Answered with a 429.</summary>
public class IdChangeLimitedException : ShelfException
{
    public const string LimitedCode = "id_change_limited";

    /// <summary>How old an account must be before its owner may take a new ID.</summary>
    public static readonly TimeSpan MinimumAge = TimeSpan.FromDays(1);

    public IdChangeLimitedException()
        : base(LimitedCode, 429, "This ID was made less than a day ago. You can change it once a day.")
    {
    }
}
