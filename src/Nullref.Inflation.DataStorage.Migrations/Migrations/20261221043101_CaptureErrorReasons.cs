using System.Collections.Generic;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <inheritdoc />
[DbContext(typeof(MigrationContext))]
[Migration("20261221043101_CaptureErrorReasons")]
public partial class CaptureErrorReasons : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        // The default fills the rows that exist: a capture made before this never failed as far as this column says.
        migrationBuilder.AddColumn<List<string>>(
            name: "error_reasons",
            table: "capture",
            type: "text[]",
            nullable: false,
            defaultValueSql: "ARRAY[]::text[]");
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropColumn(
            name: "error_reasons",
            table: "capture");
    }
}
