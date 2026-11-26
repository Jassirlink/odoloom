import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../core/services/preferences.dart';

String money(BuildContext context, int minor, String currency) {
  final formatter = NumberFormat.simpleCurrency(
    locale: Localizations.localeOf(context).toLanguageTag(),
    name: currency,
  );
  final scale = switch (formatter.decimalDigits) {
    0 => 1,
    3 => 1000,
    _ => 100,
  };
  return formatter.format(minor / scale);
}

String distanceText(
  BuildContext context,
  double kilometres,
  Preferences preferences,
) =>
    '${decimal(context, preferences.toDisplayDistance(kilometres))} ${preferences.distanceUnit}';

String decimal(BuildContext context, double value) =>
    NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toLanguageTag(),
      decimalDigits: value.roundToDouble() == value ? 0 : 1,
    ).format(value);

String dateText(BuildContext context, DateTime date, Preferences preferences) =>
    DateFormat(
      preferences.datePattern,
      Localizations.localeOf(context).toLanguageTag(),
    ).format(date.toLocal());

double convertedEfficiency(
  double efficiency,
  String? unit,
  Preferences preferences,
) {
  if (unit == 'L') {
    return preferences.toDisplayEfficiency(efficiency) ?? efficiency;
  }
  return preferences.toDisplayDistance(efficiency);
}

String efficiencyLabel(String? unit, Preferences preferences) => unit == 'L'
    ? preferences.efficiencyUnit
    : '${preferences.distanceUnit}/${unit ?? 'kWh'}';
