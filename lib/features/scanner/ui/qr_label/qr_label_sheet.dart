import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'qr_label_exporter.dart';

enum _LabelAction { save, share, print }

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
    final theme = Theme.of(context);
    final data = QrLabelExporter.payloadFor(widget.itemId);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.lg,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.qrLabelTitle,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Center(
                child: RepaintBoundary(
                  key: _boundaryKey,
                  // The label is always printed black-on-white, whatever the
                  // app theme.
                  child: Container(
                    width: 232,
                    color: Colors.white,
                    padding: const EdgeInsets.all(HoomiSpacing.md),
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
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          widget.itemName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          textScaler: TextScaler.noScaling,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              SelectableText(
                data,
                textAlign: TextAlign.center,
                textDirection: TextDirection.ltr,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              // Wrap, not a Row of Expanded: three translated labels side by
              // side squeeze to one letter per line on narrow phones.
              Wrap(
                alignment: WrapAlignment.center,
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                children: [
                  if (QrLabelExporter.canSaveToGallery)
                    _ActionButton(
                      label: l10n.qrLabelSaveToGallery,
                      icon: Icons.save_alt,
                      running: _running == _LabelAction.save,
                      onPressed: _running == null ? _saveToGallery : null,
                    ),
                  _ActionButton(
                    key: _shareButtonKey,
                    label: l10n.qrLabelShare,
                    icon: Icons.share,
                    running: _running == _LabelAction.share,
                    onPressed: _running == null ? _share : null,
                  ),
                  _ActionButton(
                    label: l10n.scannerQrLabelPrint,
                    icon: Icons.print_outlined,
                    running: _running == _LabelAction.print,
                    onPressed: _running == null ? _print : null,
                  ),
                ],
              ),
            ],
          ),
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
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _running = action);
    try {
      await task();
      if (successMessage != null) {
        messenger.showSnackBar(SnackBar(content: Text(successMessage)));
      }
    } catch (e, st) {
      printError(e, st, '[QrLabelSheet] ${action.name} failed');
      messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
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
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(minimumSize: const Size(48, 48)),
      icon: running
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(icon),
      label: Text(label, textAlign: TextAlign.center),
    );
  }
}
