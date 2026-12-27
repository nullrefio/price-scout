namespace Nullref.Inflation.DataStorage.Configuration;

internal class AiCallConfiguration : IEntityTypeConfiguration<AiCall>
{
    public void Configure(EntityTypeBuilder<AiCall> builder)
    {
        // One call costs far less than the four decimals every other number keeps.
        builder.Property(x => x.CostUsd).HasColumnType("numeric(18,10)");
        builder.HasIndex(x => x.StartedAt);
        builder.HasIndex(x => x.CaptureId);
    }
}
