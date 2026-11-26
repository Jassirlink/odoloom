import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/app_database.dart';
import '../domain/garage_repository.dart';
import 'attachment_store.dart';
import 'backup_codec.dart';
import 'notification_scheduler.dart';
import 'preferences.dart';

class BackupInput {
  const BackupInput._(this._file, this.name, this.encrypted);

  final File _file;
  final String name;
  final bool encrypted;
}

class PreparedBackup {
  PreparedBackup._({
    required this.createdAt,
    required this.appVersion,
    required this.schemaVersion,
    required this.missingFiles,
    required this.fileCount,
    required this.rowCount,
    required this._snapshot,
    required this._preferences,
    required this._stagedFiles,
    required this._directory,
  });

  final DateTime createdAt;
  final String appVersion;
  final int schemaVersion;
  final int missingFiles;
  final int fileCount;
  final int rowCount;
  final DatabaseSnapshot _snapshot;
  final Map<String, Object?> _preferences;
  final Map<String, File> _stagedFiles;
  final Directory _directory;

  Future<void> dispose() async {
    if (await _directory.exists()) await _directory.delete(recursive: true);
  }
}

class BackupService {
  BackupService(
    this._database,
    this._repository,
    this._attachments,
    this._preferences,
    this._notifications, {
    this.appVersion = '1.0.0+1',
  });

  final AppDatabase _database;
  final GarageRepository _repository;
  final AttachmentStore _attachments;
  final Preferences _preferences;
  final NotificationScheduler _notifications;
  final String appVersion;
  bool _busy = false;

  DateTime? get lastBackup => _preferences.lastBackup;

  Future<T> _exclusive<T>(Future<T> Function() operation) async {
    if (_busy) {
      throw const FormatException('A data operation is already running.');
    }
    _busy = true;
    try {
      return await operation();
    } finally {
      _busy = false;
    }
  }

  Future<({bool saved, int missingFiles})> save({String? password}) =>
      _exclusive(() async {
        final snapshot = await _database.exportSnapshot();
        final references =
            _database.snapshotAttachmentReferences(snapshot).toList()..sort();
        final files = <String, Uint8List>{};
        var fileBytes = 0;
        for (final reference in references) {
          final file = _attachments.resolve(reference);
          if (!await file.exists()) continue;
          final length = await file.length();
          fileBytes += length;
          if (length == 0 ||
              length > AttachmentStore.maxFileBytes ||
              fileBytes > BackupCodec.maximumBytes) {
            throw const FormatException(
              'An attachment exceeds the backup size limit.',
            );
          }
          files[reference] = await file.readAsBytes();
        }
        final createdAt = DateTime.now().toUtc();
        final archive = BackupArchive(
          schemaVersion: _database.schemaVersion,
          appVersion: appVersion,
          createdAt: createdAt,
          snapshot: snapshot,
          preferences: _preferences.exportBackup(),
          files: files,
        );
        final bytes = await _encodeInBackground(archive, password);
        final date = createdAt.toIso8601String().substring(0, 10);
        final path = await FilePicker.platform.saveFile(
          dialogTitle: 'Export OdoLoom backup',
          fileName: 'OdoLoom-$date.odoloom',
          bytes: bytes,
        );
        if (path != null) {
          if (!Platform.isAndroid && !Platform.isIOS) {
            await File(path).writeAsBytes(bytes, flush: true);
          }
          await _preferences.set('lastBackup', createdAt.toIso8601String());
        }
        return (
          saved: path != null,
          missingFiles: references.length - files.length,
        );
      });

  Future<BackupInput?> choose() async {
    final result = await FilePicker.platform.pickFiles(withData: false);
    if (result == null) return null;
    final picked = result.files.single;
    if (picked.path == null) {
      throw const FormatException('The backup file is unavailable.');
    }
    final file = File(picked.path!);
    if (await file.length() > BackupCodec.maximumBytes) {
      throw const FormatException('Choose an OdoLoom backup under 64 MB.');
    }
    final reader = await file.open();
    try {
      final encrypted = BackupCodec.isEncrypted(await reader.read(9));
      return BackupInput._(file, picked.name, encrypted);
    } finally {
      await reader.close();
    }
  }

