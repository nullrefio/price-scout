namespace Nullref.Inflation.Domain.Types;

/// <summary>Who wrote a support message.</summary>
public enum MessageDirectionConstants
{
    /// <summary>A person using the app wrote to the administrator.</summary>
    FromUser = 0,

    /// <summary>The administrator replied.</summary>
    FromAdmin = 1,
}
