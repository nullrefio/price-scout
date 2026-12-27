using System;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261216190301_SystemSettings")]
public partial class SystemSettings : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.CreateTable(
            name: "system_setting",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                key = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: false, collation: "ci_collation"),
                value = table.Column<string>(type: "character varying(2000)", maxLength: 2000, nullable: false, collation: "ci_collation"),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_system_setting", x => x.id);
            });

        migrationBuilder.CreateIndex(
            name: "ix_system_setting_key",
            table: "system_setting",
            column: "key",
            unique: true);

        migrationBuilder.CreateIndex(
            name: "IX_SystemSetting_Id",
            table: "system_setting",
            column: "id");

        // Nothing is blocked by deploying this: the minimum is the level every app with levels already has.
        migrationBuilder.Sql("""
            INSERT INTO system_setting (id, key, value, created_by, created_timestamp, modified_by, modified_timestamp)
            VALUES ('6f1d3c52-2f0a-4e39-9a57-1b7f6f1a0c11', 'MinAppApiLevel', '1', 'migration', now(), 'migration', now())
            ON CONFLICT (key) DO NOTHING;
            """);
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropTable(
            name: "system_setting");
    }
}
