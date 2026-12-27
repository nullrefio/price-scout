using System;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261214205528_ShelfCodeCatalog")]
public partial class ShelfCodeCatalog : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AddColumn<string>(
            name: "product_barcode",
            table: "capture",
            type: "character varying(64)",
            maxLength: 64,
            nullable: true,
            collation: "ci_collation");

        migrationBuilder.CreateTable(
            name: "shelf_code",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                code = table.Column<string>(type: "character varying(64)", maxLength: 64, nullable: false, collation: "ci_collation"),
                scope_key = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: false, collation: "ci_collation"),
                product_id = table.Column<Guid>(type: "uuid", nullable: false),
                country_code = table.Column<string>(type: "character varying(2)", maxLength: 2, nullable: false, collation: "ci_collation"),
                chain = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true, collation: "ci_collation"),
                store_id = table.Column<Guid>(type: "uuid", nullable: true),
                confirmation_count = table.Column<int>(type: "integer", nullable: false),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_shelf_code", x => x.id);
                table.ForeignKey(
                    name: "fk_shelf_code_product_product_id",
                    column: x => x.product_id,
                    principalTable: "product",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
                table.ForeignKey(
                    name: "fk_shelf_code_store_store_id",
                    column: x => x.store_id,
                    principalTable: "store",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
            });

        migrationBuilder.CreateIndex(
            name: "ix_product_modified_timestamp_id",
            table: "product",
            columns: new[] { "modified_timestamp", "id" });

        migrationBuilder.CreateIndex(
            name: "ix_shelf_code_modified_timestamp_id",
            table: "shelf_code",
            columns: new[] { "modified_timestamp", "id" });

        migrationBuilder.CreateIndex(
            name: "ix_shelf_code_product_id",
            table: "shelf_code",
            column: "product_id");

        migrationBuilder.CreateIndex(
            name: "ix_shelf_code_scope_key_code",
            table: "shelf_code",
            columns: new[] { "scope_key", "code" },
            unique: true);

        migrationBuilder.CreateIndex(
            name: "ix_shelf_code_store_id",
            table: "shelf_code",
            column: "store_id");

        migrationBuilder.CreateIndex(
            name: "IX_ShelfCode_Id",
            table: "shelf_code",
            column: "id");
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropTable(
            name: "shelf_code");

        migrationBuilder.DropIndex(
            name: "ix_product_modified_timestamp_id",
            table: "product");

        migrationBuilder.DropColumn(
            name: "product_barcode",
            table: "capture");
    }
}
