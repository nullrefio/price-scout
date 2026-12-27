namespace Nullref.Inflation.DataStorage.Configuration;

internal class TagBarcodeEvidenceConfiguration : IEntityTypeConfiguration<TagBarcodeEvidence>
{
    public void Configure(EntityTypeBuilder<TagBarcodeEvidence> builder)
    {
        builder.HasIndex(x => x.ScopeKey)
               .IsUnique();
    }
}
