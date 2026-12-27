namespace Nullref.Inflation.DataStorage.Configuration;

internal class CodeBridgeConfiguration : IEntityTypeConfiguration<CodeBridge>
{
    public void Configure(EntityTypeBuilder<CodeBridge> builder)
    {
        // Fluent for the reason given in ShelfCodeConfiguration.
        builder.HasIndex(x => new { x.ScopeKey, x.Code })
               .IsUnique();

        // The catalog sync's keyset order.
        builder.HasIndex(x => new { x.ModifiedTimestamp, x.Id });
    }
}
