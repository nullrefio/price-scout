namespace Nullref.Inflation.Domain.Types;

/// <summary>What a model was asked to do with a photo.</summary>
public enum AiCallOperationConstants
{
    /// <summary>One price tag: a whole photo or a cut from it.</summary>
    ReadLabel = 0,
    LocateTags = 1,
    ReadShelf = 2,
}

public enum AiCallOutcomeConstants
{
    Succeeded = 0,

    /// <summary>The service answered with an error status.</summary>
    Refused = 1,

    /// <summary>Answered, but cut off, refused by the model or not the shape asked for. The tokens are still charged.</summary>
    Unusable = 2,

    /// <summary>Not answered: a time limit or a network failure.</summary>
    Failed = 3,
    Cancelled = 4,
}
