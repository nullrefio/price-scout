namespace Nullref.Inflation.RestApi.Controllers;

/// <summary>
/// This closely aligns with <seealso cref="ProblemDetails"/>.
/// </summary>
public class ValidationResponseModel
{
    [Required]
    public string? Title { get; set; }
    [Required]
    public int Status { get; set; }
    [Required]
    public string? Type { get; set; }
    [Required]
    public string? TraceId { get; set; }

    /// <summary>A fixed word for what went wrong, where the app does something particular about it.</summary>
    [System.Text.Json.Serialization.JsonIgnore(Condition = System.Text.Json.Serialization.JsonIgnoreCondition.WhenWritingNull)]
    public string? Code { get; set; }
}

/// <summary>
/// This closely aligns with <seealso cref="ValidationProblemDetails"/>.
/// </summary>
public class UnprocessableEntityResponseModel : ValidationResponseModel
{
    [Required]
    public IDictionary<string, IEnumerable<FieldErrorModel>> Errors { get; set; } = new Dictionary<string, IEnumerable<FieldErrorModel>>();
}

public class ErrorMessageResponseModel : ValidationResponseModel
{
    [Required]
    public string ErrorMessage { get; set; } = string.Empty;
}
