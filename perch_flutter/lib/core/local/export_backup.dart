import 'dart:convert';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'data_transfer_service.dart';
import 'local_store.dart';

/// Writes every live row in [store] to a JSON file. Desktop platforms get
/// the OS save dialog — `file_selector`'s `getSaveLocation` is only
/// implemented on Windows/macOS/Linux. Android and iOS have no save-file
/// picker in `file_selector` at all (calling it there throws
/// `UnimplementedError`), so the file is written to a temp path and handed
/// to the OS share sheet instead, where the user picks Files/Drive/email/
/// etc. Returns false when the user cancels (nothing was written/shared),
/// true otherwise. Shared by the Settings export button and any flow that
/// offers a backup before wiping local data.
Future<bool> exportBackupToFile(LocalStore store) async {
  final json = await DataTransferService(store).exportJson();
  final date = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final suggestedName = 'perch-export-$date.json';

  if (defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS) {
    final dir = await getTemporaryDirectory();
    final path = p.join(dir.path, suggestedName);
    await File(path).writeAsBytes(utf8.encode(json));
    final result = await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile(path, mimeType: 'application/json', name: suggestedName),
        ],
      ),
    );
    return result.status == ShareResultStatus.success;
  }

  final location = await getSaveLocation(
    suggestedName: suggestedName,
    acceptedTypeGroups: const [
      XTypeGroup(label: 'JSON', extensions: ['json']),
    ],
  );
  if (location == null) return false;
  final file = XFile.fromData(
    utf8.encode(json),
    mimeType: 'application/json',
    name: suggestedName,
  );
  await file.saveTo(location.path);
  return true;
}
