import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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
        .where((j) =>
            j.printerId == printerId ||
            (printerName.isNotEmpty && j.printerName == printerName))
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<PrintJobOut>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: LinearProgressIndicator(),
          );
        }
        final jobs = snapshot.data ?? const <PrintJobOut>[];
        if (jobs.isEmpty) {
          return Text(
            'No auto-tracked jobs yet for this printer.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context)
                      .extension<HoomiColors>()!
                      .inkMuted,
                ),
          );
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
    final printedAt = job.printedAt != null
        ? DateFormat('MMM d, HH:mm').format(job.printedAt!)
        : '—';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
                  job.name.isEmpty ? 'Untitled job' : job.name,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '$printedAt · ${job.weightUsed.toStringAsFixed(0)}g · ${job.status}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}