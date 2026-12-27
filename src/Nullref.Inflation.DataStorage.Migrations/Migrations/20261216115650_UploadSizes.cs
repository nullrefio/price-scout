using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261216115650_UploadSizes")]
public partial class UploadSizes : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AddColumn<int>(
            name: "stored_bytes",
            table: "capture",
            type: "integer",
            nullable: true);

        migrationBuilder.AddColumn<string>(
            name: "upload_mode",
            table: "capture",
            type: "character varying(16)",
            maxLength: 16,
            nullable: true,
            collation: "ci_collation");

        migrationBuilder.AddColumn<int>(
            name: "uploaded_bytes",
            table: "capture",
            type: "integer",
            nullable: true);
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropColumn(
            name: "stored_bytes",
            table: "capture");

        migrationBuilder.DropColumn(
            name: "upload_mode",
            table: "capture");

        migrationBuilder.DropColumn(
            name: "uploaded_bytes",
            table: "capture");
    }
}
