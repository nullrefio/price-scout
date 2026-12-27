/// Which numbers on a shelf tag are worth looking up. The server applies the
/// same rule (`CodeLookupSettings.Normalize`).
library;

/// At most this many from one photo, so a shelf of tags cannot send the phone
/// to the shop's site over and over.
const int maxCodesPerPhoto = 3;

final RegExp _itemNumber = RegExp(r'^[0-9]{9}$');
final RegExp _dpci = RegExp(r'^[0-9]{3}[- ][0-9]{2}[- ][0-9]{4}$');

/// The Walmart item numbers among the words of the recognised [lines]: exactly
/// nine digits standing alone.
List<String> walmartItemNumbers(Iterable<String> lines) => {
  for (final line in lines)
    for (final word in line.split(RegExp(r'\s+')))
      if (_itemNumber.hasMatch(word)) word,
}.take(maxCodesPerPhoto).toList();

/// The Target DPCIs among the words of the recognised [lines]: three digits,
/// two, four, with hyphens or spaces between, as the server's rule requires.
/// Returned as nine digits without the separators.
List<String> targetDpcis(Iterable<String> lines) => {
  for (final line in lines)
    for (final word in line.split(RegExp(r'\s+')))
      if (_dpci.hasMatch(word)) word.replaceAll(RegExp(r'[- ]'), ''),
}.take(maxCodesPerPhoto).toList();
