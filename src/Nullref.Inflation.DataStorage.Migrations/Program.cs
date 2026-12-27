using System.Globalization;
using Serilog;

namespace Nullref.Inflation.DataStorage.Migrations;

/// <summary>The migration runner: creates the database if it is missing and applies every pending EF migration. Deploys run it before the API starts; the API never migrates.</summary>
public class Program
{
    public static async Task<int> Main(string[] args)
    {
        CultureInfo.DefaultThreadCurrentCulture = new CultureInfo("en-US");
        Log.Logger = new LoggerConfiguration().WriteTo.Console().CreateLogger();

        try
        {
            var configuration = new ConfigurationBuilder().StandardConfig(args).Build();

            Log.Logger = new LoggerConfiguration()
                .ReadFrom.Configuration(configuration)
                .Enrich.FromLogContext()
                .CreateLogger();

            var connectionString = configuration.GetConnectionString("Default");
            if (string.IsNullOrWhiteSpace(connectionString))
            {
                Log.Fatal("ConnectionStrings:Default is not configured. Set ConnectionStrings__Default, or copy appsettings.development.example.json to appsettings.development.json for a Debug run.");
                return 1;
            }

            if (await DatabaseCreator.EnsureExists(connectionString))
            {
                Log.Information("Database created");
            }

            var options = new DbContextOptionsBuilder<MigrationContext>()
                .UseInflationNpgsql(connectionString)
                .Options;

            using (var context = new MigrationContext(new ContextStartup(null), options))
            {
                Log.Information("Applying migrations");
                await context.Database.MigrateAsync();
                Log.Information("Migrations applied");
            }

            return 0;
        }
        catch (Exception ex)
        {
            Log.Fatal(ex, "Migration runner terminated unexpectedly");
            return 1;
        }
        finally
        {
            await Log.CloseAndFlushAsync();
        }
    }
}
