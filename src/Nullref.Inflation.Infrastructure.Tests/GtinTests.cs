namespace Nullref.Inflation.Infrastructure.Tests;

public class GtinTests
{
    [Theory]
    [InlineData("6438207011873", "06438207011873")]
    [InlineData("4740489001544", "04740489001544")]
    [InlineData("0000050457403", "00000050457403")]
    [InlineData("50457403", "00000050457403")]
    [InlineData("036000291452", "00036000291452")]
    [InlineData("10614141000415", "10614141000415")]
    [InlineData(" 4 740489-001544 ", "04740489001544")]
    public void TryNormalize_AcceptedLength_PadsTo14Digits(string value, string expected)
    {
        // Act
        var result = Gtin.TryNormalize(value, out var gtin);

        // Assert
        Assert.True(result);
        Assert.Equal(expected, gtin);
    }

    [Theory]
    [InlineData(null)]
    [InlineData("")]
    [InlineData("abc")]
    [InlineData("1234567")]
    [InlineData("123456789")]
    [InlineData("12345678901")]
    [InlineData("123456789012345")]
    [InlineData("١٢٣٤٥٦٧٨")]
    public void TryNormalize_WrongDigitCount_ReturnsFalseAndEmpty(string? value)
    {
        // Act
        var result = Gtin.TryNormalize(value, out var gtin);

        // Assert
        Assert.False(result);
        Assert.Equal(string.Empty, gtin);
    }

    [Theory]
    [InlineData("6438207011873")]
    [InlineData("4740489001544")]
    [InlineData("0000050457403")]
    [InlineData("50457403")]
    [InlineData("036000291452")]
    [InlineData("10614141000415")]
    public void IsValid_CorrectCheckDigit_ReturnsTrue(string value)
    {
        // Act & Assert
        Assert.True(Gtin.IsValid(value));
    }

    [Theory]
    [InlineData("6438207011874")]
    [InlineData("4740489001545")]
    [InlineData("50457404")]
    [InlineData("4704489001544")]
    [InlineData("1234567")]
    [InlineData(null)]
    public void IsValid_WrongCheckDigitOrLength_ReturnsFalse(string? value)
    {
        // Act & Assert
        Assert.False(Gtin.IsValid(value));
    }

    [Theory]
    [InlineData("643820701187", 3)]
    [InlineData("474048900154", 4)]
    [InlineData("5045740", 3)]
    [InlineData("0000005045740", 3)]
    [InlineData("0000000", 0)]
    public void CheckDigit_Payload_ReturnsGs1Digit(string payload, int expected)
    {
        // Act & Assert
        Assert.Equal(expected, Gtin.CheckDigit(payload));
    }

    [Theory]
    [InlineData("")]
    [InlineData("12a4")]
    public void CheckDigit_NotDigits_Throws(string payload)
    {
        // Act & Assert
        Assert.Throws<ArgumentException>(() => Gtin.CheckDigit(payload));
    }

    [Theory]
    [InlineData("00000000")]
    [InlineData("00000000000000")]
    public void TryNormalize_AllZeros_IsFalse(string value)
        => Assert.False(Gtin.TryNormalize(value, out _));

    // The same cases as test/gtin_test.dart in the phone app: change both together.
    [Theory]
    [InlineData("4740489001544", true)]  // EAN-13, Estonia
    [InlineData("6438207011873", true)]  // EAN-13, Finland
    [InlineData("036000291452", true)]   // UPC-A, number system 0
    [InlineData("50457403", true)]       // EAN-8
    [InlineData("9780306406157", true)]  // ISBN
    [InlineData("04740489001544", true)] // the 14-digit form of the first
    [InlineData("4740489001545", false)] // wrong check digit
    [InlineData("2012345678903", false)] // in-store, prefix 20
    [InlineData("212345678992", false)]  // UPC-A number system 2
    [InlineData("412345678903", false)]  // UPC-A number system 4
    [InlineData("512345678900", false)]  // coupon
    [InlineData("9900000000004", false)] // coupon
    [InlineData("20000004", false)]      // EAN-8 in-store
    [InlineData("0000050457403", false)] // a shop's own number written long
    [InlineData("000050457403", false)]  // the same as a scanner may report it
    [InlineData("123", false)]
    [InlineData(null, false)]
    public void A_product_code_is_a_GTIN_outside_the_own_use_ranges(string? code, bool expected)
        => Assert.Equal(expected, Gtin.IsProductCode(code));

    // The refused examples must be refused for their range, not for a slip in the digits.
    [Theory]
    [InlineData("2012345678903")]
    [InlineData("212345678992")]
    [InlineData("412345678903")]
    [InlineData("512345678900")]
    [InlineData("9900000000004")]
    [InlineData("20000004")]
    [InlineData("0000050457403")]
    public void The_refused_examples_have_good_check_digits(string code) => Assert.True(Gtin.IsValid(code));
}
