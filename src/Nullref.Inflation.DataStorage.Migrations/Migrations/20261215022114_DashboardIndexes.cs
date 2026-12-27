using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations;

/// <summary>The indexes behind the admin dashboard's periods. <c>ix_capture_status</c> is replaced by one that also holds the age.</summary>
[DbContext(typeof(MigrationContext))]
[Migration("20261215022114_DashboardIndexes")]
public partial class DashboardIndexes : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropIndex(
            name: "ix_capture_status",
            table: "capture");

        migrationBuilder.CreateIndex(
            name: "ix_scan_session_started_at",
            table: "scan_session",
            column: "started_at")
            .Annotation("Npgsql:IndexInclude", new[] { "store_id", "contributor_id", "ended_at" });

        migrationBuilder.CreateIndex(
            name: "ix_price_observation_observed_at",
            table: "price_observation",
            column: "observed_at")
            .Annotation("Npgsql:IndexInclude", new[] { "store_id", "contributor_id", "currency_code", "price_type" });

        migrationBuilder.CreateIndex(
            name: "ix_capture_created_timestamp",
            table: "capture",
            column: "created_timestamp")
            .Annotation("Npgsql:IndexInclude", new[] { "status", "contributor_id" });

        migrationBuilder.CreateIndex(
            name: "ix_capture_status_created_timestamp",
            table: "capture",
            columns: new[] { "status", "created_timestamp" });
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropIndex(
            name: "ix_scan_session_started_at",
            table: "scan_session");

        migrationBuilder.DropIndex(
            name: "ix_price_observation_observed_at",
            table: "price_observation");

        migrationBuilder.DropIndex(
            name: "ix_capture_created_timestamp",
            table: "capture");

        migrationBuilder.DropIndex(
            name: "ix_capture_status_created_timestamp",
            table: "capture");

        migrationBuilder.CreateIndex(
            name: "ix_capture_status",
            table: "capture",
            column: "status");
    }
}
