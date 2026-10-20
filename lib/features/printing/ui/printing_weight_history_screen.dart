import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/printing_weight_history_controller.dart';
import '../models/printing_models.dart';

/// Paginated weight-history view for a single spool.
///
/// Newest first, server-ordered. "Load more" footer appends pages
/// until the server returns a short page.
class PrintingWeightHistoryScreen extends ConsumerWidget {
  const PrintingWeightHistoryScreen({super.key, required this.spoolId});

  final String spoolId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingWeightHistoryControllerProvider(spoolId));
    final notifier = ref.read(
      printingWeightHistoryControllerProvider(spoolId).notifier,
    );

    // Every state keeps the bar with Back.
    Widget frame(Widget child) => Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(
        context,
        title: l10n.printingWeightHistoryTitle,
        actions: const [],
      ),
      body: SafeArea(child: child),
    );

    if (state.status == PrintingWeightHistoryStatus.loading &&
        state.entries.isEmpty) {
      return frame(LoadingView(message: l10n.printingWeightHistoryLoading));
    }

    if (state.status == PrintingWeightHistoryStatus.failure &&
        state.entries.isEmpty) {
      return frame(
        ErrorView(
          message: l10n.printingWeightHistoryError,
          retryLabel: l10n.retry,
          onRetry: notifier.refresh,
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: notifier.refresh,
        top: shellTopBar(
          context,
          title: l10n.printingWeightHistoryTitle,
          actions: const [],
        ),
        children: [
          if (state.entries.isEmpty)
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.lg),
              child: EmptyStateView(
                icon: Icons.history,
                title: l10n.printingWeightHistoryEmpty,
              ),
            )
          else ...[
            GlassList(
              children: [
                for (var i = 0; i < state.entries.length; i++)
                  _HistoryRow(entry: state.entries[i], divider: i > 0),
              ],
            ),
            _LoadMoreFooter(
              isLoading: state.isLoadingMore,
              hasMore: state.hasMore,
              onLoadMore: notifier.loadMore,
              label: l10n.printingWeightHistoryLoadMore,
            ),
          ],
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.entry, required this.divider});

  final WeightHistoryEntry entry;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    final isPositive = entry.delta >= 0;
    final sign = isPositive ? '+' : '\u2212';
    final deltaText = '$sign${entry.delta.abs().toStringAsFixed(1)} g';
    final when = entry.createdAt == null
        ? null
        : DateFormat.yMMMd(
            Localizations.localeOf(context).toString(),
          ).add_Hm().format(entry.createdAt!);
    final hasJob = entry.printJobId != null && entry.printJobId!.isNotEmpty;

    return HRow(
      divider: divider,
      leading: _SourceIcon(source: entry.source),
      title: Text(_sourceLabel(l10n, entry.source)),
      subtitle: Text(
        [
          deltaText,
          if (hasJob) l10n.printingWeightHistoryJobRef(entry.printJobId!),
          ?when,
        ].join(' · '),
      ),
      trailing: Text(
        l10n.printingWeightHistoryResultingWeight(
          entry.resultingWeight.toStringAsFixed(0),
        ),
        style: hText(context, 14, weight: FontWeight.w800, color: g.ink),
      ),
    );
  }
}

class _SourceIcon extends StatelessWidget {
  const _SourceIcon({required this.source});

  final String source;

  @override
  Widget build(BuildContext context) {
    final icon = switch (source) {
      'print_job' => Icons.print_outlined,
      'auto_track' => Icons.auto_awesome,
      _ => Icons.edit_outlined,
    };
    return HThumb(icon: icon, hue: HoomiModule.printing.hue, size: 40);
  }
}

String _sourceLabel(AppLocalizations l10n, String source) {
  switch (source) {
    case 'print_job':
      return l10n.printingWeightHistorySourcePrintJob;
    case 'auto_track':
      return l10n.printingWeightHistorySourceAutoTrack;
    default:
      return l10n.printingWeightHistorySourceManual;
  }
}

class _LoadMoreFooter extends StatelessWidget {
  const _LoadMoreFooter({
    required this.isLoading,
    required this.hasMore,
    required this.onLoadMore,
    required this.label,
  });

  final bool isLoading;
  final bool hasMore;
  final VoidCallback onLoadMore;
  final String label;

  @override
  Widget build(BuildContext context) {
    if (!hasMore) {
      return const SizedBox(height: HoomiSpacing.lg);
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Center(
        child: HButton.glass(
          loading: isLoading,
          label: label,
          onPressed: isLoading ? null : onLoadMore,
        ),
      ),
    );
  }
}
