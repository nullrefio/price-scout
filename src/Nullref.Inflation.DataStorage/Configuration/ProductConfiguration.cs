namespace Nullref.Inflation.DataStorage.Configuration;

internal class ProductConfiguration : IEntityTypeConfiguration<Product>
{
    public void Configure(EntityTypeBuilder<Product> builder)
    {
        // The catalog sync's keyset order. Fluent because the column is declared on the base class.
        builder.HasIndex(x => new { x.ModifiedTimestamp, x.Id });
    }
}
