import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'qr_label_exporter.dart';

enum _LabelAction { save, share, print }

/// Opens the item's QR label in a glass sheet (centred dialog from 900 px).
Future<void> showQrLabelSheet(
  BuildContext context, {
  required String itemId,
  required String itemName,
}) {
  return showGlassSheet<void>(
    context,
    title: AppLocalizations.of(context)!.qrLabelTitle,
    builder: (_) => QrLabelSheet(itemId: itemId, itemName: itemName),
  );
}

class QrLabelSheet extends StatefulWidget {
  const QrLabelSheet({super.key, required this.itemId, required this.itemName});

  final String itemId;
  final String itemName;

  @override
  State<QrLabelSheet> createState() => _QrLabelSheetState();
}

class _QrLabelSheetState extends State<QrLabelSheet> {
  final _boundaryKey = GlobalKey();
  final _shareButtonKey = GlobalKey();
  final _exporter = const QrLabelExporter();
  _LabelAction? _running;

  String get _fileName =>
      QrLabelExporter.fileNameFor(widget.itemName, widget.itemId);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final data = QrLabelExporter.payloadFor(widget.itemId);

    // The glass sheet frame draws the title and scrolls this column.
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: RepaintBoundary(
                key: _boundaryKey,
                // The label is always printed black-on-white, whatever the
                // app theme.
                child: Container(
                  width: 232,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(g.radius),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Semantics(
                        label: l10n.qrCodeSemantic(widget.itemName),
                        image: true,
                        child: QrImageView(
                          data: data,
                          size: 200,
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.itemName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        textScaler: TextScaler.noScaling,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SelectableText(
              data,
              textAlign: TextAlign.center,
              textDirection: TextDirection.ltr,
              style: hText(context, 13, color: g.inkMuted),
            ),
            const SizedBox(height: 18),
            // Wrap, not a Row of Expanded: three translated labels side by
            // side squeeze to one letter per line on narrow phones.
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 10,
              children: [
                if (QrLabelExporter.canSaveToGallery)
                  _ActionButton(
                    label: l10n.qrLabelSaveToGallery,
                    icon: Icons.save_alt_rounded,
                    running: _running == _LabelAction.save,
                    onPressed: _running == null ? _saveToGallery : null,
                  ),
                _ActionButton(
                  key: _shareButtonKey,
                  label: l10n.qrLabelShare,
                  icon: Icons.share_rounded,
                  running: _running == _LabelAction.share,
                  onPressed: _running == null ? _share : null,
                ),
                _ActionButton(
                  label: l10n.scannerQrLabelPrint,
                  icon: Icons.print_rounded,
                  running: _running == _LabelAction.print,
                  onPressed: _running == null ? _print : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _run(
    _LabelAction action,
    Future<void> Function() task, {
    required String errorMessage,
    String? successMessage,
  }) async {
    // The root navigator outlives the sheet; toasts show above it.
    final navigatorContext = Navigator.of(context, rootNavigator: true).context;
    setState(() => _running = action);
    try {
      await task();
      if (successMessage != null && navigatorContext.mounted) {
        showHToast(navigatorContext, successMessage);
      }
    } catch (e, st) {
      printError(e, st, '[QrLabelSheet] ${action.name} failed');
      if (navigatorContext.mounted) {
        showHToast(navigatorContext, errorMessage, icon: Icons.error_rounded);
      }
    } finally {
      if (mounted) setState(() => _running = null);
    }
  }

  Future<void> _saveToGallery() {
    final l10n = AppLocalizations.of(context)!;
    return _run(
      _LabelAction.save,
      () => _exporter.saveToGallery(_boundaryKey, _fileName),
      successMessage: l10n.qrLabelSaveSuccess,
      errorMessage: l10n.qrLabelSaveError,
    );
  }

  Future<void> _share() {
    final l10n = AppLocalizations.of(context)!;
    final box =
        _shareButtonKey.currentContext?.findRenderObject() as RenderBox?;
    final origin = box != null && box.hasSize
        ? box.localToGlobal(Offset.zero) & box.size
        : null;
    return _run(
      _LabelAction.share,
      () => _exporter.share(
        _boundaryKey,
        fileName: _fileName,
        subject: l10n.scannerQrLabelShareSubject(widget.itemName),
        sharePositionOrigin: origin,
      ),
      errorMessage: l10n.qrLabelShareError,
    );
  }

  Future<void> _print() {
    final l10n = AppLocalizations.of(context)!;
    return _run(
      _LabelAction.print,
      () => _exporter.printLabel(_boundaryKey, _fileName),
      errorMessage: l10n.scannerQrLabelPrintError,
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.running,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final bool running;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return HButton.glass(
      icon: running ? Icons.hourglass_top_rounded : icon,
      label: label,
      onPressed: onPressed,
    );
  }
}
