namespace Nullref.Inflation.Domain.Types;

/// <summary>Database-level names shared by the data context, the migrations and any hand-written SQL.</summary>
public static class DatabaseConstantValues
{
    /// <summary>
    /// The case-insensitive, non-deterministic ICU collation (<c>en-u-ks-primary</c>) that is the database default and is applied to every string column. PostgreSQL refuses <c>LIKE</c>/<c>ILIKE</c> against it.
    /// </summary>
    public const string CollationName = "ci_collation";
}
