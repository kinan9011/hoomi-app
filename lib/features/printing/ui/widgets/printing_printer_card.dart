import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import '../printer_status_label.dart';

/// Header of the printer detail screen (`HeroTitle`): name, Moonraker URL,
/// status and monitoring pills, the last error as a danger banner, and, while
/// the printer is printing, the running job with an activity bar.
class PrintingPrinterCard extends StatelessWidget {
  const PrintingPrinterCard({super.key, required this.printer, this.job});

  final PrinterOut printer;

  /// The `in_progress` job on this printer, when one is known.
  final PrintJobOut? job;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final printing = printer.status == 'printing';
    final loaded = printer.activeSpoolName.isNotEmpty
        ? l10n.printingPrinterLoadedSpool(printer.activeSpoolName)
        : l10n.printingPrinterNoActiveSpool;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HeroTitle(
          title: printer.name.isEmpty ? '—' : printer.name,
          subtitle: printer.moonrakerUrl.isEmpty ? '—' : printer.moonrakerUrl,
          chips: [
            PrinterStatusPill(status: printer.status),
            if (printer.enabled)
              HPill(
                label: l10n.printingPrinterToggleMonitoring,
                tone: HTone.ok,
                icon: Icons.visibility_outlined,
              ),
          ],
        ),
        if (printing)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    job == null || job!.name.isEmpty ? loaded : job!.name,
                    style: hText(context, 16, weight: FontWeight.w700),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  const PrintProgressBar(),
                ],
              ),
            ),
          ),
        if (printer.lastError.isNotEmpty)
          HBanner(
            tone: HTone.danger,
            icon: Icons.error_outline_rounded,
            title: printer.lastError,
          ),
      ],
    );
  }
}
