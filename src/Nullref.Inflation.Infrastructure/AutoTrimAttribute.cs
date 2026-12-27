namespace Nullref.Inflation.Infrastructure;

/// <summary>Marks a string property that <see cref="ValidatableObjectExtensions.Validate{T}"/> trims before checking it.</summary>
[AttributeUsage(AttributeTargets.Property)]
public class AutoTrimAttribute : Attribute
{
}
