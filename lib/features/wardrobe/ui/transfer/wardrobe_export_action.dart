// CSV export action (Wave 6, export.md) — triggered from the wardrobe
// tools menu. The backend streams `text/csv`; the repository writes the
// bytes to disk unmodified (cells are already formula-escaped).
//
// Desktop (Linux/macOS/Windows): downloaded to the temp directory, then a
// native "Save as" dialog (file_picker writes the bytes) and a
// "Saved to <path>" snackbar — share_plus has no file share on Linux.
// Mobile: written to the temp directory and handed to the system share
// sheet (save to Files/Drive, mail, …).

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_transfer_repository.dart';

bool _exportInFlight = false;

/// `wardrobe-export-YYYY-MM-DD.csv` for the local [now] (same shape as
/// the backend's `Content-Disposition` filename).
String wardrobeExportFileName(DateTime now) =>
    'wardrobe-export-${DateFormat('yyyy-MM-dd').format(now)}.csv';

// defaultTargetPlatform (not dart:io Platform) so widget tests, which
// default to Android, exercise the share-sheet path.
bool get _isDesktop =>
    !kIsWeb &&
    switch (defaultTargetPlatform) {
      TargetPlatform.linux ||
      TargetPlatform.macOS ||
      TargetPlatform.windows => true,
      _ => false,
    };

/// Exports the whole wardrobe as CSV and saves/shares it. Ignored while an
/// export is already running (double taps).
Future<void> exportWardrobeCsv(BuildContext context, WidgetRef ref) async {
  if (_exportInFlight) return;
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final repository = ref.read(wardrobeTransferRepositoryProvider);
  final box = context.findRenderObject() as RenderBox?;
  final origin = box != null && box.hasSize
      ? box.localToGlobal(Offset.zero) & box.size
      : null;
  final fileName = wardrobeExportFileName(DateTime.now());

  void show(String message, {Duration? duration}) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: duration ?? const Duration(seconds: 4),
        ),
      );
  }

  _exportInFlight = true;
  try {
    if (_isDesktop) {
      // file_picker's saveFile() writes the bytes itself, so the CSV is
      // downloaded to a temp file first and then handed to the dialog.
      show(
        l10n.wardrobeExportCsvPreparing,
        duration: const Duration(minutes: 1),
      );
      final dir = await getTemporaryDirectory();
      final temp = await repository.exportCsvToFile('${dir.path}/$fileName');
      final bytes = await temp.readAsBytes();
      messenger.hideCurrentSnackBar();
      final saved = await FilePicker.saveFile(
        dialogTitle: l10n.wardrobeExportCsvSaveDialogTitle,
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );
      try {
        await temp.delete();
      } on Object {
        // Best-effort temp cleanup.
      }
      if (saved == null) return;
      final path = saved.scheme == 'file'
          ? saved.toFilePath()
          : saved.toString();
      show(l10n.wardrobeExportCsvSaved(path));
      return;
    }

    show(l10n.wardrobeExportCsvPreparing, duration: const Duration(minutes: 1));
    final dir = await getTemporaryDirectory();
    final file = await repository.exportCsvToFile('${dir.path}/$fileName');
    messenger.hideCurrentSnackBar();
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv', name: fileName)],
        sharePositionOrigin: origin,
      ),
    );
  } on Object {
    show(l10n.wardrobeExportCsvError);
  } finally {
    _exportInFlight = false;
  }
}
