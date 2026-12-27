using Microsoft.EntityFrameworkCore.Design;

namespace Nullref.Inflation.DataStorage.Migrations;

/// <summary>
/// Used by <c>dotnet ef</c>. The connection string is the <c>POSTGRES_CONNECTION_STRING</c> environment variable, else <c>ConnectionStrings:Default</c> from this project's settings.
/// </summary>
public class DesignTimeDbContextFactory : IDesignTimeDbContextFactory<MigrationContext>
{
    public MigrationContext CreateDbContext(string[] args)
    {
        var basePath = Path.GetDirectoryName(typeof(DesignTimeDbContextFactory).Assembly.Location)!;
        var connectionString = Environment.GetEnvironmentVariable("POSTGRES_CONNECTION_STRING")
            ?? new ConfigurationBuilder().StandardConfig(basePath, args).Build().GetConnectionString("Default");
        if (string.IsNullOrWhiteSpace(connectionString))
        {
            throw new InvalidOperationException("ConnectionStrings:Default is not configured. Copy appsettings.development.example.json to appsettings.development.json.");
        }

        var options = new DbContextOptionsBuilder<MigrationContext>()
            .UseInflationNpgsql(connectionString)
            .Options;

        return new MigrationContext(new ContextStartup(null), options);
    }
}
