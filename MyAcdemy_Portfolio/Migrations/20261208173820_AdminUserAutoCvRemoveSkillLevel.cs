using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace MyAcdemy_Portfolio.Migrations
{
    /// <inheritdoc />
    public partial class AdminUserAutoCvRemoveSkillLevel : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Percentage",
                table: "Skills");

            migrationBuilder.DropColumn(
                name: "CvFilePath",
                table: "Settings");

            migrationBuilder.DropColumn(
                name: "CvUpdatedDate",
                table: "Settings");

            migrationBuilder.CreateTable(
                name: "AdminUsers",
                columns: table => new
                {
                    AdminUserID = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    Username = table.Column<string>(type: "nvarchar(50)", maxLength: 50, nullable: false),
                    PasswordHash = table.Column<string>(type: "nvarchar(500)", maxLength: 500, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AdminUsers", x => x.AdminUserID);
                });

            migrationBuilder.CreateIndex(
                name: "IX_AdminUsers_Username",
                table: "AdminUsers",
                column: "Username",
                unique: true);

            // Varsayılan yönetici hesabı. Şifre düz metin olarak değil, ASP.NET Core Identity
            // PasswordHasher (PBKDF2-SHA512, 100.000 iterasyon) hash'i olarak saklanır.
            // Şifre panelde "Şifre Değiştir" sayfasından değiştirilebilir.
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM AdminUsers)
INSERT INTO AdminUsers (Username, PasswordHash) VALUES
(N'ozgur1', N'AQAAAAIAAYagAAAAEPG9XGij7c/szul3Y6bMYzH/1Pu+cRG7TIiV4/ytvHAZXDjiNUPq29tIXTR7Jr1WNw==');
");

            // GitHub projelerinden (good-swipe-platform) gelen yetenekler; yoksa eklenir.
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Skills WHERE SkillName = N'Go (gRPC)')
    INSERT INTO Skills (SkillName, SkillCategory, IsActive) VALUES (N'Go (gRPC)', N'Backend Development', 1);
IF NOT EXISTS (SELECT 1 FROM Skills WHERE SkillName = N'Redis / DynamoDB')
    INSERT INTO Skills (SkillName, SkillCategory, IsActive) VALUES (N'Redis / DynamoDB', N'Database Technologies', 1);
IF NOT EXISTS (SELECT 1 FROM Skills WHERE SkillName = N'Docker')
    INSERT INTO Skills (SkillName, SkillCategory, IsActive) VALUES (N'Docker', N'Tools & Practices', 1);

UPDATE Projects
SET ProjectDescription = N'Şu an incelediğiniz site. ASP.NET Core MVC, EF Core (Code First) ve SQL Server ile geliştirildi; tüm içerik şifre korumalı /Admin panelinden yönetilir. Kategoriye göre filtrelenen proje vitrini, sitedeki bilgilerden otomatik oluşturulan PDF CV, sosyal medya yönetimi, okundu/okunmadı takipli iletişim mesajları ve istatistik dashboard''u içerir.'
WHERE GithubUrl = N'https://github.com/sw0rdv/MyAcdemy_Portfolio' AND ProjectDescription LIKE N'%CV yükleme/indirme%';
");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "AdminUsers");

            migrationBuilder.AddColumn<int>(
                name: "Percentage",
                table: "Skills",
                type: "int",
                nullable: false,
                defaultValue: 0);

            migrationBuilder.AddColumn<string>(
                name: "CvFilePath",
                table: "Settings",
                type: "nvarchar(max)",
                nullable: true);

            migrationBuilder.AddColumn<DateTime>(
                name: "CvUpdatedDate",
                table: "Settings",
                type: "datetime2",
                nullable: true);
        }
    }
}
