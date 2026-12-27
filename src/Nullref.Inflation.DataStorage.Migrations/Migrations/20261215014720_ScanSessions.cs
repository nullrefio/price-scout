using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Nullref.Inflation.DataStorage.Migrations.Migrations
{
    /// <inheritdoc />
    public partial class ScanSessions : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<Guid>(
                name: "scan_session_id",
                table: "capture",
                type: "uuid",
                nullable: true);

            migrationBuilder.CreateTable(
                name: "scan_session",
                columns: table => new
                {
                    id = table.Column<Guid>(type: "uuid", nullable: false),
                    contributor_id = table.Column<Guid>(type: "uuid", nullable: false),
                    store_id = table.Column<Guid>(type: "uuid", nullable: false),
                    started_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    ended_at = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    created_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                    created_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    modified_by = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: true, collation: "ci_collation"),
                    modified_timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("pk_scan_session", x => x.id);
                    table.ForeignKey(
                        name: "fk_scan_session_contributor_contributor_id",
                        column: x => x.contributor_id,
                        principalTable: "contributor",
                        principalColumn: "id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "fk_scan_session_store_store_id",
                        column: x => x.store_id,
                        principalTable: "store",
                        principalColumn: "id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "ix_capture_contributor_id_observed_at",
                table: "capture",
                columns: new[] { "contributor_id", "observed_at" });

            migrationBuilder.CreateIndex(
                name: "ix_capture_scan_session_id",
                table: "capture",
                column: "scan_session_id");

            migrationBuilder.CreateIndex(
                name: "ix_scan_session_contributor_id_started_at",
                table: "scan_session",
                columns: new[] { "contributor_id", "started_at" });

            migrationBuilder.CreateIndex(
                name: "ix_scan_session_store_id",
                table: "scan_session",
                column: "store_id");

            migrationBuilder.CreateIndex(
                name: "IX_ScanSession_Id",
                table: "scan_session",
                column: "id");

            migrationBuilder.AddForeignKey(
                name: "fk_capture_scan_session_scan_session_id",
                table: "capture",
                column: "scan_session_id",
                principalTable: "scan_session",
                principalColumn: "id",
                onDelete: ReferentialAction.Restrict);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "fk_capture_scan_session_scan_session_id",
                table: "capture");

            migrationBuilder.DropTable(
                name: "scan_session");

            migrationBuilder.DropIndex(
                name: "ix_capture_contributor_id_observed_at",
                table: "capture");

            migrationBuilder.DropIndex(
                name: "ix_capture_scan_session_id",
                table: "capture");

            migrationBuilder.DropColumn(
                name: "scan_session_id",
                table: "capture");
        }
    }
}
