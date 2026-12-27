import '../l10n/l10n.dart';
import '../models/constants.dart';
import 'currency.dart';
import 'decimal.dart';
import 'gtin.dart';

/// Messages for the entry form. Each returns null when the value is fine.

String? barcodeError(String text) {
  if (text.trim().isEmpty) return null;
  return validGtin(text) == null ? l10n.entryBadBarcode : null;
}

/// For the field that names the product: a shop's own number will not do.
String? productBarcodeError(String text) {
  final error = barcodeError(text);
  if (error != null || text.trim().isEmpty) return error;
  return isProductCode(text) ? null : l10n.entryShopCode;
}

String? currencyError(String text, {required bool needed}) {
  final code = text.trim().toUpperCase();
  if (code.isEmpty) return needed ? l10n.entryRequired : null;
  return knownCurrencies.contains(code) ? null : l10n.entryUnknownCurrency;
}

String? priceError(String text, String currency, {required bool required}) {
  if (text.trim().isEmpty) {
    return required ? l10n.entryEnterPrice : null;
  }
  final code = currency.trim().toUpperCase();
  final decimals = currencyDecimals(code);
  if (parseDecimal(text, maxDecimals: decimals) != null) return null;
  return decimals == 0
      ? l10n.entryNoDecimals(code)
      : l10n.entryTooManyDecimals(decimals);
}

/// Nothing, or zero, says there is no deposit.
bool isNoDeposit(String text) =>
    RegExp(r'^\s*(0+([.,]0*)?)?\s*$').hasMatch(text);

String? depositError(String text, String currency) {
  if (isNoDeposit(text)) return null;
  final decimals = currencyDecimals(currency.trim().toUpperCase());
  return parseDecimal(text, maxDecimals: decimals) == null
      ? l10n.entryDepositAsPrinted
      : null;
}

/// Grams, millilitres and pieces get fewer decimals so that "1,000" is not
/// quietly read as one.
int quantityDecimals(UnitType? unit) => switch (unit) {
  UnitType.kilogram || UnitType.litre => 3,
  UnitType.piece => 0,
  _ => 2,
};

String? quantityError(String text, UnitType? unit, {required bool required}) {
  if (text.trim().isEmpty) {
    return required || unit != null ? l10n.entryEnterSize : null;
  }
  return parseDecimal(text, maxDecimals: quantityDecimals(unit)) == null
      ? l10n.entryDigitsOnly
      : null;
}

String? unitError(UnitType? unit, String quantity, {required bool required}) =>
    unit == null && (required || quantity.trim().isNotEmpty)
    ? l10n.entryPickUnit
    : null;

String? unitPriceError(String text) {
  if (text.trim().isEmpty) return null;
  return parseDecimal(text, maxDecimals: 4) == null
      ? l10n.entryUnitPriceAsPrinted
      : null;
}
