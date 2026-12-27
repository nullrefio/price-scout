using NodaTime;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

namespace Nullref.Inflation.RestApi.Models;

/// <summary>The multipart body of <c>POST /capture/shelf</c>.</summary>
public class ShelfCreateFormModel
{
    [Required, FromForm(Name = "clientRequestId")]
    public Guid? ClientRequestId { get; set; }

    [Required, FromForm(Name = "storeId")]
    public Guid? StoreId { get; set; }

    /// <summary>UTC, as 2026-12-14T11:05:00.</summary>
    [Required, FromForm(Name = "observedAt")]
    public LocalDateTime? ObservedAt { get; set; }

    [Required, FromForm(Name = "utcOffsetMinutes")]
    public int? UtcOffsetMinutes { get; set; }

    /// <summary>A JPEG of the shelf, at most 25 MB.</summary>
    [Required, FromForm(Name = "photo")]
    public IFormFile? Photo { get; set; }

    public ShelfCreateModel ToModel() => new()
    {
        ClientRequestId = ClientRequestId.GetValueOrDefault(),
        StoreId = StoreId.GetValueOrDefault(),
        ObservedAt = ObservedAt.GetValueOrDefault(),
        UtcOffsetMinutes = UtcOffsetMinutes.GetValueOrDefault(),
    };
}
