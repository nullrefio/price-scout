using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <summary>Drops the indexes that repeated each primary key, and adds two partial indexes for the admin dashboard's counts.</summary>
[DbContext(typeof(MigrationContext))]
[Migration("20261216212814_IndexReview")]
public partial class IndexReview : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropIndex(
            name: "IX_TagBarcodeEvidence_Id",
            table: "tag_barcode_evidence");

        migrationBuilder.DropIndex(
            name: "IX_SystemSetting_Id",
            table: "system_setting");

        migrationBuilder.DropIndex(
            name: "IX_StoreSourceMatch_Id",
            table: "store_source_match");

        migrationBuilder.DropIndex(
            name: "IX_Store_Id",
            table: "store");

        migrationBuilder.DropIndex(
            name: "IX_ShelfCode_Id",
            table: "shelf_code");

        migrationBuilder.DropIndex(
            name: "IX_ScanSession_Id",
            table: "scan_session");

        migrationBuilder.DropIndex(
            name: "IX_Product_Id",
            table: "product");

        migrationBuilder.DropIndex(
            name: "IX_PriceObservation_Id",
            table: "price_observation");

        migrationBuilder.DropIndex(
            name: "IX_Contributor_Id",
            table: "contributor");

        migrationBuilder.DropIndex(
            name: "IX_Capture_Id",
            table: "capture");

        migrationBuilder.CreateIndex(
            name: "ix_store_created_timestamp",
            table: "store",
            column: "created_timestamp",
            filter: "source = 1");

        migrationBuilder.CreateIndex(
            name: "ix_capture_created_timestamp_with_photo",
            table: "capture",
            column: "created_timestamp",
            filter: "photo_path IS NOT NULL");
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropIndex(
            name: "ix_store_created_timestamp",
            table: "store");

        migrationBuilder.DropIndex(
            name: "ix_capture_created_timestamp_with_photo",
            table: "capture");

        migrationBuilder.CreateIndex(
            name: "IX_TagBarcodeEvidence_Id",
            table: "tag_barcode_evidence",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_SystemSetting_Id",
            table: "system_setting",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_StoreSourceMatch_Id",
            table: "store_source_match",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_Store_Id",
            table: "store",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_ShelfCode_Id",
            table: "shelf_code",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_ScanSession_Id",
            table: "scan_session",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_Product_Id",
            table: "product",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_PriceObservation_Id",
            table: "price_observation",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_Contributor_Id",
            table: "contributor",
            column: "id");

        migrationBuilder.CreateIndex(
            name: "IX_Capture_Id",
            table: "capture",
            column: "id");
    }
}
