import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_backup_controller.dart';

/// 3D Printing module backup screen.
///
/// Two stacked cards: Export (download JSON) and Import (merge from a
/// previously-exported JSON file). Surfaces divergence #10 (informational
/// imported count), #11 (25 MiB cap), #12 (merge + silent dedup).
class PrintingBackupScreen extends ConsumerStatefulWidget {
  const PrintingBackupScreen({super.key});

  @override
  ConsumerState<PrintingBackupScreen> createState() =>
      _PrintingBackupScreenState();
}

class _PrintingBackupScreenState extends ConsumerState<PrintingBackupScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingBackupControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.printingBackupTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          children: [
            _ExportCard(state: state),
            const SizedBox(height: HoomiSpacing.lg),
            _ImportCard(state: state),
          ],
        ),
      ),
    );
  }
}

class _ExportCard extends ConsumerWidget {
  const _ExportCard({required this.state});

  final PrintingBackupState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.printingBackupExportSection,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            FilledButton.icon(
              icon: const Icon(Icons.download_outlined),
              label: Text(l10n.printingBackupExportButton),
              onPressed: state.isExporting
                  ? null
                  : () => _onExport(context, ref),
            ),
            if (state.isExporting) ...[
              const SizedBox(height: HoomiSpacing.md),
              Row(
                children: [
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(l10n.printingBackupExporting),
                ],
              ),
            ],
            if (state.exportStatus == PrintingBackupExportStatus.failure) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.printingBackupExportFailed,
                style: TextStyle(color: colors.danger),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _onExport(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final response = await ref
        .read(printingBackupControllerProvider.notifier)
        .exportBackup();
    if (!context.mounted || response == null) return;

    final bytes = Uint8List.fromList(
      utf8.encode(jsonEncode(response.toJson())),
    );
    final filename = _defaultFilename();

    try {
      final isDesktop =
          !kIsWeb &&
          (Platform.isMacOS || Platform.isWindows || Platform.isLinux);
      if (isDesktop) {
        final saved = await FilePicker.platform.saveFile(
          dialogTitle: l10n.printingBackupExportButton,
          fileName: filename,
          bytes: bytes,
        );
        if (!context.mounted) return;
        if (saved == null) return;
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.printingBackupExportSuccess)),
          );
      } else {
        final dir = await getTemporaryDirectory();
        final tempFile = File(p.join(dir.path, filename));
        await tempFile.writeAsBytes(bytes, flush: true);
        if (!context.mounted) return;
        await Share.shareXFiles([
          XFile(tempFile.path),
        ], subject: l10n.printingBackupExportSuccess);
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.printingBackupExportFailed)));
    }
  }

  String _defaultFilename() {
    final stamp = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return 'printing-export-$stamp.json';
  }
}

class _ImportCard extends ConsumerWidget {
  const _ImportCard({required this.state});

  final PrintingBackupState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.printingBackupImportSection,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            FilledButton.icon(
              icon: const Icon(Icons.upload_outlined),
              label: Text(l10n.printingBackupImportButton),
              onPressed: state.isImporting
                  ? null
                  : () => _onImport(context, ref),
            ),
            if (state.isImporting) ...[
              const SizedBox(height: HoomiSpacing.md),
              Row(
                children: [
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(l10n.printingBackupImporting),
                ],
              ),
            ],
            if (state.importStatus == PrintingBackupImportStatus.failure) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                _failureMessage(context, l10n),
                style: TextStyle(color: colors.danger),
              ),
            ],
            if (state.importStatus == PrintingBackupImportStatus.success &&
                state.lastImport != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.printingBackupImportSuccess(state.lastImport!.imported),
                style: TextStyle(color: colors.accent),
              ),
              if (state.lastImport!.skipped > 0)
                Text(
                  l10n.printingBackupImportSkipped(state.lastImport!.skipped),
                ),
              if (state.lastImport!.errors.isNotEmpty)
                Text(
                  l10n.printingBackupImportErrors(
                    state.lastImport!.errors.length,
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  String _failureMessage(BuildContext context, AppLocalizations l10n) {
    final err = state.importError;
    if (err is StateError && err.message.contains('25 MiB')) {
      return l10n.printingBackupFileTooLarge;
    }
    return l10n.printingBackupImportFailed;
  }

  Future<void> _onImport(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null ||
        result.files.isEmpty ||
        result.files.single.path == null) {
      return;
    }
    final file = File(result.files.single.path!);
    if (!context.mounted) return;

    final preview = PrintingBackupController.previewFromBytes(
      await file.readAsBytes(),
    );

    if (!context.mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.printingBackupImportConfirmTitle),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.printingBackupImportConfirmBody(preview.total)),
              const SizedBox(height: HoomiSpacing.md),
              if (preview.filaments > 0)
                Text(l10n.printingBackupPreviewFilaments(preview.filaments)),
              if (preview.spools > 0)
                Text(l10n.printingBackupPreviewSpools(preview.spools)),
              if (preview.printJobs > 0)
                Text(l10n.printingBackupPreviewPrintJobs(preview.printJobs)),
              if (preview.manufacturers > 0)
                Text(
                  l10n.printingBackupPreviewManufacturers(
                    preview.manufacturers,
                  ),
                ),
              if (preview.extraFieldDefs > 0)
                Text(
                  l10n.printingBackupPreviewExtraFieldDefs(
                    preview.extraFieldDefs,
                  ),
                ),
              if (preview.hasSettings) Text(l10n.printingBackupPreviewSettings),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.printingBackupImportCta),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await ref
        .read(printingBackupControllerProvider.notifier)
        .importBackup(file);
  }
}
