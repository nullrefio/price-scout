import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// The table in the chosen language, for code that has no [BuildContext].
/// Widgets use `context.l10n`, which rebuilds them when the language changes.
AppLocalizations l10n = lookupAppLocalizations(const Locale('en'));

extension L10nContext on BuildContext {
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ?? _fallback();
}

AppLocalizations _fallback() => l10n;
