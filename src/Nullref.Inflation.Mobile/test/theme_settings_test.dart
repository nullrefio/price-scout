import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/services/theme_settings.dart';

void main() {
  late Directory directory;
  late File file;

  setUp(() {
    directory = Directory.systemTemp.createTempSync('theme');
    file = File('${directory.path}/theme.txt');
  });

  tearDown(() => directory.deleteSync(recursive: true));

  test('is dark until a choice is made', () async {
    final settings = ThemeSettings(file);

    await settings.load();

    expect(settings.mode, ThemeMode.dark);
  });

  test('keeps the choice for the next start', () async {
    await ThemeSettings(file).select(ThemeMode.light);
    final next = ThemeSettings(file);

    await next.load();

    expect(next.mode, ThemeMode.light);
  });

  test('a damaged file is ignored', () async {
    file.writeAsStringSync('purple');
    final settings = ThemeSettings(file);

    await settings.load();

    expect(settings.mode, ThemeMode.dark);
  });
}
