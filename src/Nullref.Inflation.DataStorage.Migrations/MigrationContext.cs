namespace Nullref.Inflation.DataStorage.Migrations;

/// <summary>The context the migrations belong to: <see cref="DataContext"/> with its own history table. Only this project migrates with it.</summary>
public class MigrationContext : DataContext
{
    public const string HistoryTable = "__ef_migration";

    public MigrationContext(IContextStartup startup, DbContextOptions options) : base(startup, options)
    {
    }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
    {
        base.OnConfiguring(optionsBuilder);
        optionsBuilder.UseNpgsql(x => x.MigrationsHistoryTable(HistoryTable));
    }
}
