import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/logging/logs.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';

/// Vue `LabelMaker` parity — dialog with two tabs:
/// - QR code: generated locally from [qrPayload] (assetId or item id).
/// - Label: PNG fetched from backend `GET /api/v1/labelmaker/...`.
///
/// Both tabs share Print / Download PNG actions that act on the active tab.
class LabelMakerDialog extends ConsumerStatefulWidget {
  const LabelMakerDialog._({
    required this.qrPayload,
    required this.title,
    required this.labelPath,
  });

  /// Value encoded in the QR code (assetId if present, otherwise item id).
  final String qrPayload;

  /// Human title shown in the dialog header and used as filename / share text.
  final String title;

  /// Backend route returning the PNG label, e.g.
  /// `/api/v1/labelmaker/item/{id}` or `/api/v1/labelmaker/asset/{id}`.
  final String labelPath;

  static Future<void> show(
    BuildContext context, {
    required String qrPayload,
    required String title,
    required String labelPath,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => LabelMakerDialog._(
        qrPayload: qrPayload,
        title: title,
        labelPath: labelPath,
      ),
    );
  }

  @override
  ConsumerState<LabelMakerDialog> createState() => _LabelMakerDialogState();
}

class _LabelMakerDialogState extends ConsumerState<LabelMakerDialog>
    with TickerProviderStateMixin {
  Uint8List? _labelBytes;
  Object? _labelError;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(() {
        if (mounted) setState(() {});
      });
    _loadLabel();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<Uint8List?> _generateQrBytes() async {
    final painter = QrPainter(
      data: widget.qrPayload,
      version: QrVersions.auto,
      errorCorrectionLevel: QrErrorCorrectLevel.M,
    );
    final imageData = await painter.toImageData(200);
    return imageData?.buffer.asUint8List();
  }

  Future<void> _loadLabel() async {
    try {
      final dio = ref.read(dioProvider);
      final resp = await dio.get<List<int>>(
        widget.labelPath,
        options: Options(responseType: ResponseType.bytes),
      );
      final data = resp.data;
      if (!mounted) return;
      if (data == null) {
        setState(() => _labelError = StateError('empty response'));
        return;
      }
      setState(() {
        _labelBytes = Uint8List.fromList(data);
        _labelError = null;
      });
    } catch (e) {
      printLog('[LabelMakerDialog] load failed: $e');
      if (!mounted) return;
      setState(() => _labelError = e);
    }
  }

  Future<Uint8List?> _activeBytes() async {
    return _tabController.index == 0 ? _generateQrBytes() : _labelBytes;
  }

  Future<void> _print() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final bytes = await _activeBytes();
    if (bytes == null) return;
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
      messenger.showSnackBar(SnackBar(content: Text(l10n.qrPrintError)));
    }
  }

  Future<void> _download() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final bytes = await _activeBytes();
    if (bytes == null) return;
    try {
      // In-memory XFile: works on web too, and the item name never becomes
      // part of a filesystem path (a "/" in it used to break the save).
      final safeName = widget.title
          .replaceAll(RegExp(r'[^\w\- ]+', unicode: true), '_')
          .trim();
      final result = await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              bytes,
              mimeType: 'image/png',
              name: 'label-${safeName.isEmpty ? 'item' : safeName}.png',
            ),
          ],
          text: widget.title,
        ),
      );
      if (result.status == ShareResultStatus.dismissed) return;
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
      title: Text(
        l10n.labelMakerDialogTitle,
        style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
        textAlign: TextAlign.center,
      ),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),
              TabBar(
                controller: _tabController,
                tabs: [
                  Tab(text: l10n.qrLabelTitle),
                  Tab(text: l10n.labelTabLabel),
                ],
              ),
              const SizedBox(height: 12),
              AspectRatio(
                aspectRatio: 1,
                child: IndexedStack(
                  index: _tabController.index,
                  children: [_buildQrTab(), _buildLabelTab()],
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _download,
          child: Text(l10n.labelMakerDownloadAction),
        ),
        FilledButton(
          onPressed: _print,
          child: Text(l10n.labelMakerPrintAction),
        ),
      ],
    );
  }

  Widget _buildQrTab() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          QrImageView(
            data: widget.qrPayload,
            size: 180,
            backgroundColor: Colors.white,
          ),
          const SizedBox(height: 8),
          SelectableText(
            widget.qrPayload,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildLabelTab() {
    final l10n = AppLocalizations.of(context)!;
    final bytes = _labelBytes;
    if (bytes != null) {
      return Center(child: Image.memory(bytes, fit: BoxFit.contain));
    }
    if (_labelError != null) {
      return ErrorView(
        message: l10n.labelMakerLoadError,
        onRetry: _loadLabel,
        retryLabel: l10n.commonRetry,
      );
    }
    return const LoadingView();
  }
}
