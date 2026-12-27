using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations
{
    /// <inheritdoc />
    public partial class ProductEnglishName : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<bool>(
                name: "name_en_is_machine",
                table: "product",
                type: "boolean",
                nullable: false,
                defaultValue: false);

            migrationBuilder.AddColumn<string>(
                name: "name_language",
                table: "product",
                type: "character varying(2)",
                maxLength: 2,
                nullable: true,
                collation: "ci_collation");

            migrationBuilder.AddColumn<string>(
                name: "name_en",
                table: "capture",
                type: "character varying(200)",
                maxLength: 200,
                nullable: true,
                collation: "ci_collation");

            // Every English name so far came from the label reader.
            migrationBuilder.Sql("UPDATE product SET name_en_is_machine = true WHERE name_en IS NOT NULL;");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "name_en_is_machine",
                table: "product");

            migrationBuilder.DropColumn(
                name: "name_language",
                table: "product");

            migrationBuilder.DropColumn(
                name: "name_en",
                table: "capture");
        }
    }
}
