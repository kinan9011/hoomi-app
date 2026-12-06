import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_repository.dart';
import '../../models/printing_models.dart';
import 'printing_job_tile.dart';

/// Jobs attributable to a printer: `printerId == id`, else `printerName ==
/// name` (covers both auto-tracked Moonraker jobs and older manual entries).
/// Read from the printer's active spool (1-spool-per-printer typical case —
/// see phase 98 plan). One fetch feeds the detail's current-job card and the
/// auto-tracked jobs list.
typedef PrinterJobsKey = ({String id, String name, String? spoolId});

final printerJobsProvider = FutureProvider.autoDispose
    .family<List<PrintJobOut>, PrinterJobsKey>((ref, p) async {
      final spoolId = p.spoolId;
      if (spoolId == null || spoolId.isEmpty) return const <PrintJobOut>[];
      final all = await ref
          .read(printingRepositoryProvider)
          .fetchSpoolJobs(spoolId, limit: 50);
      return all
          .where(
            (j) =>
                j.printerId == p.id ||
                (p.name.isNotEmpty && j.printerName == p.name),
          )
          .toList(growable: false);
    });

/// [printerJobsProvider] key of [printer].
PrinterJobsKey printerJobsKey(PrinterOut printer) =>
    (id: printer.id, name: printer.name, spoolId: printer.activeSpoolId);

/// The running job of a printing [printer], from [jobs]. Null when none.
PrintJobOut? currentPrintJob(PrinterOut printer, List<PrintJobOut> jobs) {
  if (printer.status != 'printing') return null;
  return jobs.where((j) => j.status == 'in_progress').firstOrNull;
}

/// Lightweight auto-loaded widget that shows recent print jobs attributable
/// to [printer] (see [printerJobsProvider]).
class PrintingPrinterAutoJobsSection extends ConsumerWidget {
  const PrintingPrinterAutoJobsSection({super.key, required this.printer});

  final PrinterOut printer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final muted = hText(context, 14, color: context.glass.inkMuted);
    final key = printerJobsKey(printer);
    return ref
        .watch(printerJobsProvider(key))
        .when(
          skipError: true,
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: LinearProgressIndicator(),
          ),
          error: (_, _) => Row(
            children: [
              Expanded(
                child: Text(l10n.printingPrinterAutoJobsError, style: muted),
              ),
              TextButton(
                onPressed: () => ref.invalidate(printerJobsProvider(key)),
                child: Text(l10n.retry),
              ),
            ],
          ),
          data: (jobs) => jobs.isEmpty
              ? Text(l10n.printingPrinterAutoJobsEmpty, style: muted)
              : GlassList(children: jobs.take(8).map(_JobTile.new).toList()),
        );
  }
}

class _JobTile extends StatelessWidget {
  const _JobTile(this.job);

  final PrintJobOut job;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final printedAt = job.printedAt != null
        ? DateFormat.MMMd(locale).add_Hm().format(job.printedAt!.toLocal())
        : '—';
    final weight = NumberFormat.decimalPattern(
      locale,
    ).format(job.weightUsed.round());
    final status = switch (job.status) {
      'completed' => l10n.printingJobStatusCompleted,
      'failed' => l10n.printingJobStatusFailed,
      'cancelled' => l10n.printingJobStatusCancelled,
      'in_progress' => l10n.printingJobStatusInProgress,
      _ => job.status,
    };
    // `moonraker` is the legacy value; every integration now sends `auto_track`.
    final auto = job.source == 'auto_track' || job.source == 'moonraker';
    return HRow(
      leading: Icon(
        auto ? Icons.auto_awesome : Icons.history,
        size: 22,
        color: auto ? g.accent : g.inkMuted,
      ),
      title: Text(job.name.isEmpty ? l10n.printingJobUntitled : job.name),
      subtitle: job.reviewReason == null
          ? Text('$printedAt · $weight g · $status')
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$printedAt · $weight g · $status'),
                const SizedBox(height: 6),
                PrintingJobReviewBadge(reason: job.reviewReason!),
              ],
            ),
    );
  }
}
