using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261217104711_CodeBridge")]
public partial class CodeBridge : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.CreateTable(
            name: "code_bridge",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                scope_key = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: false, collation: "ci_collation"),
                code = table.Column<string>(type: "character varying(20)", maxLength: 20, nullable: false, collation: "ci_collation"),
                gtin = table.Column<string>(type: "character varying(14)", maxLength: 14, nullable: true, collation: "ci_collation"),
                source = table.Column<int>(type: "integer", nullable: false),
                evidence = table.Column<string>(type: "character varying(300)", maxLength: 300, nullable: true, collation: "ci_collation"),
                fetched_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_code_bridge", x => x.id);
            });

        migrationBuilder.CreateIndex(
            name: "ix_code_bridge_modified_timestamp_id",
            table: "code_bridge",
            columns: new[] { "modified_timestamp", "id" });

        migrationBuilder.CreateIndex(
            name: "ix_code_bridge_scope_key_code",
            table: "code_bridge",
            columns: new[] { "scope_key", "code" },
            unique: true);
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropTable(
            name: "code_bridge");
    }
}
