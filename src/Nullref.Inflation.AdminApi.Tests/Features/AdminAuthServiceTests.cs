using System.IdentityModel.Tokens.Jwt;
using Nullref.Inflation.AdminServices.Features.AdminAuth.Models;
using Nullref.Inflation.AdminServices.Features.AdminAuth.Services;

namespace Nullref.Inflation.AdminApi.Tests.Features;

public class AdminAuthServiceTests : TestBase
{
    private const string Password = "test-admin-password";

    private AdminAuthService Sut(string configured = Password) => new(
        NullLoggerFactory.Instance,
        new JwtSettings { Issuer = "issuer", Audience = "admin-app", SigningKey = new string('k', 48) },
        new AdminSettings { Password = configured, TokenHours = 2 },
        Dates);

    [Fact]
    public async Task CreateToken_CorrectPassword_ReturnsAnAdminAudienceToken()
    {
        var result = await Sut().CreateToken(new AdminSignInModel { Password = Password });

        var token = new JwtSecurityTokenHandler().ReadJwtToken(result.Token);
        Assert.Equal("admin-app", Assert.Single(token.Audiences));
        Assert.Equal(Dates.CurrentDate.AddHours(2), result.ExpiresAt.ToDateTimeUnspecified());
    }

    [Theory]
    [InlineData(Password, "test-admin-passwore")]
    [InlineData(Password, "test")]
    [InlineData("", "anything-at-all-here")]
    [InlineData("short", "short")]
    public async Task CreateToken_WrongOrUnconfiguredPassword_Refuses(string configured, string typed)
    {
        await Assert.ThrowsAsync<UnauthorizedException>(() => Sut(configured).CreateToken(new AdminSignInModel { Password = typed }));
    }

    [Fact]
    public async Task CreateToken_EmptyPassword_FailsValidation()
    {
        await Assert.ThrowsAsync<RequestValidationException>(() => Sut().CreateToken(new AdminSignInModel()));
    }
}
