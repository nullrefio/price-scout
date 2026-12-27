namespace Nullref.Inflation.DataStorage.Configuration;

internal class ShelfCodeConfiguration : IEntityTypeConfiguration<ShelfCode>
{
    public void Configure(EntityTypeBuilder<ShelfCode> builder)
    {
        builder.HasOne(x => x.Product)
               .WithMany(x => x.ShelfCodeList)
               .HasForeignKey(x => x.ProductId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasOne(x => x.Store)
               .WithMany(x => x.ShelfCodeList)
               .HasForeignKey(x => x.StoreId)
               .OnDelete(DeleteBehavior.Restrict);

        // Fluent rather than [Indexed(name, columnIndex, isUnique: true)]: Nullref.EFCore.Extensions 2026.1102.2005 drops isUnique for named composite indexes.
        builder.HasIndex(x => new { x.ScopeKey, x.Code })
               .IsUnique();

        // The catalog sync's keyset order.
        builder.HasIndex(x => new { x.ModifiedTimestamp, x.Id });
    }
}
