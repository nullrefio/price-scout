using Npgsql;

namespace Nullref.Inflation.DataStorage.Migrations;

/// <summary>
/// Creates the target database when it is missing. EF cannot: the model's default collation is created by the first migration, and EF names it in <c>CREATE DATABASE</c>, which PostgreSQL rejects.
/// </summary>
public static class DatabaseCreator
{
    private const string MaintenanceDatabase = "postgres";

    /// <returns>True when the database was created by this call.</returns>
    public static async Task<bool> EnsureExists(string connectionString)
    {
        var builder = new NpgsqlConnectionStringBuilder(connectionString);
        var database = builder.Database;
        if (string.IsNullOrWhiteSpace(database))
        {
            throw new InvalidOperationException("ConnectionStrings:Default names no database.");
        }

        builder.Database = MaintenanceDatabase;
        await using var connection = new NpgsqlConnection(builder.ConnectionString);
        await connection.OpenAsync();

        await using var exists = new NpgsqlCommand("SELECT 1 FROM pg_database WHERE datname = @name", connection);
        exists.Parameters.AddWithValue("name", database);
        if (await exists.ExecuteScalarAsync() is not null)
        {
            return false;
        }

        using var quoter = new NpgsqlCommandBuilder();
        await using var create = new NpgsqlCommand($"CREATE DATABASE {quoter.QuoteIdentifier(database)}", connection);
        await create.ExecuteNonQueryAsync();
        return true;
    }
}
