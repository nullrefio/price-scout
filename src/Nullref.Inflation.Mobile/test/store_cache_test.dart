import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/models/store.dart';
import 'package:nullref_inflation/services/store_cache.dart';

import 'support/fakes.dart';

void main() {
  test(
    'remembers stores for the same place only, without the exact position',
    () async {
      final directory = await Directory.systemTemp.createTemp('store_cache');
      addTearDown(() => directory.delete(recursive: true));
      final cache = StoreCache(File('${directory.path}/stores.json'));
      expect(await cache.near(59.4, 24.7), isEmpty);

      final store = Store.fromJson(storeJson);
      await cache.remember(59.437912, 24.753521, [store]);
      await cache.remember(59.437912, 24.753521, [store]);
      expect(await cache.near(59.4380, 24.7540), hasLength(1));
      expect(await cache.near(59.45, 24.75), isEmpty);
      // A wider look reaches what was seen about 1.3 km away.
      expect(await cache.near(59.45, 24.75, within: 2000), hasLength(1));
      expect(cache.file.readAsStringSync(), isNot(contains('437912')));
    },
  );
}
