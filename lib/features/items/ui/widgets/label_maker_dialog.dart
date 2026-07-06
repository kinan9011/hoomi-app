import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/logging/logs.dart';
import '../../../../l10n/app_localizations.dart';

/// Vue `LabelMaker` parity — opens a dialog showing the PNG label backend
/// generates, with actions to Print (browser print dialog via PDF) or
/// Download PNG (shares the file out via the platform share sheet).
///
/// Backend: `GET /api/v1/labelmaker/item/{id}` returns a PNG (auth-gated by
/// `labels:view`). For assetId-backed items the caller can build the URL via
/// [LabelMakerDialog.forAsset].
class LabelMakerDialog extends ConsumerStatefulWidget {
  const LabelMakerDialog._({
    required this.labelPath,
    required this.title,
  });

  final String labelPath;
  final String title;

  static Future<void> show(
    BuildContext context, {
    required String labelPath,
    required String title,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => LabelMakerDialog._(labelPath: labelPath, title: title),
    );
  }

  @override
  ConsumerState<LabelMakerDialog> createState() => _LabelMakerDialogState();
}

class _LabelMakerDialogState extends ConsumerState<LabelMakerDialog> {
  Uint8List? _bytes;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final dio = ref.read(dioProvider);
      final resp = await dio.get<List<int>>(
        widget.labelPath,
        options: Options(responseType: ResponseType.bytes),
      );
      final data = resp.data;
      if (!mounted) return;
      if (data == null) {
        setState(() => _error = StateError('empty response'));
        return;
      }
      setState(() {
        _bytes = Uint8List.fromList(data);
        _error = null;
      });
    } catch (e) {
      printLog('[LabelMakerDialog] load failed: $e');
      if (!mounted) return;
      setState(() => _error = e);
    }
  }

  Future<void> _print() async {
    final bytes = _bytes;
    if (bytes == null) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      await Printing.layoutPdf(
        name: widget.title,
        onLayout: (PdfPageFormat format) async {
          final doc = pw.Document();
          doc.addPage(
            pw.Page(
              pageFormat: format,
              build: (_) => pw.Center(
                child: pw.Image(pw.MemoryImage(bytes), fit: pw.BoxFit.contain),
              ),
            ),
          );
          return doc.save();
        },
      );
    } catch (e) {
      printLog('[LabelMakerDialog] print failed: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.qrPrintError)),
      );
    }
  }

  Future<void> _download() async {
    final bytes = _bytes;
    if (bytes == null) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/label-${widget.title}.png');
      await file.writeAsBytes(bytes, flush: true);
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'image/png')],
        text: widget.title,
      );
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.labelMakerDownloadSuccess)),
      );
    } catch (e) {
      printLog('[LabelMakerDialog] download failed: $e');
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.labelMakerDownloadError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.labelMakerDialogTitle),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.labelMakerDialogDescription,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            AspectRatio(
              aspectRatio: 1,
              child: _bytes != null
                  ? Image.memory(_bytes!, fit: BoxFit.contain)
                  : _error != null
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                              l10n.labelMakerLoadError,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : const Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _bytes == null ? null : _download,
          child: Text(l10n.labelMakerDownloadAction),
        ),
        FilledButton(
          onPressed: _bytes == null ? null : _print,
          child: Text(l10n.labelMakerPrintAction),
        ),
      ],
    );
  }
}
