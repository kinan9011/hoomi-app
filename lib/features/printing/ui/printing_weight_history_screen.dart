import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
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

    if (state.status == PrintingWeightHistoryStatus.loading &&
        state.entries.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingWeightHistoryTitle)),
        body: SafeArea(
          child: LoadingView(message: l10n.printingWeightHistoryLoading),
        ),
      );
    }

    if (state.status == PrintingWeightHistoryStatus.failure &&
        state.entries.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingWeightHistoryTitle)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingWeightHistoryError,
            retryLabel: l10n.retry,
            onRetry: notifier.refresh,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.printingWeightHistoryTitle)),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.refresh,
          child: state.entries.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.lg),
                      child: EmptyStateView(
                        icon: Icons.history,
                        title: l10n.printingWeightHistoryEmpty,
                      ),
                    ),
                  ],
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  itemCount: state.entries.length + 1,
                  itemBuilder: (context, i) {
                    if (i == state.entries.length) {
                      return _LoadMoreFooter(
                        isLoading: state.isLoadingMore,
                        hasMore: state.hasMore,
                        onLoadMore: notifier.loadMore,
                        label: l10n.printingWeightHistoryLoadMore,
                      );
                    }
                    return _HistoryRow(entry: state.entries[i]);
                  },
                ),
        ),
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.entry});

  final WeightHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final isPositive = entry.delta >= 0;
    final deltaColor = isPositive ? colors.success : colors.danger;
    final sign = isPositive ? '+' : '−';
    final deltaText = '$sign${entry.delta.abs().toStringAsFixed(1)} g';

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Row(
        children: [
          _SourceIcon(source: entry.source),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: HoomiSpacing.sm,
                  children: [
                    Text(
                      _sourceLabel(l10n, entry.source),
                      style: textTheme.bodyMedium,
                    ),
                    Text(
                      deltaText,
                      style: textTheme.bodyMedium?.copyWith(
                        color: deltaColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                if (entry.printJobId != null && entry.printJobId!.isNotEmpty)
                  Text(
                    l10n.printingWeightHistoryJobRef(entry.printJobId!),
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                if (entry.createdAt != null)
                  Text(
                    DateFormat.yMMMd(
                      Localizations.localeOf(context).toString(),
                    ).add_Hm().format(entry.createdAt!),
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Text(
            l10n.printingWeightHistoryResultingWeight(
              entry.resultingWeight.toStringAsFixed(0),
            ),
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _SourceIcon extends StatelessWidget {
  const _SourceIcon({required this.source});

  final String source;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final (icon, color) = switch (source) {
      'print_job' => (Icons.print_outlined, colors.accent),
      'auto_track' => (Icons.auto_awesome, colors.info),
      _ => (Icons.edit_outlined, colors.inkMuted),
    };
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.12),
      ),
      child: Icon(icon, size: 18, color: color),
    );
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
        child: OutlinedButton(
          onPressed: isLoading ? null : onLoadMore,
          child: isLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(label),
        ),
      ),
    );
  }
}
