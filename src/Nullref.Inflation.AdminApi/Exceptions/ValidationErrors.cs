using System.Diagnostics;
using System.Text.Json;
using Microsoft.Extensions.Options;
using Nullref.Inflation.AdminApi.Controllers;

namespace Nullref.Inflation.AdminApi.Exceptions;

/// <summary>The one shape of a 422, whether MVC or a service found the fault. Field names are camelCase, as in the request.</summary>
public static class ValidationErrors
{
    public static IDictionary<string, IEnumerable<FieldErrorModel>> CamelCase(IEnumerable<KeyValuePair<string, IEnumerable<FieldErrorModel>>> errors)
        => errors.GroupBy(x => CamelCase(x.Key))
            .ToDictionary(x => x.Key, x => (IEnumerable<FieldErrorModel>)x.SelectMany(y => y.Value).ToList());

    public static IActionResult InvalidModelState(ActionContext context)
    {
        var errors = context.ModelState
            .Where(x => x.Value is { Errors.Count: > 0 })
            .Select(x => KeyValuePair.Create(x.Key, (IEnumerable<FieldErrorModel>)x.Value!.Errors
                .Select(error => new FieldErrorModel { Message = string.IsNullOrEmpty(error.ErrorMessage) ? "The value is not valid." : error.ErrorMessage })
                .ToList()));

        var mapping = context.HttpContext.RequestServices.GetRequiredService<IOptions<ApiBehaviorOptions>>().Value.ClientErrorMapping;
        mapping.TryGetValue(StatusCodes.Status422UnprocessableEntity, out var data);
        var result = new ObjectResult(new UnprocessableEntityResponseModel
        {
            Title = data?.Title,
            Type = data?.Link,
            Status = StatusCodes.Status422UnprocessableEntity,
            TraceId = Activity.Current?.Id ?? context.HttpContext.TraceIdentifier,
            Errors = CamelCase(errors),
        })
        {
            StatusCode = StatusCodes.Status422UnprocessableEntity,
        };
        result.ContentTypes.Add("application/json");
        return result;
    }

    private static string CamelCase(string path) => string.Join('.', path.TrimStart('$', '.').Split('.').Select(JsonNamingPolicy.CamelCase.ConvertName));
}
