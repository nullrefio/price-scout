using System.Diagnostics.CodeAnalysis;
using System.Reflection;
using Microsoft.AspNetCore.Mvc.ApiExplorer;

namespace Nullref.Inflation.AdminApi.Controllers;

[ExcludeFromCodeCoverage]
public static class DefaultApiResponses
{
    public static void CheckControllerActions(Assembly asm)
    {
        var allActions = asm.GetTypes()
            .Where(type => typeof(AppControllerBase).IsAssignableFrom(type))
            .SelectMany(type =>
                type.GetMethods(BindingFlags.Instance | BindingFlags.DeclaredOnly | BindingFlags.Public))
            .Select(x => new
            {
                ControllerName = x.DeclaringType?.Name,
                ActionName = x.Name
            })
            .ToList();

        var withInvalidAccepted = allActions
            .Where(x => HasActionName(x.ActionName) && HasAcceptedName(x.ActionName))
            .Select(x => $"{x.ControllerName}.{x.ActionName}");
        var error = string.Join(Environment.NewLine, withInvalidAccepted);
        if (!string.IsNullOrEmpty(error))
        {
            throw new InvalidOperationException("Accepted response cannot implement action name.\r\n" + error);
        }

        var actionsWithInvalidName = allActions
            .Where(x => !HasActionName(x.ActionName) && !HasAcceptedName(x.ActionName))
            .Select(x => $"{x.ControllerName}.{x.ActionName}");
        error = string.Join(Environment.NewLine, actionsWithInvalidName);
        if (!string.IsNullOrEmpty(error))
        {
            throw new InvalidOperationException("Action has invalid name.\r\n" + error);
        }
    }

    private static bool HasActionName(string actionName)
    {
        return actionName.StartsWith(nameof(Get)) ||
               actionName.StartsWith(nameof(Create)) ||
               actionName.StartsWith(nameof(CreateNoReturn)) ||
               actionName.StartsWith(nameof(Update)) ||
               actionName.StartsWith(nameof(UpdateNoReturn)) ||
               actionName.StartsWith(nameof(Delete)) ||
               actionName.StartsWith(nameof(Upload)) ||
               actionName.StartsWith(nameof(Execute)) ||
               actionName.StartsWith(nameof(Queue));
    }

    private static bool HasAcceptedName(string actionName)
    {
        return actionName.EndsWith(nameof(Accepted));
    }

    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void Get<T>(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void GetNoReturn(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void GetFile(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void CreateNoReturn(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status201Created)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void Create(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void UpdateNoReturn(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(ErrorMessageResponseModel), StatusCodes.Status409Conflict)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void Update(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void Execute(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(ErrorMessageResponseModel), StatusCodes.Status409Conflict)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void Delete(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status202Accepted)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(UnprocessableEntityResponseModel), StatusCodes.Status422UnprocessableEntity)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Suffix)]
    public static void Accepted(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Suffix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void UploadNoReturn(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void Upload(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }

    [ProducesResponseType(StatusCodes.Status202Accepted)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status404NotFound)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status403Forbidden)]
    [ProducesResponseType(typeof(ValidationResponseModel), StatusCodes.Status429TooManyRequests)]
    [ProducesDefaultResponseType(typeof(ValidationResponseModel))]
    [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
    public static void Queue(
        [ApiConventionNameMatch(ApiConventionNameMatchBehavior.Prefix)]
        params int[] list)
    {
    }
}
