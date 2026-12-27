using System;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261214212002_StoreSource")]
public partial class StoreSource : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AddColumn<int>(
            name: "source",
            table: "store",
            type: "integer",
            nullable: false,
            defaultValue: 0);

        // Every store before this migration was added by a person in the app.
        migrationBuilder.Sql("UPDATE store SET source = 1;");

        migrationBuilder.AddColumn<string>(
            name: "source_id",
            table: "store",
            type: "character varying(100)",
            maxLength: 100,
            nullable: true,
            collation: "ci_collation");

        migrationBuilder.CreateTable(
            name: "store_source_match",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                store_id = table.Column<Guid>(type: "uuid", nullable: false),
                source = table.Column<int>(type: "integer", nullable: false),
                source_id = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: false, collation: "ci_collation"),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_store_source_match", x => x.id);
                table.ForeignKey(
                    name: "fk_store_source_match_store_store_id",
                    column: x => x.store_id,
                    principalTable: "store",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
            });

        migrationBuilder.CreateIndex(
            name: "ix_store_source_source_id",
            table: "store",
            columns: new[] { "source", "source_id" },
            unique: true,
            filter: "source_id IS NOT NULL");

        migrationBuilder.CreateIndex(
            name: "ix_store_source_match_source_source_id",
            table: "store_source_match",
            columns: new[] { "source", "source_id" },
            unique: true);

        migrationBuilder.CreateIndex(
            name: "ix_store_source_match_store_id",
            table: "store_source_match",
            column: "store_id");

        migrationBuilder.CreateIndex(
            name: "IX_StoreSourceMatch_Id",
            table: "store_source_match",
            column: "id");
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropTable(
            name: "store_source_match");

        migrationBuilder.DropIndex(
            name: "ix_store_source_source_id",
            table: "store");

        migrationBuilder.DropColumn(
            name: "source",
            table: "store");

        migrationBuilder.DropColumn(
            name: "source_id",
            table: "store");
    }
}
