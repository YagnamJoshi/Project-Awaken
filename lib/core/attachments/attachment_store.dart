import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../database/awaken_database.dart';

class AttachmentStore {
  AttachmentStore(this.database, {Directory? root}) : _customRoot = root;

  final AwakenDatabase database;
  final Directory? _customRoot;

  static const maxFileBytes = 50 * 1024 * 1024;

  static final _hashPattern = RegExp(r'^[0-9a-f]{64}$');

  Future<Directory> _directory() async {
    final root =
        _customRoot ??
        Directory(
          p.join(
            (await getApplicationSupportDirectory()).path,
            'awaken_data',
            'attachments',
          ),
        );

    await root.create(recursive: true);

    return root;
  }

  Future<File> fileForHash(String hash) async {
    if (!_hashPattern.hasMatch(hash)) {
      throw const FormatException('Invalid attachment hash');
    }

    final root = await _directory();

    return File(p.join(root.path, hash.substring(0, 2), hash));
  }

  Future<String> storeBytes(Uint8List bytes) async {
    if (bytes.isEmpty || bytes.length > maxFileBytes) {
      throw ArgumentError('Invalid attachment size');
    }

    final hash = sha256.convert(bytes).toString();

    final target = await fileForHash(hash);

    await target.parent.create(recursive: true);

    if (!await target.exists()) {
      final temporary = File('${target.path}.${const Uuid().v4()}.tmp');

      try {
        await temporary.writeAsBytes(bytes, flush: true);

        try {
          await temporary.rename(target.path);
        } on FileSystemException {
          if (!await target.exists()) rethrow;
        }
      } finally {
        if (await temporary.exists()) {
          await temporary.delete();
        }
      }
    }

    await readVerified(hash);

    await database
        .into(database.attachmentEntries)
        .insert(
          AttachmentEntriesCompanion.insert(
            hash: hash,
            byteLength: bytes.length,
            createdAtUtc: DateTime.now().toUtc().millisecondsSinceEpoch,
          ),
          mode: InsertMode.insertOrIgnore,
        );

    return hash;
  }

  Future<Uint8List> readVerified(String hash) async {
    final file = await fileForHash(hash);

    if (!await file.exists()) {
      throw StateError('Attachment is missing');
    }

    if (await file.length() > maxFileBytes) {
      throw StateError('Attachment exceeds the supported size');
    }

    final bytes = await file.readAsBytes();

    if (sha256.convert(bytes).toString() != hash) {
      throw StateError('Attachment integrity check failed');
    }

    return bytes;
  }

  Future<bool> contains(String hash) async {
    final file = await fileForHash(hash);

    return file.exists();
  }
}
