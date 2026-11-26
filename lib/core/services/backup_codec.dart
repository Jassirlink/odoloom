import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as digest;
import 'package:cryptography/cryptography.dart';

typedef DatabaseSnapshot = Map<String, List<Map<String, Object?>>>;

class BackupArchive {
  const BackupArchive({
    required this.schemaVersion,
    required this.appVersion,
    required this.createdAt,
    required this.snapshot,
    required this.preferences,
    required this.files,
  });

  final int schemaVersion;
  final String appVersion;
  final DateTime createdAt;
  final DatabaseSnapshot snapshot;
  final Map<String, Object?> preferences;
  final Map<String, Uint8List> files;
}

/// A length-delimited container avoids archive paths and decompression limits.
/// Version 1 uses SHA-256 for corruption detection or AES-256-GCM for privacy.
abstract final class BackupCodec {
  static const version = 1;
  static const maximumBytes = 64 * 1024 * 1024;
  static const _maximumManifest = 16 * 1024 * 1024;
  static const _maximumFile = 16 * 1024 * 1024;
  static const _maximumFiles = 4096;
  static const _magic = [0x4f, 0x44, 0x4f, 0x4c, 0x4f, 0x4f, 0x4d, version];
  static const _saltLength = 16;
  static const _nonceLength = 12;
  static const _tagLength = 16;
  static const _hashLength = 32;
  static final _safeName = RegExp(
    r'^[a-f0-9-]{36}\.(pdf|jpg|jpeg|png|webp|heic|heif)$',
  );

  static bool isEncrypted(Uint8List bytes) {
    if (bytes.length > maximumBytes ||
        bytes.length <= _magic.length ||
        !_matches(bytes, _magic) ||
        bytes[_magic.length] > 1) {
      throw const FormatException(
        'Choose a compatible OdoLoom backup under 64 MB.',
      );
    }
    return bytes[_magic.length] == 1;
  }

  static bool _matches(List<int> bytes, List<int> expected, [int offset = 0]) {
    if (offset + expected.length > bytes.length) return false;
    var difference = 0;
    for (var i = 0; i < expected.length; i++) {
      difference |= bytes[offset + i] ^ expected[i];
    }
    return difference == 0;
  }

