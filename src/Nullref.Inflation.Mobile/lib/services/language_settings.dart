import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';

/// The person's choice of language, kept in a small file. English until they
/// pick another, whatever the phone is set to.
class LanguageSettings extends ChangeNotifier {
  /// With no [file] the choice is kept in memory only.
  LanguageSettings([this.file]);

  final File? file;
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  bool _needsChoice = false;

  /// True on a first launch: a file is kept, but nothing has been chosen in it.
  /// The app then asks, with [suggested] ticked. Never with a memory-only
  /// setting, so tests and previews are not stopped by the question.
  bool get needsChoice => _needsChoice;

  /// The phone's own language when the app has it, else English. Read from the
  /// phone's settings: no network and no permission.
  String get suggested => suggestFor(PlatformDispatcher.instance.locales);

  /// The first of the phone's languages, in the person's order, that the app
  /// has. Norwegian Bokmål and Nynorsk both come as `nb`.
  static String suggestFor(List<Locale> preferred) {
    for (final locale in preferred) {
      final code = switch (locale.languageCode) {
        'no' || 'nn' => 'nb',
        'sh' || 'bs' || 'hr' => 'sr',
        final other => other,
      };
      if (names.containsKey(code)) return code;
    }
    return 'en';
  }

  /// Each language under its own name, in the order of the English names, so
  /// that the list reads the same whoever looks.
  static const Map<String, String> names = {
    'cs': 'Čeština',
    'nl': 'Nederlands',
    'en': 'English',
    'et': 'Eesti',
    'fi': 'Suomi',
    'fr': 'Français',
    'de': 'Deutsch',
    'el': 'Ελληνικά',
    'hu': 'Magyar',
    'it': 'Italiano',
    'lv': 'Latviešu',
    'lt': 'Lietuvių',
    'nb': 'Norsk',
    'pl': 'Polski',
    'pt': 'Português',
    'ru': 'Русский',
    'sr': 'Srpski',
    'es': 'Español',
    'sv': 'Svenska',
    'uk': 'Українська',
  };

  static const Map<String, String> englishNames = {
    'cs': 'Czech',
    'nl': 'Dutch',
    'en': 'English',
    'et': 'Estonian',
    'fi': 'Finnish',
    'fr': 'French',
    'de': 'German',
    'el': 'Greek',
    'hu': 'Hungarian',
    'it': 'Italian',
    'lv': 'Latvian',
    'lt': 'Lithuanian',
    'nb': 'Norwegian',
    'pl': 'Polish',
    'pt': 'Portuguese',
    'ru': 'Russian',
    'sr': 'Serbian',
    'es': 'Spanish',
    'sv': 'Swedish',
    'uk': 'Ukrainian',
  };

  /// Serbian is written here in Latin letters; without the script, the
  /// framework's own words come in Cyrillic.
  static Locale localeFor(String code) => code == 'sr'
      ? const Locale.fromSubtags(languageCode: 'sr', scriptCode: 'Latn')
      : Locale(code);

  Future<void> load() async {
    var code = '';
    try {
      code = (await file!.readAsString()).trim();
    } catch (_) {
      // Nothing chosen yet.
    }
    final saved = names.containsKey(code);
    _needsChoice = file != null && !saved;
    // The question is asked in the language it suggests.
    await _use(saved ? code : (_needsChoice ? suggested : 'en'));
  }

  /// The answer to the first-launch question, kept even when it is the
  /// language already shown.
  Future<void> confirm(String code) async {
    if (!names.containsKey(code)) return;
    _needsChoice = false;
    if (code == _locale.languageCode) {
      await _save(code);
      notifyListeners();
    } else {
      await select(code);
    }
  }

  /// The screen changes at once; the file is written after.
  Future<void> select(String code) async {
    if (code == _locale.languageCode || !names.containsKey(code)) return;
    await _use(code);
    await _save(code);
  }

  Future<void> _save(String code) async {
    final file = this.file;
    if (file == null) return;
    try {
      await file.parent.create(recursive: true);
      await file.writeAsString(code, flush: true);
    } on FileSystemException {
      // The choice still holds until the app is closed.
    }
  }

  Future<void> _use(String code) async {
    _locale = localeFor(code);
    l10n = lookupAppLocalizations(_locale);
    // Dates and numbers follow. English stays as it has always been.
    await initializeDateFormatting();
    Intl.defaultLocale = code == 'en' ? null : _locale.toString();
    notifyListeners();
  }
}
