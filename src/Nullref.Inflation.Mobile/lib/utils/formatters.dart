import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../models/constants.dart';
import 'currency.dart';

/// The API's `LocalDateTime` form: UTC with no zone suffix.
String formatApiDate(DateTime time) =>
    DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(time.toUtc());

/// Reads an API date-time. A value without a zone is UTC.
DateTime parseApiDate(String value) {
  final zoned = RegExp(r'(Z|[+-]\d\d:?\d\d)$').hasMatch(value);
  return DateTime.parse(zoned ? value : '${value}Z').toUtc();
}

/// A UTC time as local date and time. The clock follows the phone's 12/24-hour
/// setting; the date part is the same everywhere.
String formatDateTime(BuildContext context, DateTime utc) => formatDateTimeWith(
  utc,
  use24Hour: MediaQuery.alwaysUse24HourFormatOf(context),
);

String formatDateTimeWith(DateTime utc, {required bool use24Hour}) {
  final local = utc.toLocal();
  final time = use24Hour
      ? DateFormat('HH:mm').format(local)
      : DateFormat('h:mm a').format(local);
  return '${DateFormat('d MMM yyyy').format(local)}, $time';
}

/// A length of time to the minute, such as `1 h 5 min`.
String formatDuration(Duration duration) {
  final minutes = (duration.inSeconds / 60).round();
  if (minutes < 1) return l10n.utilUnderMinute;
  if (minutes < 60) return l10n.utilMinutes(minutes);
  final rest = minutes % 60;
  return rest == 0
      ? l10n.utilHours(minutes ~/ 60)
      : l10n.utilHoursMinutes(minutes ~/ 60, rest);
}

String formatShortMonth(DateTime month) => DateFormat('MMM yy').format(month);

String formatMonth(DateTime month) => DateFormat('MMMM yyyy').format(month);

/// A number without a trailing `.0`.
String formatNumber(num value) {
  final text = value.toString();
  return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
}

/// An amount rounded to the currency's usual decimals: 2 for most, 0 for the
/// likes of JPY, 3 for the likes of KWD.
String formatAmount(num value, String? currencyCode) => value.toStringAsFixed(
  currencyCode == null ? 2 : currencyDecimals(currencyCode),
);

String formatSize(num? quantity, UnitType unit, {bool imperial = false}) {
  if (quantity == null) return '';
  if (imperial) {
    final us = usSize(quantity, unit);
    if (us != null) return us;
  }
  return '${formatNumber(quantity)} ${unit.symbol}'.trim();
}

const double _gramsPerOunce = 28.349523125;
const double _millilitresPerFluidOunce = 29.5735295625;

/// A size in the units American packages use, or null when it has none: pieces
/// stay pieces. Stored sizes are metric, so a 15 oz can is 425.24 g and comes
/// back as "15 oz". Weights read in oz up to 2 lb, then in lb; volumes in fl oz
/// up to a gallon, then in gal.
String? usSize(num quantity, UnitType unit) {
  String round(double v, int places) =>
      formatNumber(double.parse(v.toStringAsFixed(places)));
  switch (unit) {
    case UnitType.gram || UnitType.kilogram:
      final grams = unit == UnitType.kilogram ? quantity * 1000 : quantity;
      final ounces = grams / _gramsPerOunce;
      return ounces < 32
          ? '${round(ounces, 1)} oz'
          : '${round(ounces / 16, 2)} lb';
    case UnitType.millilitre || UnitType.litre:
      final millilitres = unit == UnitType.litre ? quantity * 1000 : quantity;
      final fluid = millilitres / _millilitresPerFluidOunce;
      return fluid < 128
          ? '${round(fluid, 1)} fl oz'
          : '${round(fluid / 128, 2)} gal';
    default:
      return null;
  }
}

/// "1.0.0+b16be18, built 2026-12-16 08:56 UTC" as "b16be18 · 16 Dec 08:56
/// UTC". Text of any other shape is shown as it is.
String shortBuild(String build) {
  final match = RegExp(
    r'^[^+,]*(?:\+([0-9a-f]+))?, built (\d{4}-\d{2}-\d{2} \d{2}:\d{2}) UTC$',
  ).firstMatch(build);
  if (match == null) return build;
  final built = DateFormat('yyyy-MM-dd HH:mm').parseStrict(match[2]!);
  return [
    ?match[1],
    '${DateFormat('d MMM HH:mm').format(built)} UTC',
  ].join(' · ');
}
