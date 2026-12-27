namespace Nullref.Inflation.DataStorage.Configuration;

internal class CaptureConfiguration : IEntityTypeConfiguration<Capture>
{
    public void Configure(EntityTypeBuilder<Capture> builder)
    {
        // Restrict: a capture is a historical fact.
        builder.HasOne(x => x.Contributor)
               .WithMany(x => x.CaptureList)
               .HasForeignKey(x => x.ContributorId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasOne(x => x.Store)
               .WithMany(x => x.CaptureList)
               .HasForeignKey(x => x.StoreId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasOne(x => x.ScanSession)
               .WithMany(x => x.CaptureList)
               .HasForeignKey(x => x.ScanSessionId)
               .OnDelete(DeleteBehavior.Restrict);

        // The captures either side of a time, for finding its session.
        builder.HasIndex(x => new { x.ContributorId, x.ObservedAt });

        // Fluent rather than [Indexed(name, columnIndex, isUnique: true)]: Nullref.EFCore.Extensions 2026.1102.2005 drops isUnique for named composite indexes.
        builder.HasIndex(x => new { x.ContributorId, x.ClientCaptureId })
               .IsUnique();

        // The admin dashboard's periods, answered from the index where they need no other column.
        // Called statically: the SQL Server provider, which comes along with the extension package, has a method of the same name.
        NpgsqlIndexBuilderExtensions.IncludeProperties(builder.HasIndex(x => x.CreatedTimestamp), x => new { x.Status, x.ContributorId });

        // By status alone (the processor, the review queue) and by status and age.
        builder.HasIndex(x => new { x.Status, x.CreatedTimestamp });

        // Captures that still hold a photo, for the admin dashboard's counts. Named, because created_timestamp has an index already.
        builder.HasIndex(x => x.CreatedTimestamp, "ix_capture_created_timestamp_with_photo")
               .HasDatabaseName("ix_capture_created_timestamp_with_photo")
               .HasFilter("photo_path IS NOT NULL");

        builder.PropertyJson(x => x.Extraction);
        builder.PropertyJson(x => x.DetectedBarcodes);
    }
}
