using System;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261219151819_SupportMessage")]
public partial class SupportMessage : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.CreateTable(
            name: "support_message",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                contributor_id = table.Column<Guid>(type: "uuid", nullable: false),
                direction = table.Column<int>(type: "integer", nullable: false),
                body = table.Column<string>(type: "character varying(2000)", maxLength: 2000, nullable: false, collation: "ci_collation"),
                read_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: true),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_support_message", x => x.id);
                table.ForeignKey(
                    name: "fk_support_message_contributor_contributor_id",
                    column: x => x.contributor_id,
                    principalTable: "contributor",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
            });

        migrationBuilder.CreateIndex(
            name: "ix_support_message_contributor_id_created_timestamp",
            table: "support_message",
            columns: new[] { "contributor_id", "created_timestamp" });

        migrationBuilder.CreateIndex(
            name: "ix_support_message_direction_read_at",
            table: "support_message",
            columns: new[] { "direction", "read_at" });
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropTable(
            name: "support_message");
    }
}
