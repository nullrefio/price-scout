namespace Nullref.Inflation.DataStorage.Services.Core.Models;

/// <summary>
/// The answer to a lookup that may find nothing. Services never return null, and finding nothing is an expected
/// answer here rather than a bad request, so the service returns this instead of throwing <see cref="EntityNotFoundException"/>.
/// Use it only where the caller asks whether something exists; a request for a known id still throws.
/// </summary>
[ReadOnly(true)]
public class ResultModel<T> : AbstractValidatableModel, IModel
    where T : class
{
    /// <summary>True when there is no <see cref="Item"/>; <see cref="ErrorMessage"/> says why.</summary>
    [Required]
    public bool InError { get; internal set; }

    /// <summary>Why there is no item. Null when one was found.</summary>
    public string? ErrorMessage { get; internal set; }

    /// <summary>The item found. Null exactly when <see cref="InError"/> is true.</summary>
    public T? Item { get; internal set; }

    public static ResultModel<T> Found(T item)
    {
        ArgumentNullException.ThrowIfNull(item);
        return new() { Item = item };
    }

    public static ResultModel<T> Error(string errorMessage)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(errorMessage);
        return new() { InError = true, ErrorMessage = errorMessage };
    }
}
