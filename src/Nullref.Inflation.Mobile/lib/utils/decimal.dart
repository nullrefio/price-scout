/// Parses a typed amount with a decimal point or comma and returns it in
/// canonical point form, or null when it is not a positive number with at most
/// [maxDecimals] decimals. Thousands separators are rejected rather than
/// guessed at.
String? parseDecimal(String input, {required int maxDecimals}) {
  final text = input.replaceAll(RegExp(r'\s'), '');
  final match = RegExp(r'^([0-9]{1,12})(?:[.,]([0-9]+))?$').firstMatch(text);
  if (match == null) return null;
  final whole = int.parse(match.group(1)!);
  final fraction = match.group(2) ?? '';
  if (fraction.length > maxDecimals) return null;
  final canonical = fraction.isEmpty ? '$whole' : '$whole.$fraction';
  return double.parse(canonical) > 0 ? canonical : null;
}
