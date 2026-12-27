using Nullref.Common.EFFunctional;

namespace Nullref.Inflation.DataStorage;

public class DataContext : ContextBase
{
#if DEBUG
    private static readonly bool ValidateData = true;
#else
    private static readonly bool ValidateData = false;
#endif

    public DataContext(IContextStartup startup, DbContextOptions options) : base(startup, options)
    {
        ChangeTracker.LazyLoadingEnabled = false;
    }

    public virtual DbSet<Contributor> Contributor { get; protected set; } = null!;
    public virtual DbSet<Store> Store { get; protected set; } = null!;
    public virtual DbSet<Product> Product { get; protected set; } = null!;
    public virtual DbSet<Capture> Capture { get; protected set; } = null!;
    public virtual DbSet<ScanSession> ScanSession { get; protected set; } = null!;
    public virtual DbSet<PriceObservation> PriceObservation { get; protected set; } = null!;
    public virtual DbSet<ShelfCode> ShelfCode { get; protected set; } = null!;
    public virtual DbSet<CodeBridge> CodeBridge { get; protected set; } = null!;
    public virtual DbSet<StoreSourceMatch> StoreSourceMatch { get; protected set; } = null!;
    public virtual DbSet<TagBarcodeEvidence> TagBarcodeEvidence { get; protected set; } = null!;
    public virtual DbSet<SystemSetting> SystemSetting { get; protected set; } = null!;
    public virtual DbSet<AiCall> AiCall { get; protected set; } = null!;
    public virtual DbSet<SupportMessage> SupportMessage { get; protected set; } = null!;

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
    {
        optionsBuilder.UseSnakeCaseNamingConvention();
        base.OnConfiguring(optionsBuilder);

        // After base: ContextBase turns proxies on when the startup allows lazy loading, which ContextStartup does by default.
        optionsBuilder.UseLazyLoadingProxies(false);
    }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.HasCollation(DatabaseConstantValues.CollationName, locale: "en-u-ks-primary", provider: "icu", deterministic: false);
        modelBuilder.UseCollation(DatabaseConstantValues.CollationName);

        modelBuilder.ApplyIgnoreConfigurations([System.Reflection.Assembly.GetExecutingAssembly()]);
        modelBuilder.ApplyConfigurationsFromAssembly(System.Reflection.Assembly.GetExecutingAssembly());

        base.OnModelCreating(modelBuilder);

        // After base, which adds them: an index on the primary key's own columns only repeats the key.
        RemovePrimaryKeyDuplicateIndexes(modelBuilder);
    }

    private static void RemovePrimaryKeyDuplicateIndexes(ModelBuilder modelBuilder)
    {
        foreach (var entityType in modelBuilder.Model.GetEntityTypes())
        {
            if (entityType.FindPrimaryKey() is not { } key)
            {
                continue;
            }

            foreach (var index in entityType.GetIndexes().Where(x => x.Properties.SequenceEqual(key.Properties)).ToList())
            {
                entityType.RemoveIndex(index);
            }
        }
    }

    protected override void ConfigureConventions(ModelConfigurationBuilder configurationBuilder)
    {
        configurationBuilder.Properties<string>().UseCollation(DatabaseConstantValues.CollationName);

        const string NumericSetting = "numeric(18,4)";
        configurationBuilder.Properties<decimal>().HaveColumnType(NumericSetting);
        configurationBuilder.Properties<double>().HaveColumnType(NumericSetting);
        configurationBuilder.Properties<float>().HaveColumnType(NumericSetting);
        base.ConfigureConventions(configurationBuilder);
    }

    public override int SaveChanges(bool acceptAllChangesOnSuccess)
    {
        Validate();
        return base.SaveChanges(acceptAllChangesOnSuccess);
    }

    public override Task<int> SaveChangesAsync(bool acceptAllChangesOnSuccess, CancellationToken cancellationToken = default)
    {
        Validate();
        return base.SaveChangesAsync(acceptAllChangesOnSuccess, cancellationToken);
    }

    /// <summary>Debug builds refuse to save <see cref="DateTime.MinValue"/>, an unspecified-kind <see cref="DateTime"/> or <see cref="Guid.Empty"/>.</summary>
    private void Validate()
    {
        if (!ValidateData)
        {
            return;
        }

        var list = ChangeTracker.Entries().Select(x => x.Entity).Cast<IEntity>().ToList();
        EntityDebugValidator.ValidateDates(list);
        EntityDebugValidator.ValidateGuids(list);
    }
}
