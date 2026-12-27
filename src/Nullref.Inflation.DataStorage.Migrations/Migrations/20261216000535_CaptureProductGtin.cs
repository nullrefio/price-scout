using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations
{
    /// <inheritdoc />
    public partial class CaptureProductGtin : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "product_gtin",
                table: "capture",
                type: "character varying(14)",
                maxLength: 14,
                nullable: true,
                collation: "ci_collation");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "product_gtin",
                table: "capture");
        }
    }
}
