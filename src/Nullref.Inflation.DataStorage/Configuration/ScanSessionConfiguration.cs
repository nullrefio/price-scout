namespace Nullref.Inflation.DataStorage.Configuration;

internal class ScanSessionConfiguration : IEntityTypeConfiguration<ScanSession>
{
    public void Configure(EntityTypeBuilder<ScanSession> builder)
    {
        builder.HasOne(x => x.Contributor)
               .WithMany(x => x.ScanSessionList)
               .HasForeignKey(x => x.ContributorId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasOne(x => x.Store)
               .WithMany(x => x.ScanSessionList)
               .HasForeignKey(x => x.StoreId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasIndex(x => new { x.ContributorId, x.StartedAt });

        // The admin dashboard's periods.
        // Called statically: the SQL Server provider, which comes along with the extension package, has a method of the same name.
        NpgsqlIndexBuilderExtensions.IncludeProperties(builder.HasIndex(x => x.StartedAt), x => new { x.StoreId, x.ContributorId, x.EndedAt });
    }
}
