import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:odoloom/core/services/backup_codec.dart';

void main() {
  const attachment = '82c04a10-1f8f-4eb2-8821-0a60ef9b035e.pdf';

  BackupArchive example({String fileName = attachment}) => BackupArchive(
    schemaVersion: 1,
    appVersion: '1.0.0+1',
    createdAt: DateTime.utc(2026, 3, 28),
    snapshot: const {
      'vehicles': [
        {'id': 'vehicle', 'name': 'My car'},
      ],
    },
    preferences: const {'currency': 'INR'},
    files: {
      fileName: Uint8List.fromList([37, 80, 68, 70, 45]),
    },
  );

  test(
    'restores database rows, preferences and attachments from a backup',
    () async {
      final original = example();
      final bytes = await BackupCodec.encode(original);
      expect(BackupCodec.isEncrypted(bytes), isFalse);
      final restored = await BackupCodec.decode(bytes);
      expect(restored.snapshot, original.snapshot);
      expect(restored.preferences, original.preferences);
      expect(restored.createdAt, original.createdAt);
      expect(restored.files, original.files);
    },
  );

  test('rejects a damaged package and unsafe attachment references', () async {
    final bytes = await BackupCodec.encode(example());
    bytes[10] ^= 0x0f;
    await expectLater(BackupCodec.decode(bytes), throwsFormatException);
    await expectLater(
      BackupCodec.encode(example(fileName: '../other.pdf')),
      throwsFormatException,
    );
    expect(() => BackupCodec.isEncrypted(Uint8List(0)), throwsFormatException);
  });

  test(
    'authenticates an encrypted backup and rejects a different password',
    () async {
      const password = 'garage passphrase 4728';
      final bytes = await BackupCodec.encode(example(), password: password);
      expect(BackupCodec.isEncrypted(bytes), isTrue);
      await expectLater(
        BackupCodec.decode(bytes, password: 'different passphrase'),
        throwsFormatException,
      );
      final restored = await BackupCodec.decode(bytes, password: password);
      expect(restored.snapshot['vehicles']!.single['name'], 'My car');
    },
  );
}
