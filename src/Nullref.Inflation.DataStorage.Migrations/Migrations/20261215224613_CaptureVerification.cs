using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations
{
    /// <inheritdoc />
    public partial class CaptureVerification : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<Guid>(
                name: "matched_product_id",
                table: "capture",
                type: "uuid",
                nullable: true);

            migrationBuilder.CreateIndex(
                name: "ix_capture_matched_product_id",
                table: "capture",
                column: "matched_product_id");

            migrationBuilder.AddForeignKey(
                name: "fk_capture_product_matched_product_id",
                table: "capture",
                column: "matched_product_id",
                principalTable: "product",
                principalColumn: "id",
                onDelete: ReferentialAction.Restrict);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "fk_capture_product_matched_product_id",
                table: "capture");

            migrationBuilder.DropIndex(
                name: "ix_capture_matched_product_id",
                table: "capture");

            migrationBuilder.DropColumn(
                name: "matched_product_id",
                table: "capture");
        }
    }
}