  Future<PreparedBackup> prepare(BackupInput input, {String? password}) =>
      _exclusive(() async {
        final bytes = await _readBounded(input._file);
        final archive = await _decodeInBackground(bytes, password);
        if (archive.schemaVersion != _database.schemaVersion) {
          throw const FormatException(
            'This backup uses a different garage database version.',
          );
        }
        _database.validateSnapshot(archive.snapshot);
        final preferences = Preferences.validateBackup(archive.preferences);
        final references = _database.snapshotAttachmentReferences(
          archive.snapshot,
        );
        if (references.any(
              (reference) => !AttachmentStore.isReference(reference),
            ) ||
            !references.containsAll(archive.files.keys)) {
          throw const FormatException(
            'This backup contains invalid attachment references.',
          );
        }
        final stage = await (await getTemporaryDirectory()).createTemp(
          'odo-restore-',
        );
        final staged = <String, File>{};
        try {
          for (final file in archive.files.entries) {
            final target = File(p.join(stage.path, file.key));
            await target.writeAsBytes(file.value, flush: true);
            final extension = await _attachments.validatedExtension(target);
            final expected = p.extension(file.key).substring(1);
            if (expected != extension &&
                !(expected == 'jpeg' && extension == 'jpg') &&
                !(expected == 'heif' && extension == 'heic')) {
              throw const FormatException(
                'A backup attachment does not match its file type.',
              );
            }
            staged[file.key] = target;
          }
          return PreparedBackup._(
            createdAt: archive.createdAt,
            appVersion: archive.appVersion,
            schemaVersion: archive.schemaVersion,
            missingFiles: references.length - staged.length,
            fileCount: staged.length,
            rowCount: archive.snapshot.values.fold(
              0,
              (total, rows) => total + rows.length,
            ),
            snapshot: archive.snapshot,
            preferences: preferences,
            stagedFiles: staged,
            directory: stage,
          );
        } catch (_) {
          await stage.delete(recursive: true);
          rethrow;
        }
      });

  Future<Uint8List> _readBounded(File file) async {
    final buffer = BytesBuilder(copy: false);
    await for (final chunk in file.openRead()) {
      if (chunk.length + buffer.length > BackupCodec.maximumBytes) {
        throw const FormatException('Choose an OdoLoom backup under 64 MB.');
      }
      buffer.add(chunk);
    }
    return buffer.takeBytes();
  }

  Future<bool> restore(PreparedBackup backup) => _exclusive(() async {
    final previousFiles = await _repository.attachmentReferences();
    final replacements = {
      for (final reference in _database.snapshotAttachmentReferences(
        backup._snapshot,
      ))
        reference: _attachments.newReference(
          p.extension(reference).substring(1),
        ),
    };
    final snapshot = _database.rebaseSnapshotAttachments(
      backup._snapshot,
      replacements,
    );
    final copied = <String>[];
    try {
      for (final file in backup._stagedFiles.entries) {
        final name = replacements[file.key]!;
        copied.add(name);
        await file.value.copy(_attachments.resolve(name).path);
      }
      await _database.restoreSnapshot(snapshot);
    } catch (_) {
      await _deleteFiles(copied);
      rethrow;
    }

    var preferencesRestored = true;
    try {
      await _preferences.restoreBackup(backup._preferences);
    } on Exception {
      preferencesRestored = false;
    }
    final current = await _repository.attachmentReferences();
    await _deleteFiles(previousFiles.difference(current));
    await _notifications.synchronize();
    return preferencesRestored;
  });

  Future<void> clearData() => _exclusive(() async {
    await _database.clearData();
    await _attachments.removeOrphans(_repository);
    await _notifications.synchronize();
    await _preferences.clearApplicationPreferences();
  });

  Future<void> _deleteFiles(Iterable<String> names) async {
    for (final name in names.where(AttachmentStore.isReference)) {
      try {
        await _attachments.delete(name);
      } on FileSystemException {
        // OS storage errors do not change the committed database state.
      }
    }
  }
}

// Define the isolate closures outside the service so they only capture data.
Future<Uint8List> _encodeInBackground(
  BackupArchive archive,
  String? password,
) => Isolate.run(() => BackupCodec.encode(archive, password: password));

Future<BackupArchive> _decodeInBackground(Uint8List bytes, String? password) =>
    Isolate.run(() => BackupCodec.decode(bytes, password: password));
