using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations
{
    /// <inheritdoc />
    public partial class TagBarcodeEvidence : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<bool>(
                name: "barcodes_differed",
                table: "capture",
                type: "boolean",
                nullable: false,
                defaultValue: false);

            migrationBuilder.AddColumn<string>(
                name: "detected_barcodes",
                table: "capture",
                type: "jsonb",
                nullable: true);

            migrationBuilder.CreateTable(
                name: "tag_barcode_evidence",
                columns: table => new
                {
                    id = table.Column<Guid>(type: "uuid", nullable: false),
                    scope_key = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: false, collation: "ci_collation"),
                    chain = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true, collation: "ci_collation"),
                    country_code = table.Column<string>(type: "character varying(2)", maxLength: 2, nullable: false, collation: "ci_collation"),
                    matches = table.Column<int>(type: "integer", nullable: false),
                    mismatches = table.Column<int>(type: "integer", nullable: false),
                    contributor_ids = table.Column<List<Guid>>(type: "uuid[]", nullable: false),
                    contributors = table.Column<int>(type: "integer", nullable: false),
                    last_evidence_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    trusted_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: true),
                    created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                    created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                    modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("pk_tag_barcode_evidence", x => x.id);
                });

            migrationBuilder.CreateIndex(
                name: "ix_tag_barcode_evidence_scope_key",
                table: "tag_barcode_evidence",
                column: "scope_key",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_TagBarcodeEvidence_Id",
                table: "tag_barcode_evidence",
                column: "id");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "tag_barcode_evidence");

            migrationBuilder.DropColumn(
                name: "barcodes_differed",
                table: "capture");

            migrationBuilder.DropColumn(
                name: "detected_barcodes",
                table: "capture");
        }
    }
}
