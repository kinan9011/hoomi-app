import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

enum ScanNotFoundAction { addItem, scanAgain }

/// Shows [ScanNotFoundSheet] and resolves with the action the user picked
/// (`null` when dismissed). The caller navigates — never the sheet — so no
/// BuildContext is used after the sheet route is gone.
Future<ScanNotFoundAction?> showScanNotFoundSheet(
  BuildContext context, {
  required String rawValue,
  bool unavailable = false,
}) {
  return showModalBottomSheet<ScanNotFoundAction>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) =>
        ScanNotFoundSheet(rawValue: rawValue, unavailable: unavailable),
  );
}

/// Result sheet for a code that did not resolve.
///
/// * `unavailable == false` — an unknown product barcode: offer to create an
///   item with the barcode prefilled.
/// * `unavailable == true` — a Hoomi item/asset label that is not in the
///   current collection (deleted, or from another collection): creating a
///   new item from it would be wrong, so only "scan again" is offered.
class ScanNotFoundSheet extends StatelessWidget {
  const ScanNotFoundSheet({
    super.key,
    required this.rawValue,
    this.unavailable = false,
  });

  final String rawValue;
  final bool unavailable;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final navigator = Navigator.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.lg,
        0,
        HoomiSpacing.lg,
        HoomiSpacing.lg,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                unavailable ? Icons.link_off : Icons.search_off_outlined,
                size: 48,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                unavailable
                    ? l10n.scannerUnavailableTitle
                    : l10n.scanNotFoundTitle,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                unavailable
                    ? l10n.scannerUnavailableBody
                    : l10n.scanNotFoundBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.md),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.sm),
                  child: Column(
                    children: [
                      Text(
                        l10n.scanNotFoundScannedCodeLabel,
                        style: theme.textTheme.labelMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      // Codes are LTR data even in an RTL locale.
                      SelectableText(
                        rawValue,
                        maxLines: 3,
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              if (!unavailable) ...[
                FilledButton.icon(
                  onPressed: () => navigator.pop(ScanNotFoundAction.addItem),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.scanAddItemButton),
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              OutlinedButton.icon(
                onPressed: () => navigator.pop(ScanNotFoundAction.scanAgain),
                icon: const Icon(Icons.qr_code_scanner),
                label: Text(l10n.scannerScanAgain),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
