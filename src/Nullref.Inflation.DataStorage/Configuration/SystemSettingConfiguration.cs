namespace Nullref.Inflation.DataStorage.Configuration;

internal class SystemSettingConfiguration : IEntityTypeConfiguration<SystemSetting>
{
    public void Configure(EntityTypeBuilder<SystemSetting> builder)
    {
        builder.HasIndex(x => x.Key)
               .IsUnique();
    }
}
