import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceIdentity {
  const DeviceIdentity({required this.deviceId, required this.deviceSecret});

  final String deviceId;
  final String deviceSecret;
}

abstract class SecureStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
}

class FlutterSecureStore implements SecureStore {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);
}

/// The random identity of this install, made on first use and kept in secure
/// storage. Id and secret are one value so they cannot be saved apart.
class IdentityStore {
  IdentityStore(this._store, {this.key = storageKey});

  static const String storageKey = 'inflation.device';

  /// Where this identity is kept. Another server needs another account.
  final String key;

  final SecureStore _store;
  Future<DeviceIdentity>? _identity;

  Future<DeviceIdentity> identity() =>
      _identity ??= _loadOrCreate().onError<Object>((error, stack) {
        _identity = null;
        Error.throwWithStackTrace(error, stack);
      });

  /// Replaces the identity with a new one, for after its data has been deleted.
  Future<void> reset() async {
    _identity = null;
    await _create();
  }

  Future<DeviceIdentity> _loadOrCreate() async {
    final raw = await _store.read(key);
    if (raw != null) {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      return DeviceIdentity(
        deviceId: json['deviceId'] as String,
        deviceSecret: json['deviceSecret'] as String,
      );
    }
    return _create();
  }

  Future<DeviceIdentity> _create() async {
    final random = Random.secure();
    final identity = DeviceIdentity(
      deviceId: const Uuid().v4(),
      deviceSecret: base64UrlEncode(
        List<int>.generate(32, (_) => random.nextInt(256)),
      ),
    );
    await _store.write(
      key,
      jsonEncode({
        'deviceId': identity.deviceId,
        'deviceSecret': identity.deviceSecret,
      }),
    );
    return identity;
  }
}
