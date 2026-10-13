import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_repository.dart';
import '../../models/printing_models.dart';

/// Lightweight auto-loaded widget that shows recent print jobs attributable
/// to [printer]. Filter priority: `printerId == printer.id` then
/// `printerName == printer.name` (covers both auto-tracked Moonraker jobs
/// and older manual entries).
///
/// Source of jobs: `fetchSpoolJobs(spoolId)` for the printer's active spool
/// (1-spool-per-printer typical case — see phase 98 plan).
class PrintingPrinterAutoJobsSection extends ConsumerStatefulWidget {
  const PrintingPrinterAutoJobsSection({super.key, required this.printer});

  final PrinterOut printer;

  @override
  ConsumerState<PrintingPrinterAutoJobsSection> createState() =>
      _PrintingPrinterAutoJobsSectionState();
}

class _PrintingPrinterAutoJobsSectionState
    extends ConsumerState<PrintingPrinterAutoJobsSection> {
  late Future<List<PrintJobOut>> _future;

  @override
  void initState() {
    super.initState();
    _future = _loadJobs();
  }

  @override
  void didUpdateWidget(covariant PrintingPrinterAutoJobsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.printer.activeSpoolId != widget.printer.activeSpoolId) {
      setState(() => _future = _loadJobs());
    }
  }

  Future<List<PrintJobOut>> _loadJobs() async {
    final repo = ref.read(printingRepositoryProvider);
    final activeSpoolId = widget.printer.activeSpoolId;
    if (activeSpoolId == null || activeSpoolId.isEmpty) {
      return const <PrintJobOut>[];
    }
    final all = await repo.fetchSpoolJobs(activeSpoolId, limit: 50);
    final printerId = widget.printer.id;
    final printerName = widget.printer.name;
    return all
        .where(
          (j) =>
              j.printerId == printerId ||
              (printerName.isNotEmpty && j.printerName == printerName),
        )
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final muted = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: Theme.of(context).extension<HoomiColors>()!.inkMuted,
    );
    return FutureBuilder<List<PrintJobOut>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: LinearProgressIndicator(),
          );
        }
        if (snapshot.hasError) {
          return Row(
            children: [
              Expanded(
                child: Text(l10n.printingPrinterAutoJobsError, style: muted),
              ),
              TextButton(
                onPressed: () => setState(() => _future = _loadJobs()),
                child: Text(l10n.retry),
              ),
            ],
          );
        }
        final jobs = snapshot.data ?? const <PrintJobOut>[];
        if (jobs.isEmpty) {
          return Text(l10n.printingPrinterAutoJobsEmpty, style: muted);
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: jobs.take(8).map(_JobTile.new).toList(),
        );
      },
    );
  }
}

class _JobTile extends StatelessWidget {
  const _JobTile(this.job);

  final PrintJobOut job;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        children: [
          Icon(
            job.source == 'moonraker' ? Icons.auto_awesome : Icons.history,
            size: 18,
            color: job.source == 'moonraker' ? colors.accent : colors.inkMuted,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job.name.isEmpty ? l10n.printingJobUntitled : job.name,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '$printedAt · $weight g · $status',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
