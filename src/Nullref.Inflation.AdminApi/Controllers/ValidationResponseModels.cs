namespace Nullref.Inflation.AdminApi.Controllers;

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
