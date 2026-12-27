using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Utilities;

/// <summary>An address has registered as many new devices as it may for now. Answered with a 429; the same device can try again after the window.</summary>
public class RegistrationLimitedException : ShelfException
{
    public const string LimitedCode = "registration_limited";

    public RegistrationLimitedException()
        : base(LimitedCode, 429, "Too many new devices from this internet address. Try again in a minute.")
    {
    }
}
