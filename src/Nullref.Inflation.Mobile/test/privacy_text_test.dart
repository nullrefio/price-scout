import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('no privacy text names an AI product or its maker', () {
    final vendors = RegExp(
      'anthropic|claude|deepseek|openrouter|qwen|alibaba|openai|gemini',
      caseSensitive: false,
    );
    var checked = 0;
    for (final file in Directory('lib/l10n').listSync().whereType<File>()) {
      if (!file.path.endsWith('.arb')) continue;
      final table = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      for (final MapEntry(:key, :value) in table.entries) {
        if (!key.startsWith('privacy')) continue;
        expect('$value', isNot(contains(vendors)), reason: '${file.path} $key');
        checked++;
      }
      expect(table['privacyPhotosBody'], contains('7'), reason: file.path);
    }
    expect(checked, greaterThan(300));
  });
}
