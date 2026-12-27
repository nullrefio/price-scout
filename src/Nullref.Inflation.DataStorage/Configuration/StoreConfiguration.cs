namespace Nullref.Inflation.DataStorage.Configuration;

internal class StoreConfiguration : IEntityTypeConfiguration<Store>
{
    public void Configure(EntityTypeBuilder<Store> builder)
    {
        // Fluent: a partial index (only rows with a source id), which [Indexed] cannot express. A store a person added has none.
        builder.HasIndex(x => new { x.Source, x.SourceId })
               .IsUnique()
               .HasFilter("source_id IS NOT NULL");

        // The admin dashboard's counts of stores people added (source 1, User): a handful among a million imported ones.
        builder.HasIndex(x => x.CreatedTimestamp)
               .HasFilter("source = 1");
    }
}
