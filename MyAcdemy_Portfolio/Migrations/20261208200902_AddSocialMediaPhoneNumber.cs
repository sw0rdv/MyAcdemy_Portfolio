using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace MyAcdemy_Portfolio.Migrations
{
    /// <inheritdoc />
    public partial class AddSocialMediaPhoneNumber : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "PhoneNumber",
                table: "SocialMedias",
                type: "nvarchar(30)",
                maxLength: 30,
                nullable: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "PhoneNumber",
                table: "SocialMedias");
        }
    }
}
