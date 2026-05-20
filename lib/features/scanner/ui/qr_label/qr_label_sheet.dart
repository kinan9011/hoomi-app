import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'qr_label_exporter.dart';

class QrLabelSheet extends StatefulWidget {
  const QrLabelSheet({super.key, required this.itemId, required this.itemName});

  final String itemId;
  final String itemName;

  @override
  State<QrLabelSheet> createState() => _QrLabelSheetState();
}

class _QrLabelSheetState extends State<QrLabelSheet> {
  final _boundaryKey = GlobalKey();
  final _exporter = const QrLabelExporter();
  bool _saving = false;
  bool _sharing = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = 'hoomi://item/${widget.itemId}';

    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: theme.colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Text(l10n.qrLabelTitle, style: theme.textTheme.headlineSmall),
          const SizedBox(height: HoomiSpacing.lg),
          RepaintBoundary(
            key: _boundaryKey,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Semantics(
                    label: l10n.qrCodeSemantic(widget.itemName),
                    child: QrImageView(
                      data: data,
                      size: 200,
                      backgroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    widget.itemName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            data,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: HoomiSpacing.lg),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _saving ? null : _saveToGallery,
                  icon: _saving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save_alt),
                  label: Text(l10n.qrLabelSaveToGallery),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _sharing ? null : _share,
                  icon: _sharing
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.share),
                  label: Text(l10n.qrLabelShare),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
      ),
    );
  }

  Future<void> _saveToGallery() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _saving = true);
    try {
      await _exporter.saveToGallery(_boundaryKey);
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.qrLabelSaveSuccess)));
    } catch (e) {
      printLog('[QrLabelSheet] _saveToGallery failed: $e');
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.qrLabelSaveError)));
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _share() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _sharing = true);
    try {
      await _exporter.share(_boundaryKey, widget.itemName);
    } catch (e) {
      printLog('[QrLabelSheet] _share failed: $e');
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.qrLabelShareError)));
    } finally {
      if (mounted) {
        setState(() => _sharing = false);
      }
    }
  }
}
