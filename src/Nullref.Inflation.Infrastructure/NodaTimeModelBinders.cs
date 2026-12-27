using Microsoft.AspNetCore.Mvc.ModelBinding;
using NodaTime;
using NodaTime.Text;

namespace Nullref.Inflation.Infrastructure;

/// <summary>Lets <c>[FromQuery]</c>, <c>[FromRoute]</c> and <c>[FromForm]</c> bind NodaTime's <see cref="LocalDate"/> and <see cref="LocalDateTime"/> from ISO-8601 text.</summary>
public sealed class NodaTimeModelBinderProvider : IModelBinderProvider
{
    public IModelBinder? GetBinder(ModelBinderProviderContext context)
    {
        ArgumentNullException.ThrowIfNull(context);

        var modelType = Nullable.GetUnderlyingType(context.Metadata.ModelType) ?? context.Metadata.ModelType;

        if (modelType == typeof(LocalDate))
            return new LocalDateModelBinder();

        if (modelType == typeof(LocalDateTime))
            return new LocalDateTimeModelBinder();

        return null;
    }
}

internal sealed class LocalDateModelBinder : IModelBinder
{
    public Task BindModelAsync(ModelBindingContext bindingContext)
    {
        ArgumentNullException.ThrowIfNull(bindingContext);

        var name = bindingContext.ModelName;
        var result = bindingContext.ValueProvider.GetValue(name);
        if (result == ValueProviderResult.None)
            return Task.CompletedTask;

        bindingContext.ModelState.SetModelValue(name, result);

        var value = result.FirstValue;
        if (string.IsNullOrWhiteSpace(value))
            return Task.CompletedTask;

        var parsed = LocalDatePattern.Iso.Parse(value);
        if (!parsed.Success)
        {
            bindingContext.ModelState.TryAddModelError(name, $"The value '{value}' is not a valid date. Use yyyy-MM-dd.");
            return Task.CompletedTask;
        }

        bindingContext.Result = ModelBindingResult.Success(parsed.Value);
        return Task.CompletedTask;
    }
}

internal sealed class LocalDateTimeModelBinder : IModelBinder
{
    public Task BindModelAsync(ModelBindingContext bindingContext)
    {
        ArgumentNullException.ThrowIfNull(bindingContext);

        var name = bindingContext.ModelName;
        var result = bindingContext.ValueProvider.GetValue(name);
        if (result == ValueProviderResult.None)
            return Task.CompletedTask;

        bindingContext.ModelState.SetModelValue(name, result);

        var value = result.FirstValue;
        if (string.IsNullOrWhiteSpace(value))
            return Task.CompletedTask;

        var parsed = LocalDateTimePattern.ExtendedIso.Parse(value);
        if (!parsed.Success)
        {
            bindingContext.ModelState.TryAddModelError(name, $"The value '{value}' is not a valid date/time. Use ISO-8601.");
            return Task.CompletedTask;
        }

        bindingContext.Result = ModelBindingResult.Success(parsed.Value);
        return Task.CompletedTask;
    }
}
