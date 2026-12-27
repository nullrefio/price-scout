namespace Nullref.Inflation.DataStorage.Configuration;

internal class PriceObservationConfiguration : IEntityTypeConfiguration<PriceObservation>
{
    public void Configure(EntityTypeBuilder<PriceObservation> builder)
    {
        // Restrict throughout: an observation is a historical fact.
        builder.HasOne(x => x.Capture)
               .WithOne(x => x.PriceObservation)
               .HasForeignKey<PriceObservation>(x => x.CaptureId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasOne(x => x.Product)
               .WithMany(x => x.PriceObservationList)
               .HasForeignKey(x => x.ProductId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasOne(x => x.Store)
               .WithMany(x => x.PriceObservationList)
               .HasForeignKey(x => x.StoreId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasOne(x => x.Contributor)
               .WithMany(x => x.PriceObservationList)
               .HasForeignKey(x => x.ContributorId)
               .OnDelete(DeleteBehavior.Restrict);

        // The admin dashboard's periods and breakdowns.
        // Called statically: the SQL Server provider, which comes along with the extension package, has a method of the same name.
        NpgsqlIndexBuilderExtensions.IncludeProperties(builder.HasIndex(x => x.ObservedAt), x => new { x.StoreId, x.ContributorId, x.CurrencyCode, x.PriceType });
    }
}
