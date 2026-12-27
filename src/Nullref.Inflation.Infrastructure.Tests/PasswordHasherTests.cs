namespace Nullref.Inflation.Infrastructure.Tests;

public class PasswordHasherTests
{
    [Fact]
    public void Hash_ThenVerify_WithSamePassword_ReturnsTrue()
    {
        // Arrange
        var hash = PasswordHasher.Hash("correct horse 1");

        // Act & Assert
        Assert.True(PasswordHasher.Verify("correct horse 1", hash));
    }

    [Theory]
    [InlineData("correct horse 2")]
    [InlineData("Correct horse 1")]
    [InlineData("correct horse 1 ")]
    public void Verify_WithDifferentPassword_ReturnsFalse(string attempt)
    {
        // Arrange
        var hash = PasswordHasher.Hash("correct horse 1");

        // Act & Assert
        Assert.False(PasswordHasher.Verify(attempt, hash));
    }

    [Fact]
    public void Hash_SamePasswordTwice_ProducesDifferentSaltedHashes()
    {
        // Act
        var first = PasswordHasher.Hash("same-password-1");
        var second = PasswordHasher.Hash("same-password-1");

        // Assert
        Assert.NotEqual(first, second);
        Assert.True(PasswordHasher.Verify("same-password-1", first));
        Assert.True(PasswordHasher.Verify("same-password-1", second));
    }

    [Fact]
    public void Hash_ProducesIterationsSaltAndHashParts()
    {
        // Act
        var parts = PasswordHasher.Hash("format-check-1").Split('.');

        // Assert
        Assert.Equal(3, parts.Length);
        Assert.True(int.Parse(parts[0]) >= 100_000, "PBKDF2 iterations should stay at a modern work factor.");
        Assert.Equal(16, Convert.FromBase64String(parts[1]).Length);
        Assert.Equal(32, Convert.FromBase64String(parts[2]).Length);
    }

    [Theory]
    [InlineData(null)]
    [InlineData("")]
    public void Hash_EmptyPassword_Throws(string? password)
    {
        // Act & Assert
        Assert.Throws<ArgumentNullException>(() => PasswordHasher.Hash(password!));
    }

    [Theory]
    [InlineData("")]
    [InlineData("not-a-hash")]
    [InlineData("abc.c2FsdA==.aGFzaA==")]
    [InlineData("1000.***.aGFzaA==")]
    [InlineData("1000.c2FsdA==.***")]
    [InlineData("1000.c2FsdA==")]
    public void Verify_MalformedStoredHash_ReturnsFalseWithoutThrowing(string storedHash)
    {
        // Act & Assert
        Assert.False(PasswordHasher.Verify("anything-1", storedHash));
    }

    [Fact]
    public void Verify_EmptyPassword_ReturnsFalse()
    {
        // Arrange
        var hash = PasswordHasher.Hash("real-password-1");

        // Act & Assert
        Assert.False(PasswordHasher.Verify(string.Empty, hash));
    }

    [Fact]
    public void Verify_HonoursTheIterationCountStoredInTheHash()
    {
        // Arrange — a hash minted at a lower work factor (as an older row might carry) must still verify
        var salt = new byte[16];
        Random.Shared.NextBytes(salt);
        var key = System.Security.Cryptography.Rfc2898DeriveBytes.Pbkdf2(
            "legacy-password-1", salt, 1_000, System.Security.Cryptography.HashAlgorithmName.SHA256, 32);
        var stored = $"1000.{Convert.ToBase64String(salt)}.{Convert.ToBase64String(key)}";

        // Act & Assert
        Assert.True(PasswordHasher.Verify("legacy-password-1", stored));
        Assert.False(PasswordHasher.Verify("legacy-password-2", stored));
    }
}
