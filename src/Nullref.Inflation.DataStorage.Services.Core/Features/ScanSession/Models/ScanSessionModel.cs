namespace Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Models;

/// <summary>One of the caller's visits to a store.</summary>
[ReadOnly(true)]
public class ScanSessionModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid ScanSessionId { get; internal set; }

    [Required]
    public Guid StoreId { get; internal set; }

    [Required]
    public string StoreName { get; internal set; } = string.Empty;

    /// <summary>UTC: the first scan.</summary>
    [Required, LocalDateTimeRange]
    [Sortable(IsDefault = true, IsDefaultAsc = false)]
    public LocalDateTime StartedAt { get; internal set; }

    /// <summary>UTC: the last scan.</summary>
    [Required, LocalDateTimeRange]
    public LocalDateTime EndedAt { get; internal set; }

    [Required]
    public int ScanCount { get; internal set; }
}
