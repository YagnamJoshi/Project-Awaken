import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

class EncryptionService {
  static const formatVersion = 1;
  static const iterations = 600000;

  static const maxPlaintextBytes = 16 * 1024 * 1024;
  static const maxEnvelopeBytes = 24 * 1024 * 1024;

  static final _cipher = AesGcm.with256bits();

  static final _kdf = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: iterations,
    bits: 256,
  );

  static final _aad = utf8.encode(
    'AWAKEN-BACKUP-V1|AES-256-GCM|PBKDF2-SHA256|600000',
  );

  Uint8List randomBytes(int length) {
    final random = Random.secure();

    return Uint8List.fromList(
      List.generate(length, (_) => random.nextInt(256)),
    );
  }

  Future<SecretKey> _deriveKey(String password, List<int> salt) {
    return _kdf.deriveKeyFromPassword(password: password, nonce: salt);
  }

  Future<Uint8List> encrypt(List<int> plaintext, String password) async {
    if (password.length < 12 || password.length > 1024) {
      throw ArgumentError('Use a backup password of at least 12 characters');
    }

    if (plaintext.length > maxPlaintextBytes) {
      throw ArgumentError('Backup exceeds the supported size');
    }

    final salt = randomBytes(16);

    final key = await _deriveKey(password, salt);

    final box = await _cipher.encrypt(
      plaintext,
      secretKey: key,
      nonce: randomBytes(12),
      aad: _aad,
    );

    final envelope = {
      'format': 'awaken-encrypted-backup',
      'version': formatVersion,
      'salt': base64Encode(salt),
      'nonce': base64Encode(box.nonce),
      'ciphertext': base64Encode(box.cipherText),
      'mac': base64Encode(box.mac.bytes),
    };

    return Uint8List.fromList(utf8.encode(jsonEncode(envelope)));
  }

  Future<Uint8List> decrypt(List<int> encrypted, String password) async {
    if (password.length > 1024) {
      throw ArgumentError('Password is too long');
    }

    if (encrypted.length > maxEnvelopeBytes) {
      throw const FormatException('Encrypted backup is too large');
    }

    final envelope = jsonDecode(utf8.decode(encrypted)) as Map<String, dynamic>;

    if (envelope['format'] != 'awaken-encrypted-backup' ||
        envelope['version'] != formatVersion) {
      throw const FormatException('Unsupported AWAKEN backup format');
    }

    final salt = base64Decode(envelope['salt'] as String);
    final nonce = base64Decode(envelope['nonce'] as String);

    final ciphertext = base64Decode(envelope['ciphertext'] as String);

    final mac = base64Decode(envelope['mac'] as String);

    if (salt.length != 16 ||
        nonce.length != 12 ||
        mac.length != 16 ||
        ciphertext.length > maxPlaintextBytes) {
      throw const FormatException('Invalid encrypted backup');
    }

    final key = await _deriveKey(password, salt);

    final box = SecretBox(ciphertext, nonce: nonce, mac: Mac(mac));

    final plaintext = await _cipher.decrypt(box, secretKey: key, aad: _aad);

    return Uint8List.fromList(plaintext);
  }
}
