namespace Nullref.Inflation.DataStorage.Configuration;

internal class StoreSourceMatchConfiguration : IEntityTypeConfiguration<StoreSourceMatch>
{
    public void Configure(EntityTypeBuilder<StoreSourceMatch> builder)
    {
        builder.HasOne(x => x.Store)
               .WithMany(x => x.StoreSourceMatchList)
               .HasForeignKey(x => x.StoreId)
               .OnDelete(DeleteBehavior.Restrict);

        // Fluent rather than [Indexed(name, columnIndex, isUnique: true)]: Nullref.EFCore.Extensions 2026.1102.2005 drops isUnique for named composite indexes.
        builder.HasIndex(x => new { x.Source, x.SourceId })
               .IsUnique();
    }
}
