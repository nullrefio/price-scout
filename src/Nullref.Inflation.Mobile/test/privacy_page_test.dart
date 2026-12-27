import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/screens/privacy_screen.dart';

/// The server's public page and the app's screen say the same thing.
/// Run with UPDATE_PRIVACY_PAGE=1 to write the page from the screen.
void main() {
  test('the public privacy page matches the screen', () {
    const escape = HtmlEscape(HtmlEscapeMode.element);
    final page = StringBuffer()
      ..writeln('<!doctype html>')
      ..writeln('<html lang="en">')
      ..writeln('<head>')
      ..writeln('<meta charset="utf-8">')
      ..writeln(
        '<meta name="viewport" content="width=device-width, initial-scale=1">',
      )
      ..writeln('<title>Price Scout: Privacy and terms</title>')
      ..writeln('<meta name="color-scheme" content="dark">')
      ..writeln('<meta name="theme-color" content="#0D1411">')
      ..writeln('<link rel="icon" href="/icon.png">')
      ..writeln('<link rel="stylesheet" href="/style.css">')
      ..writeln('</head>')
      ..writeln('<body>')
      ..writeln('<div class="wrap">')
      ..writeln('  <nav aria-label="Main">')
      ..writeln(
        '    <a class="brand" href="/"><img src="/icon.png" alt="" width="36" height="36">Price Scout</a>',
      )
      ..writeln('    <a href="/#how">How it works</a>')
      ..writeln('    <a href="/app/">Get the app</a>')
      ..writeln('  </nav>')
      ..writeln('<main class="page">')
      ..writeln('<h1>Privacy and terms</h1>');
    for (final (title, body) in PrivacyScreen.sections) {
      page
        ..writeln('<h2>${escape.convert(title)}</h2>')
        ..writeln('<p>${escape.convert(body)}</p>');
    }
    page
      ..writeln('</main>')
      ..writeln('  <footer>')
      ..writeln('    <span>Price Scout</span>')
      ..writeln('    <a href="/goal.html">Our goal</a>')
      ..writeln('    <a href="/privacy.html">Privacy and terms</a>')
      ..writeln('  </footer>')
      ..writeln('</div>')
      ..writeln('</body>')
      ..writeln('</html>');

    final file = File('../Nullref.Inflation.RestApi/wwwroot/privacy.html');
    if (Platform.environment['UPDATE_PRIVACY_PAGE'] == '1') {
      file.createSync(recursive: true);
      file.writeAsStringSync(page.toString());
    }
    expect(file.readAsStringSync().replaceAll('\r\n', '\n'), page.toString());
  });
}
