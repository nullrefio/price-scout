using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261217143514_StoreAddress")]
public partial class StoreAddress : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AddColumn<string>(
            name: "address",
            table: "store",
            type: "character varying(200)",
            maxLength: 200,
            nullable: true,
            collation: "ci_collation");

        migrationBuilder.AddColumn<string>(
            name: "postal_code",
            table: "store",
            type: "character varying(20)",
            maxLength: 20,
            nullable: true,
            collation: "ci_collation");
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropColumn(
            name: "address",
            table: "store");

        migrationBuilder.DropColumn(
            name: "postal_code",
            table: "store");
    }
}
