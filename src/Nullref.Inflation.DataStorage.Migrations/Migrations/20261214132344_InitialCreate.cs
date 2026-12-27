using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261214132344_InitialCreate")]
public partial class InitialCreate : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AlterDatabase()
            .Annotation("Npgsql:CollationDefinition:ci_collation", "en-u-ks-primary,en-u-ks-primary,icu,False");

        migrationBuilder.CreateTable(
            name: "contributor",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                secret_hash = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: false, collation: "ci_collation"),
                is_blocked = table.Column<bool>(type: "boolean", nullable: false),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_contributor", x => x.id);
            });

        migrationBuilder.CreateTable(
            name: "product",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                gtin = table.Column<string>(type: "character varying(14)", maxLength: 14, nullable: false, collation: "ci_collation"),
                brand = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true, collation: "ci_collation"),
                name_raw = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: false, collation: "ci_collation"),
                name_en = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true, collation: "ci_collation"),
                quantity = table.Column<decimal>(type: "numeric(18,4)", nullable: false),
                unit = table.Column<int>(type: "integer", nullable: false),
                grade = table.Column<string>(type: "character varying(20)", maxLength: 20, nullable: true, collation: "ci_collation"),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_product", x => x.id);
            });

        migrationBuilder.CreateTable(
            name: "store",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                name = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: false, collation: "ci_collation"),
                chain = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true, collation: "ci_collation"),
                latitude = table.Column<double>(type: "numeric(18,4)", nullable: false),
                longitude = table.Column<double>(type: "numeric(18,4)", nullable: false),
                country_code = table.Column<string>(type: "character varying(2)", maxLength: 2, nullable: false, collation: "ci_collation"),
                state = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true, collation: "ci_collation"),
                region = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true, collation: "ci_collation"),
                city = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: false, collation: "ci_collation"),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_store", x => x.id);
            });

        migrationBuilder.CreateTable(
            name: "capture",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                contributor_id = table.Column<Guid>(type: "uuid", nullable: false),
                client_capture_id = table.Column<Guid>(type: "uuid", nullable: false),
                store_id = table.Column<Guid>(type: "uuid", nullable: false),
                observed_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                utc_offset_minutes = table.Column<int>(type: "integer", nullable: false),
                status = table.Column<int>(type: "integer", nullable: false),
                photo_path = table.Column<string>(type: "character varying(500)", maxLength: 500, nullable: true, collation: "ci_collation"),
                scanned_barcode = table.Column<string>(type: "character varying(64)", maxLength: 64, nullable: true, collation: "ci_collation"),
                price = table.Column<decimal>(type: "numeric(18,4)", nullable: true),
                currency_code = table.Column<string>(type: "character varying(3)", maxLength: 3, nullable: true, collation: "ci_collation"),
                price_type = table.Column<int>(type: "integer", nullable: true),
                name_raw = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true, collation: "ci_collation"),
                brand = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true, collation: "ci_collation"),
                quantity = table.Column<decimal>(type: "numeric(18,4)", nullable: true),
                unit = table.Column<int>(type: "integer", nullable: true),
                unit_price_label = table.Column<decimal>(type: "numeric(18,4)", nullable: true),
                extraction = table.Column<string>(type: "jsonb", nullable: true),
                review_reasons = table.Column<List<string>>(type: "text[]", nullable: false),
                processed_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: true),
                attempts = table.Column<int>(type: "integer", nullable: false),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_capture", x => x.id);
                table.ForeignKey(
                    name: "fk_capture_contributor_contributor_id",
                    column: x => x.contributor_id,
                    principalTable: "contributor",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
                table.ForeignKey(
                    name: "fk_capture_store_store_id",
                    column: x => x.store_id,
                    principalTable: "store",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
            });

        migrationBuilder.CreateTable(
            name: "price_observation",
            columns: table => new
            {
                id = table.Column<Guid>(type: "uuid", nullable: false),
                capture_id = table.Column<Guid>(type: "uuid", nullable: false),
                product_id = table.Column<Guid>(type: "uuid", nullable: false),
                store_id = table.Column<Guid>(type: "uuid", nullable: false),
                contributor_id = table.Column<Guid>(type: "uuid", nullable: false),
                observed_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                price = table.Column<decimal>(type: "numeric(18,4)", nullable: false),
                currency_code = table.Column<string>(type: "character varying(3)", maxLength: 3, nullable: false, collation: "ci_collation"),
                price_type = table.Column<int>(type: "integer", nullable: false),
                quantity = table.Column<decimal>(type: "numeric(18,4)", nullable: false),
                unit = table.Column<int>(type: "integer", nullable: false),
                unit_price_label = table.Column<decimal>(type: "numeric(18,4)", nullable: true),
                created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
            },
            constraints: table =>
            {
                table.PrimaryKey("pk_price_observation", x => x.id);
                table.ForeignKey(
                    name: "fk_price_observation_capture_capture_id",
                    column: x => x.capture_id,
                    principalTable: "capture",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
                table.ForeignKey(
                    name: "fk_price_observation_contributor_contributor_id",
                    column: x => x.contributor_id,
                    principalTable: "contributor",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
                table.ForeignKey(
                    name: "fk_price_observation_product_product_id",
                    column: x => x.product_id,
                    principalTable: "product",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
                table.ForeignKey(
                    name: "fk_price_observation_store_store_id",
                    column: x => x.store_id,
                    principalTable: "store",
                    principalColumn: "id",
                    onDelete: ReferentialAction.Restrict);
            });

        migrationBuilder.CreateIndex(
            name: "ix_capture_contributor_id_client_capture_id",
            table: "capture",
            columns: new[] { "contributor_id", "client_capture_id" },
            unique: true);

        migrationBuilder.CreateIndex(
            name: "IX_Capture_Id",
            table: "capture",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "ix_capture_status",
            table: "capture",
            column: "status");

        migrationBuilder.CreateIndex(
            name: "ix_capture_store_id",
            table: "capture",
            column: "store_id");

        migrationBuilder.CreateIndex(
            name: "IX_Contributor_Id",
            table: "contributor",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "ix_price_observation_capture_id",
            table: "price_observation",
            column: "capture_id",
            unique: true);

        migrationBuilder.CreateIndex(
            name: "ix_price_observation_contributor_id",
            table: "price_observation",
            column: "contributor_id");

        migrationBuilder.CreateIndex(
            name: "ix_price_observation_product_id",
            table: "price_observation",
            column: "product_id");

        migrationBuilder.CreateIndex(
            name: "ix_price_observation_store_id",
            table: "price_observation",
            column: "store_id");

        migrationBuilder.CreateIndex(
            name: "IX_PriceObservation_Id",
            table: "price_observation",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "ix_product_gtin",
            table: "product",
            column: "gtin",
            unique: true);

        migrationBuilder.CreateIndex(
            name: "IX_Product_Id",
            table: "product",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_Store_Id",
            table: "store",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "ix_store_latitude_longitude",
            table: "store",
            columns: new[] { "latitude", "longitude" });
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropTable(
            name: "price_observation");

        migrationBuilder.DropTable(
            name: "capture");

        migrationBuilder.DropTable(
            name: "product");

        migrationBuilder.DropTable(
            name: "contributor");

        migrationBuilder.DropTable(
            name: "store");
    }
}
