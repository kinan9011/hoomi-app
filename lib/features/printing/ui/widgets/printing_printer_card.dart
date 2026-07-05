import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import '../printer_status_label.dart';

/// Compact representation of a single printer — used by the detail screen
/// header. Status chip is colored via the same mapping the list screen uses.
class PrintingPrinterCard extends StatelessWidget {
  const PrintingPrinterCard({
    super.key,
    required this.printer,
    this.onTap,
  });

  final PrinterOut printer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final statusColor = _statusColor(printer.status, colors);
    final statusLabel = localizedPrinterStatus(printer.status, l10n);

    return HoomiCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.precision_manufacturing, color: colors.accent),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  printer.name.isEmpty ? '—' : printer.name,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            printer.moonrakerUrl.isEmpty ? '—' : printer.moonrakerUrl,
            style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                  vertical: HoomiSpacing.xs - 2,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                ),
                child: Text(
                  statusLabel,
                  style: textTheme.labelSmall?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Icon(
                printer.enabled
                    ? Icons.toggle_on_outlined
                    : Icons.toggle_off_outlined,
                size: 18,
                color: printer.enabled ? colors.success : colors.inkMuted,
              ),
            ],
          ),
          if (printer.lastError.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              printer.lastError,
              style: textTheme.bodySmall?.copyWith(color: colors.danger),
            ),
          ],
        ],
      ),
    );
  }
}

Color _statusColor(String status, HoomiColors colors) {
  switch (status) {
    case 'ready':
      return colors.success;
    case 'connecting':
    case 'paused':
      return colors.warning;
    case 'printing':
      return colors.accent;
    case 'error':
      return colors.danger;
    case 'disconnected':
    default:
      return colors.inkMuted;
  }
}
