import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';

/// Maps a raw printer status string (the value emitted by the backend in
/// `PrinterOut.status`) to the localized status label. Centralized so list
/// rows, detail cards, and any future status surface stay in sync.
String localizedPrinterStatus(String status, AppLocalizations l10n) {
  switch (status) {
    case 'ready':
      return l10n.printingPrinterStatusReady;
    case 'connecting':
      return l10n.printingPrinterStatusConnecting;
    case 'printing':
      return l10n.printingPrinterStatusPrinting;
    case 'paused':
      return l10n.printingPrinterStatusPaused;
    case 'error':
      return l10n.printingPrinterStatusError;
    case 'disconnected':
    default:
      return l10n.printingPrinterStatusDisconnected;
  }
}

/// Tone of a printer status: ready ok, connecting/paused warn, printing
/// info, error danger. Null (disconnected or unknown) means a quiet neutral
/// pill. The one mapping for every printer status surface.
HTone? printerStatusTone(String status) => switch (status) {
  'ready' => HTone.ok,
  'connecting' || 'paused' => HTone.warn,
  'printing' => HTone.info,
  'error' => HTone.danger,
  _ => null,
};

/// Leading icon of a printer status pill (used where the pill shows one).
IconData printerStatusIcon(String status) => switch (status) {
  'printing' => Icons.autorenew_rounded,
  'ready' => Icons.check_circle_rounded,
  'connecting' || 'paused' => Icons.pause_circle_rounded,
  'error' => Icons.error_rounded,
  _ => Icons.link_off_rounded,
};

/// Status pill shared by the printing root, the printer list row and the
/// detail header (tone from [printerStatusTone]); [showIcon] adds the
/// [printerStatusIcon] the root's printer rows use.
class PrinterStatusPill extends StatelessWidget {
  const PrinterStatusPill({
    super.key,
    required this.status,
    this.showIcon = false,
  });

  final String status;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final label = localizedPrinterStatus(status, AppLocalizations.of(context)!);
    final tone = printerStatusTone(status);
    final icon = showIcon ? printerStatusIcon(status) : null;
    if (tone != null) return HPill(label: label, tone: tone, icon: icon);
    final g = context.glass;
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(icon == null ? 10 : 8, 4, 10, 4),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: g.inkMuted),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(
                context,
                12.5,
                weight: FontWeight.w700,
                color: g.inkMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Activity bar for a running print, shared by the printing root's printer
/// rows and the printer detail header. `PrinterOut` and `PrintJobOut` carry
/// no progress fraction, so this is indeterminate rather than a made-up
/// `HBar` value (D8); it holds still under reduce motion.
class PrintProgressBar extends StatelessWidget {
  const PrintProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Semantics(
      label: AppLocalizations.of(context)!.printingHomePrintInProgress,
      child: TickerMode(
        enabled: !MediaQuery.disableAnimationsOf(context),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            minHeight: 8,
            color: g.modTone(HoomiModule.printing.hue).fg,
            backgroundColor: g.hair,
          ),
        ),
      ),
    );
  }
}
