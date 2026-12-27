using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Utilities;

/// <summary>The caller has sent as many messages as one person may in a day. Answered with a 429.</summary>
public class MessageLimitedException : ShelfException
{
    public const string LimitedCode = "message_limited";

    public MessageLimitedException()
        : base(LimitedCode, 429, "You have sent many messages today. Please wait for a reply or try again tomorrow.")
    {
    }
}
