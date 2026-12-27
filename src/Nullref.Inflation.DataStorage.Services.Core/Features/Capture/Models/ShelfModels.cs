namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

public class ShelfCreateModel : IValidatableObject
{
    /// <summary>One per photo, so that a repeated upload makes nothing twice.</summary>
    [Required]
    public Guid ClientRequestId { get; set; }

    [Required]
    public Guid StoreId { get; set; }

    /// <summary>UTC.</summary>
    [Required, LocalDateTimeRange]
    public LocalDateTime ObservedAt { get; set; }

    [Required, Range(-840, 840)]
    public int UtcOffsetMinutes { get; set; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext) => [];
}

public class ShelfItemModel
{
    [Required]
    public CaptureModel Capture { get; internal set; } = new();

    /// <summary>The tag cut from the photo, for the phone to keep. The server stores neither it nor the photo.</summary>
    public byte[]? TagImage { get; internal set; }
}

public class ShelfResultModel
{
    [Required]
    public List<ShelfItemModel> Items { get; internal set; } = [];

    /// <summary>Tags seen whose price could not be read.</summary>
    public int SkippedUnreadable { get; internal set; }

    /// <summary>Readable tags beyond the limit for one photo.</summary>
    public int SkippedOverLimit { get; internal set; }

    /// <summary>The most tags read from one photo, when this photo reached it and may hold more.</summary>
    public int? TagLimit { get; internal set; }
}
