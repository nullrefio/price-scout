namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>A value that is changed in the database without releasing the server.</summary>
public class SystemSetting : AuditableEntityBase
{
    public static class MaxLengthValues
    {
        public const int Key = 100;
        public const int Value = 2000;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    [MaxLength(MaxLengthValues.Key)]
    public string Key { get; set; } = string.Empty;

    [Required]
    [MaxLength(MaxLengthValues.Value)]
    public string Value { get; set; } = string.Empty;
}
