namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>Why a shelf photo could not be read. The code is for the app to act on; the message is for the person.</summary>
public class ShelfException : Exception
{
    public const string PhotoTooLarge = "photo_too_large";
    public const string PhotoUnreadable = "photo_unreadable";
    public const string ReadingTimedOut = "reading_timed_out";
    public const string ReadingUnavailable = "reading_unavailable";
    public const string ReadingUnusable = "reading_unusable";
    public const string NoTags = "no_tags";
    public const string TooManyTags = "too_many_tags";

    public ShelfException(string code, int status, string message)
        : base(message)
    {
        Code = code;
        Status = status;
    }

    public string Code { get; }

    /// <summary>The HTTP status it is answered with.</summary>
    public int Status { get; }
}
