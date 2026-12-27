import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/l10n/l10n.dart';
import 'package:nullref_inflation/services/language_settings.dart';
import 'package:nullref_inflation/utils/server_text.dart';

Map<String, dynamic> arb(String code) =>
    jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync())
        as Map<String, dynamic>;

Set<String> keys(Map<String, dynamic> table) => {
  for (final key in table.keys)
    if (!key.startsWith('@')) key,
};

/// The names a message asks for: `{count}` and `{count, plural, ...}`, not the
/// words inside a plural or select branch.
Set<String> placeholders(String message, Set<String> declared) => {
  for (final name in declared)
    if (RegExp('\\{\\s*$name\\s*[,}]').hasMatch(message)) name,
};

void main() {
  final english = arb('en');

  test('every language offered has a table, and only those', () {
    final files = {
      for (final file in Directory('lib/l10n').listSync())
        if (RegExp(r'app_(\w+)\.arb$').firstMatch(file.path) case final m?)
          m[1]!,
    };
    expect(files, LanguageSettings.names.keys.toSet());
    expect(AppLocalizations.supportedLocales.map((l) => l.languageCode), {
      ...files,
    });
  });

  for (final code in LanguageSettings.names.keys.where((c) => c != 'en')) {
    test('$code has the English keys and placeholders', () {
      final table = arb(code);
      expect(table['@@x-review'], isNotNull);
      expect(keys(table), keys(english));
      for (final key in keys(english)) {
        final meta = english['@$key'] as Map<String, dynamic>?;
        final declared = {
          ...?(meta?['placeholders'] as Map<String, dynamic>?)?.keys,
        };
        final text = table[key] as String;
        expect(text.trim(), isNotEmpty, reason: key);
        expect(
          placeholders(text, declared),
          placeholders(english[key] as String, declared),
          reason: '$code $key',
        );
        if ((english[key] as String).contains(', plural,')) {
          expect(text, contains('other{'), reason: '$code $key');
        }
      }
    });
  }

  test('a known server sentence is said in the language, others as sent', () {
    final german = lookupAppLocalizations(const Locale('de'));
    const known = 'No price was entered or read from the label.';
    expect(serverText(known), known);
    expect(serverText(known, german), german.serverNoPrice);
    expect(serverText(known, german), isNot(known));
    const barcodes =
        'Tag and product barcodes differ: 111 on the tag, 222 on the product.';
    // English is reworded too: the server's words are for developers.
    expect(serverText(barcodes), endsWith('Which is right?'));
    expect(
      serverText(barcodes, german),
      allOf(contains('111'), contains('222')),
    );
    expect(serverText('Something new.', german), 'Something new.');
  });

  test('Czech, Hungarian and Serbian count in their own forms', () {
    String photos(String code, int n) =>
        lookupAppLocalizations(Locale(code)).camPhotoCount(n);
    expect([1, 2, 5].map((n) => photos('cs', n)), [
      '1 fotka',
      '2 fotky',
      '5 fotek',
    ]);
    expect([1, 2].map((n) => photos('hu', n)), ['1 fotó', '2 fotó']);
    expect([1, 2, 5, 21].map((n) => photos('sr', n)), [
      '1 fotografija',
      '2 fotografije',
      '5 fotografija',
      '21 fotografija',
    ]);
  });

  test('Serbian is in Latin letters, the framework words too', () async {
    final serbian = LanguageSettings.localeFor('sr');
    expect(serbian.scriptCode, 'Latn');
    final material = await GlobalMaterialLocalizations.delegate.load(serbian);
    expect(
      material.backButtonTooltip,
      isNot(matches(RegExp('[\u0400-\u04FF]'))),
    );
  });

  test('no screen holds its own words', () {
    // Text handed to a widget or a message, with a word of two letters or more.
    final literal = RegExp(
      r'''(?:\bText\(|\b(?:labelText|hintText|helperText|errorText|tooltip|message|title|label|semanticsLabel|dismissLabel|confirmLabel|actionLabel)\s*:)\s*(?:const\s+)?(['"])((?:\\.|(?!\1).)*)\1''',
      multiLine: true,
    );
    // Words that are the same in every language, or are never shown.
    // 'Undefined' is the store picker's debug-only "search anywhere" distance.
    // The NFC tag reader is debug-only and English-only on purpose.
    const allowed = {
      'Price Scout',
      'Undefined',
      'Read electronic tag',
      'Debugging: reads an NFC label and shows what it returns.',
      'Touch the back of the phone to the label. The NFC ',
      'Copy',
      'Scan Bluetooth devices',
      'Debugging: lists Bluetooth LE devices in range and what they broadcast.',
      'Bluetooth scan',
      'Scanning for 10 seconds. Stand near the label.',
      'Scan Wi-Fi networks',
      'Debugging: lists Wi-Fi networks in range with signal and band.',
      'Wi-Fi scan',
      'Scanning Wi-Fi.',
      'Phone wireless report',
      'Debugging: shows which radios and sensors this phone has.',
      'Asking the phone.',
    };
    final found = <String>[];
    for (final file in Directory('lib').listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      if (file.path.replaceAll('\\', '/').contains('/l10n/')) continue;
      for (final match in literal.allMatches(file.readAsStringSync())) {
        final words = match[2]!.replaceAll(RegExp(r'\$\{[^}]*\}?|\$\w+'), '');
        if (RegExp(r'[A-Za-z]{2}').hasMatch(words) &&
            !allowed.contains(match[2])) {
          found.add('${file.path}: ${match[2]}');
        }
      }
    }
    expect(found, isEmpty);
  });
}
