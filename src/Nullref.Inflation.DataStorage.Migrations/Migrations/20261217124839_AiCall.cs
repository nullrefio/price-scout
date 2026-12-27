using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261217124839_AiCall")]
public partial class AiCall : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.CreateTable(
            name: "ai_call",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                started_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                duration_ms = table.Column<int>(type: "integer", nullable: false),
                operation = table.Column<int>(type: "integer", nullable: false),
                outcome = table.Column<int>(type: "integer", nullable: false),
                provider = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false, collation: "ci_collation"),
                model = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: false, collation: "ci_collation"),
                upstream_provider = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                response_id = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true, collation: "ci_collation"),
                http_status = table.Column<int>(type: "integer", nullable: true),
                finish_reason = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                error_type = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true, collation: "ci_collation"),
                input_tokens = table.Column<int>(type: "integer", nullable: true),
                output_tokens = table.Column<int>(type: "integer", nullable: true),
                reasoning_tokens = table.Column<int>(type: "integer", nullable: true),
                cache_read_tokens = table.Column<int>(type: "integer", nullable: true),
                cache_write_tokens = table.Column<int>(type: "integer", nullable: true),
                cost_usd = table.Column<decimal>(type: "numeric(18,10)", nullable: true),
                raw_usage = table.Column<string>(type: "character varying(4000)", maxLength: 4000, nullable: true, collation: "ci_collation"),
                max_tokens = table.Column<int>(type: "integer", nullable: false),
                image_bytes = table.Column<int>(type: "integer", nullable: false),
                image_width = table.Column<int>(type: "integer", nullable: true),
                image_height = table.Column<int>(type: "integer", nullable: true),
                contributor_id = table.Column<Guid>(type: "uuid", nullable: true),
                capture_id = table.Column<Guid>(type: "uuid", nullable: true),
                client_request_id = table.Column<Guid>(type: "uuid", nullable: true),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_ai_call", x => x.id);
            });

        migrationBuilder.CreateIndex(
            name: "ix_ai_call_capture_id",
            table: "ai_call",
            column: "capture_id");

        migrationBuilder.CreateIndex(
            name: "ix_ai_call_started_at",
            table: "ai_call",
            column: "started_at");
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropTable(
            name: "ai_call");
    }
}
