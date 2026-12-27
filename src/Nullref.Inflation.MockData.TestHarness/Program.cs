using Microsoft.EntityFrameworkCore;
using Npgsql;
using Nullref.EFCore.Extensions;
using Nullref.Inflation.DataStorage;
using Nullref.Inflation.MockData;
using Nullref.Inflation.MockData.TestHarness;

// seed (default) | remove | freeze-stores <file>. An optional --connection "..." replaces the local default.
var command = args.Length > 0 && !args[0].StartsWith('-') ? args[0] : "seed";
var option = Array.IndexOf(args, "--connection");
var connectionString = option >= 0 && option + 1 < args.Length ? args[option + 1] : "Host=localhost;Database=inflation;Username=postgres";

var target = new NpgsqlConnectionStringBuilder(connectionString);
if (target.Host is not ("localhost" or "127.0.0.1" or "::1"))
{
    Console.Error.WriteLine($"Refused: mock data goes into a database on this computer only, not '{target.Host}'.");
    return 1;
}

var options = new DbContextOptionsBuilder<DataContext>().UseInflationNpgsql(connectionString).Options;
using var context = new DataContext(new ContextStartup(null), options);
context.Database.SetCommandTimeout(TimeSpan.FromMinutes(10));
Console.WriteLine($"Database {target.Database} on {target.Host}");

switch (command)
{
    case "seed":
        var result = await MockDataSeeder.Seed(context, MockStores.Load(), DateTime.UtcNow, Console.WriteLine);
        Console.WriteLine(result);
        return 0;
    case "remove":
        await MockDataSeeder.Remove(context, MockStores.Load(), Console.WriteLine);
        Console.WriteLine("Mock data removed.");
        return 0;
    case "freeze-stores" when args.Length > 1:
        await StoreFreezer.Freeze(context, args[1]);
        return 0;
    default:
        Console.Error.WriteLine("Commands: seed, remove, freeze-stores <file>");
        return 1;
}
