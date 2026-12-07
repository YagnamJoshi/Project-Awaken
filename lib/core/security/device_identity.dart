import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceIdentity {
  const DeviceIdentity({required this.id, required this.platform});

  final String id;
  final String platform;

  String get displayName {
    final shortId = id.substring(0, 8);

    return switch (platform) {
      'windows' => 'Windows · $shortId',
      'android' => 'Android · $shortId',
      _ => '$platform · $shortId',
    };
  }
}

class DeviceIdentityService {
  DeviceIdentityService({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _deviceIdKey = 'awaken.device.id.v1';

  final FlutterSecureStorage _storage;

  Future<DeviceIdentity>? _initializing;

  Future<DeviceIdentity> getIdentity() {
    return _initializing ??= _loadIdentity();
  }

  Future<DeviceIdentity> _loadIdentity() async {
    try {
      var id = await _storage.read(key: _deviceIdKey);

      if (id == null) {
        id = const Uuid().v4();

        await _storage.write(key: _deviceIdKey, value: id);
      }

      if (id.length != 36) {
        throw StateError('Invalid stored device identity');
      }

      return DeviceIdentity(id: id, platform: Platform.operatingSystem);
    } catch (_) {
      _initializing = null;
      rethrow;
    }
  }
}
