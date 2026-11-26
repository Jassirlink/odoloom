import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

import '../domain/garage_repository.dart';

class AttachmentStore {
  AttachmentStore({this._directory});

  static const maxFileBytes = 16 * 1024 * 1024;
  static const supportedExtensions = [
    'pdf',
    'jpg',
    'jpeg',
    'png',
    'webp',
    'heic',
    'heif',
  ];
  static final _pathPattern = RegExp(
    r'^[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}\.(pdf|jpg|jpeg|png|webp|heic|heif)$',
  );
  Directory? _directory;

  Directory get directory =>
      _directory ?? (throw StateError('Attachment storage is unavailable.'));

  Future<void> initialize() async {
    _directory ??= Directory(
      p.join((await getApplicationSupportDirectory()).path, 'attachments'),
    );
    await directory.create(recursive: true);
  }

  static bool isReference(String name) => _pathPattern.hasMatch(name);

  String newReference(String extension) {
    final value = '${const Uuid().v4()}.${extension.toLowerCase()}';
    if (!isReference(value)) {
      throw const FormatException('This file type is unsupported.');
    }
    return value;
  }

  File resolve(String name) {
    if (!isReference(name)) {
      throw const FormatException('Invalid attachment reference.');
    }
    return File(p.join(directory.path, name));
  }

  Future<String?> pickImage({
    bool camera = false,
    bool document = false,
  }) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: camera ? ImageSource.camera : ImageSource.gallery,
      maxWidth: document ? 2400 : 1500,
      maxHeight: document ? 2400 : 1500,
      requestFullMetadata: false,
    );
    if (image == null) return null;
    return _import(File(image.path), document: document);
  }

  Future<String?> pickDocument() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: supportedExtensions,
      withData: false,
    );
    if (result == null) return null;
    final source = result.files.single.path;
    if (source == null) {
      throw const FormatException('The selected file is unavailable.');
    }
    return _import(File(source), document: true);
  }

  Future<String> _import(File source, {required bool document}) async {
    final extension = await validatedExtension(source);
    if (extension != 'pdf' && (Platform.isAndroid || Platform.isIOS)) {
      final name = newReference('jpg');
      final target = resolve(name);
      try {
        final compressed = await FlutterImageCompress.compressAndGetFile(
          source.path,
          target.path,
          minWidth: document ? 2000 : 1400,
          minHeight: document ? 1600 : 1100,
          quality: document ? 92 : 84,
          keepExif: false,
        );
        if (compressed != null && await target.exists()) {
          final length = await target.length();
          if (length > 0 && length <= maxFileBytes) return name;
        }
      } on UnsupportedError {
        // The original may still be readable on this platform.
      } finally {
        if (await target.exists()) {
          final length = await target.length();
          if (length == 0 || length > maxFileBytes) await target.delete();
        }
      }
    }
    final name = newReference(extension);
    await source.copy(resolve(name).path);
    return name;
  }

  Future<String> validatedExtension(File file) async {
    final size = await file.length();
    if (size == 0 || size > maxFileBytes) {
      throw const FormatException('Select a file smaller than 16 MB.');
    }
    final reader = await file.open();
    try {
      final head = await reader.read(16);
      bool starts(List<int> signature) =>
          head.length >= signature.length &&
          List.generate(
            signature.length,
            (i) => head[i] == signature[i],
          ).every((match) => match);
      if (starts(const [0x25, 0x50, 0x44, 0x46, 0x2d])) return 'pdf';
      if (starts(const [0xff, 0xd8, 0xff])) return 'jpg';
      if (starts(const [0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a])) {
        return 'png';
      }
      if (head.length >= 12 &&
          String.fromCharCodes(head.sublist(0, 4)) == 'RIFF' &&
          String.fromCharCodes(head.sublist(8, 12)) == 'WEBP') {
        return 'webp';
      }
      if (head.length >= 12 &&
          String.fromCharCodes(head.sublist(4, 8)) == 'ftyp' &&
          const {
            'heic',
            'heix',
            'hevc',
            'hevx',
            'mif1',
            'msf1',
          }.contains(String.fromCharCodes(head.sublist(8, 12)))) {
        return 'heic';
      }
      throw const FormatException(
        'Select a readable PDF, JPEG, PNG, WebP, or HEIC file.',
      );
    } finally {
      await reader.close();
    }
  }

  Future<void> open(String reference) async {
    final file = resolve(reference);
    if (!await file.exists()) {
      throw const FormatException('This attachment is missing.');
    }
    final result = await OpenFilex.open(file.path);
    if (result.type != ResultType.done) {
      throw const FormatException(
        'A local app could not open this attachment.',
      );
    }
  }

  Future<void> share(String reference, {Rect? sharePositionOrigin}) async {
    final file = resolve(reference);
    if (!await file.exists()) {
      throw const FormatException('This attachment is missing.');
    }
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        sharePositionOrigin: sharePositionOrigin,
      ),
    );
  }

  Future<void> deleteIfUnreferenced(
    String reference,
    GarageRepository repository,
  ) async {
    if (!(await repository.attachmentReferences()).contains(reference)) {
      await delete(reference);
    }
  }

  Future<void> delete(String reference) async {
    final file = resolve(reference);
    if (await file.exists()) await file.delete();
  }

  Future<int> storageBytes() async {
    var bytes = 0;
    await for (final entity in directory.list(followLinks: false)) {
      if (entity is File && isReference(p.basename(entity.path))) {
        bytes += await entity.length();
      }
    }
    return bytes;
  }

  Future<void> removeOrphans(GarageRepository repository) async {
    final referenced = await repository.attachmentReferences();
    await for (final entity in directory.list(followLinks: false)) {
      final name = p.basename(entity.path);
      if (entity is File && isReference(name) && !referenced.contains(name)) {
        try {
          await entity.delete();
        } on FileSystemException {
          // A concurrent OS storage operation can be retried next launch.
        }
      }
    }
  }
}