  static Future<SecretKey> _key(String password, List<int> salt) => Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: 600000,
    bits: 256,
  ).deriveKey(secretKey: SecretKey(utf8.encode(password)), nonce: salt);

  static Future<Uint8List> encode(
    BackupArchive backup, {
    String? password,
  }) async {
    final files = backup.files;
    if (files.length > _maximumFiles ||
        files.entries.any(
          (entry) =>
              !_safeName.hasMatch(entry.key) ||
              entry.value.isEmpty ||
              entry.value.length > _maximumFile,
        )) {
      throw const FormatException(
        'An attachment is too large or has an invalid name.',
      );
    }
    final metadata = utf8.encode(
      jsonEncode({
        'schemaVersion': backup.schemaVersion,
        'appVersion': backup.appVersion,
        'createdAt': backup.createdAt.toUtc().toIso8601String(),
        'snapshot': backup.snapshot,
        'preferences': backup.preferences,
        'files': {
          for (final entry in files.entries) entry.key: entry.value.length,
        },
      }),
    );
    final fileBytes = files.values.fold(
      0,
      (total, value) => total + value.length,
    );
    if (metadata.length > _maximumManifest ||
        metadata.length + fileBytes + 100 > maximumBytes) {
      throw const FormatException('The garage exceeds the 64 MB backup limit.');
    }
    final size = ByteData(4)..setUint32(0, metadata.length);
    final payload =
        (BytesBuilder(copy: false)
            ..add(size.buffer.asUint8List())
            ..add(metadata))
          ..addAll(files.values);
    final raw = payload.takeBytes();

    if (password == null) {
      final body =
          (BytesBuilder(copy: false)
                ..add([..._magic, 0])
                ..add(raw))
              .takeBytes();
      return (BytesBuilder(copy: false)
            ..add(body)
            ..add(digest.sha256.convert(body).bytes))
          .takeBytes();
    }
    if (password.length < 8 || password.length > 256) {
      throw const FormatException(
        'Use a backup password of 8 to 256 characters.',
      );
    }
    final random = Random.secure();
    final salt = List<int>.generate(_saltLength, (_) => random.nextInt(256));
    final nonce = List<int>.generate(_nonceLength, (_) => random.nextInt(256));
    final header = [..._magic, 1, ...salt, ...nonce];
    final encrypted = await AesGcm.with256bits().encrypt(
      raw,
      secretKey: await _key(password, salt),
      nonce: nonce,
      aad: header,
    );
    return (BytesBuilder(copy: false)
          ..add(header)
          ..add(encrypted.cipherText)
          ..add(encrypted.mac.bytes))
        .takeBytes();
  }

  static Future<BackupArchive> decode(
    Uint8List bytes, {
    String? password,
  }) async {
    final encrypted = isEncrypted(bytes);
    final start = _magic.length + 1;
    final Uint8List payload;
    if (!encrypted) {
      final end = bytes.length - _hashLength;
      if (end <= start ||
          !_matches(
            bytes,
            digest.sha256.convert(Uint8List.sublistView(bytes, 0, end)).bytes,
            end,
          )) {
        throw const FormatException('This backup is damaged or incomplete.');
      }
      payload = Uint8List.sublistView(bytes, start, end);
    } else {
      final nonceStart = start + _saltLength;
      final payloadStart = nonceStart + _nonceLength;
      final payloadEnd = bytes.length - _tagLength;
      if (password == null ||
          password.isEmpty ||
          password.length > 256 ||
          payloadEnd <= payloadStart) {
        throw const FormatException('Enter the backup password.');
      }
      final salt = Uint8List.sublistView(bytes, start, nonceStart);
      final nonce = Uint8List.sublistView(bytes, nonceStart, payloadStart);
      final box = SecretBox(
        Uint8List.sublistView(bytes, payloadStart, payloadEnd),
        nonce: nonce,
        mac: Mac(Uint8List.sublistView(bytes, payloadEnd)),
      );
      try {
        final clear = await AesGcm.with256bits().decrypt(
          box,
          secretKey: await _key(password, salt),
          aad: Uint8List.sublistView(bytes, 0, payloadStart),
        );
        payload = clear is Uint8List ? clear : Uint8List.fromList(clear);
      } on SecretBoxAuthenticationError {
        throw const FormatException(
          'The password is incorrect or the backup is damaged.',
        );
      }
    }
    return _decodePayload(payload);
  }

  static BackupArchive _decodePayload(Uint8List payload) {
    const error = FormatException('This backup contains invalid metadata.');
    if (payload.length < 4) throw error;
    final length = ByteData.sublistView(payload).getUint32(0);
    if (length > _maximumManifest || length > payload.length - 4) throw error;
    final json = jsonDecode(
      utf8.decode(Uint8List.sublistView(payload, 4, 4 + length)),
    );
    if (json is! Map<String, dynamic>) throw error;
    final schemaVersion = json['schemaVersion'];
    final appVersion = json['appVersion'];
    final createdAtText = json['createdAt'];
    final createdAt = createdAtText is String
        ? DateTime.tryParse(createdAtText)
        : null;
    final fileSizes = json['files'];
    final preferences = json['preferences'];
    final rows = json['snapshot'];
    if (schemaVersion is! int ||
        schemaVersion < 1 ||
        appVersion is! String ||
        appVersion.length > 100 ||
        createdAt == null ||
        fileSizes is! Map<String, dynamic> ||
        fileSizes.length > _maximumFiles ||
        preferences is! Map<String, dynamic> ||
        preferences.length > 40 ||
        rows is! Map<String, dynamic> ||
        rows.length > 32) {
      throw error;
    }

    final snapshot = <String, List<Map<String, Object?>>>{};
    for (final table in rows.entries) {
      final entries = table.value;
      if (entries is! List || table.key.length > 64) throw error;
      snapshot[table.key] = [
        for (final row in entries)
          if (row is Map<String, dynamic> &&
              row.length <= 64 &&
              row.values.every(
                (value) =>
                    value == null ||
                    value is String ||
                    value is num ||
                    value is bool,
              ))
            row.cast<String, Object?>()
          else
            throw error,
      ];
    }
    var position = 4 + length;
    final files = <String, Uint8List>{};
    for (final file in fileSizes.entries) {
      final count = file.value;
      if (!_safeName.hasMatch(file.key) ||
          count is! int ||
          count <= 0 ||
          count > _maximumFile ||
          count > payload.length - position) {
        throw error;
      }
      files[file.key] = Uint8List.sublistView(
        payload,
        position,
        position + count,
      );
      position += count;
    }
    if (position != payload.length) throw error;
    return BackupArchive(
      schemaVersion: schemaVersion,
      appVersion: appVersion,
      createdAt: createdAt,
      snapshot: snapshot,
      preferences: preferences.cast<String, Object?>(),
      files: files,
    );
  }
}

extension on BytesBuilder {
  void addAll(Iterable<Uint8List> files) {
    for (final file in files) {
      add(file);
    }
  }
}
