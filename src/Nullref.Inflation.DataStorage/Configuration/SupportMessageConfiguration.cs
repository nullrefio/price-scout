namespace Nullref.Inflation.DataStorage.Configuration;

internal class SupportMessageConfiguration : IEntityTypeConfiguration<SupportMessage>
{
    public void Configure(EntityTypeBuilder<SupportMessage> builder)
    {
        builder.HasOne(x => x.Contributor)
               .WithMany(x => x.SupportMessageList)
               .HasForeignKey(x => x.ContributorId)
               .OnDelete(DeleteBehavior.Restrict);

        builder.HasIndex(x => new { x.ContributorId, x.CreatedTimestamp });

        // The admin inbox: unread messages from users.
        builder.HasIndex(x => new { x.Direction, x.ReadAt });
    }
}
