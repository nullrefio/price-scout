namespace Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Models;

/// <summary>A page of catalog rows in (last-modified time, id) order. Send <see cref="Cursor"/> as <c>after</c> for the next page, and keep the last one for the next sync.</summary>
[ReadOnly(true)]
public class CatalogPageModel<T> : AbstractValidatableModel, IModel
{
    [Required]
    public List<T> Items { get; internal set; } = [];

    /// <summary>The position after the last row returned. Unchanged from <c>after</c> when there is nothing new; null only when the catalog is empty and no <c>after</c> was sent.</summary>
    public string? Cursor { get; internal set; }

    /// <summary>True when more rows are ready now.</summary>
    [Required]
    public bool HasMore { get; internal set; }
}
