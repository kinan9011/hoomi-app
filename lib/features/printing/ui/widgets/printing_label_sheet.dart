import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_repository.dart';

/// Show the per-spool label preview sheet (Phase 92).
///
/// Fetches the PNG label bytes for [spoolId], renders a preview, and
/// offers **Save** (file picker on desktop, share sheet on mobile) and
/// **Print** (host's default printer via `?print=true`).
Future<void> showPrintingLabelSheet(
  BuildContext context,
  WidgetRef ref,
  String spoolId,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => PrintingLabelSheet(spoolId: spoolId),
  );
}

class PrintingLabelSheet extends ConsumerStatefulWidget {
  const PrintingLabelSheet({super.key, required this.spoolId});

  final String spoolId;

  @override
  ConsumerState<PrintingLabelSheet> createState() => _PrintingLabelSheetState();
}

class _PrintingLabelSheetState extends ConsumerState<PrintingLabelSheet> {
  Future<Uint8List>? _fetchFuture;
  bool _printing = false;

  @override
  void initState() {
    super.initState();
    _fetchFuture = ref
        .read(printingRepositoryProvider)
        .fetchSpoolLabel(widget.spoolId);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.printingSpoolLabelTitle,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: HoomiSpacing.md),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 360),
              child: FutureBuilder<Uint8List>(
                future: _fetchFuture,
                builder: (ctx, snap) {
                  if (snap.connectionState != ConnectionState.done) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: HoomiSpacing.sm),
                          Text(l10n.printingSpoolLabelLoading),
                        ],
                      ),
                    );
                  }
                  if (snap.hasError ||
                      snap.data == null ||
                      snap.data!.isEmpty) {
                    return Center(
                      child: Text(
                        l10n.printingSpoolLabelLoadError,
                        style: TextStyle(color: colors.danger),
                      ),
                    );
                  }
                  return InteractiveViewer(
                    minScale: 0.5,
                    maxScale: 4,
                    child: Image.memory(snap.data!, fit: BoxFit.contain),
                  );
                },
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.save_outlined),
                    label: Text(l10n.printingSpoolLabelSave),
                    onPressed: _printing ? null : _onSave,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: FilledButton.icon(
                    icon: _printing
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.print_outlined),
                    label: Text(l10n.printingSpoolLabelPrint),
                    onPressed: _printing ? null : _onPrint,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<Uint8List?> _bytes() async {
    final snap = await _fetchFuture;
    if (snap == null || snap.isEmpty) return null;
    return snap;
  }

  Future<void> _onSave() async {
    final l10n = AppLocalizations.of(context)!;
    final bytes = await _bytes();
    if (bytes == null || !mounted) return;

    final filename = 'spool-${widget.spoolId}-label.png';

    try {
      final isDesktop =
          !kIsWeb &&
          (Platform.isMacOS || Platform.isWindows || Platform.isLinux);
      if (isDesktop) {
        await FilePicker.platform.saveFile(
          dialogTitle: l10n.printingSpoolLabelSave,
          fileName: filename,
          bytes: bytes,
        );
        return;
      }
      final dir = await getTemporaryDirectory();
      final tempFile = File(p.join(dir.path, filename));
      await tempFile.writeAsBytes(bytes, flush: true);
      if (!mounted) return;
      await Share.shareXFiles([
        XFile(tempFile.path),
      ], subject: l10n.printingSpoolLabelSave);
    } catch (e) {
      printLog('[PrintingLabelSheet] save failed: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.printingSpoolLabelSaveError)));
    }
  }

  Future<void> _onPrint() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _printing = true);
    try {
      await ref
          .read(printingRepositoryProvider)
          .fetchSpoolLabel(widget.spoolId, print: true);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.printingSpoolLabelPrintSent)));
    } catch (e) {
      printLog('[PrintingLabelSheet] print failed: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.printingSpoolLabelPrintError)),
      );
    } finally {
      if (mounted) setState(() => _printing = false);
    }
  }
}
