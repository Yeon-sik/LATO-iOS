import 'dart:convert';

import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/services.dart';

/// The file picker and the direct JSON importer share this UTF-8 size limit.
abstract final class JournalBackup {
  static const maxBytes = 10 * 1024 * 1024;
  static const channel = MethodChannel('lato/local_storage');

  static Future<String?> pick() async {
    final bytes = await channel.invokeMethod<Uint8List>('pickBackup');
    if (bytes == null) return null;
    if (bytes.length > maxBytes) {
      throw PlatformException(code: 'backup_too_large');
    }
    try {
      return bytes.length < 256 * 1024
          ? utf8.decode(bytes)
          : await compute(utf8.decode, bytes);
    } on FormatException {
      throw const FormatException('Invalid backup encoding');
    }
  }

  static Uint8List encode(Map<String, Object?> document) {
    final records = document['records'] as Map;
    if (records.entries.every(
      (entry) => entry.key == 'resolved_links' || (entry.value as List).isEmpty,
    )) {
      throw PlatformException(code: 'backup_empty');
    }
    return utf8.encode(jsonEncode(document));
  }

  // Older v1 exports had no counts. A new export can detect a lost optional
  // section as well as missing rows. Counts do not authenticate file contents.
  static void validateCounts(
    Map<String, Object?> file,
    Map<String, Object?> records,
  ) {
    if (!file.containsKey('row_counts')) return;
    final counts = file['row_counts'];
    if (counts is! Map ||
        counts.length != records.length ||
        records.entries.any(
          (entry) =>
              counts[entry.key] is! int ||
              counts[entry.key] != (entry.value as List).length,
        )) {
      throw const FormatException('Incomplete backup');
    }
  }
}

class JournalOccupied extends StateError {
  JournalOccupied()
    : super('A restore requires an empty, disconnected journal');
}
