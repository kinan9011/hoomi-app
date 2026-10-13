import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/explorers_list_controller.dart';
import '../models/expenses_models.dart';

/// Saved analysis configurations — list, create, edit, delete.
/// Phase 109 — UI-12.
class ExpensesExplorersScreen extends ConsumerWidget {
  const ExpensesExplorersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(explorersListControllerProvider);

    Widget body;
    switch (state.status) {
      case ExplorersListStatus.initial:
      case ExplorersListStatus.loading:
        body = const LoadingView();
      case ExplorersListStatus.error:
        body = ErrorView(
          message: l10n.expensesExplorersLoadError,
          onRetry: () =>
              ref.read(explorersListControllerProvider.notifier).load(),
        );
      case ExplorersListStatus.loaded:
        if (state.explorers.isEmpty) {
          body = const _ExplorersEmptyState();
        } else {
          body = RefreshIndicator(
            onRefresh: () =>
                ref.read(explorersListControllerProvider.notifier).load(),
            child: _ExplorersList(explorers: state.explorers),
          );
        }
    }

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddExplorerCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(Routes.expensesExplorerCreate_),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: HoomiOneUiResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HoomiOneUiViewingHeader(
                title: l10n.expensesExplorersTitle,
                subtitle: '',
              ),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _ExplorersEmptyState extends ConsumerWidget {
  const _ExplorersEmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return EmptyStateView(
      icon: Icons.insights,
      iconColor: colors.inkMuted,
      title: l10n.expensesExplorersEmpty,
      subtitle: l10n.expensesExplorersEmptyBody,
      action: FilledButton(
        onPressed: () => context.push(Routes.expensesExplorerCreate_),
        child: Text(l10n.expensesAddExplorerCta),
      ),
    );
  }
}

// ─── List ─────────────────────────────────────────────────────────────────────

class _ExplorersList extends StatelessWidget {
  const _ExplorersList({required this.explorers});

  final List<ExplorerOut> explorers;

  @override
  Widget build(BuildContext context) {
    // ponytail: simple ListView — UI-12 is "list + editor + results viewer",
    // no ordering/pinning UI yet. Sort by displayOrder, then name.
    final sorted = [...explorers]
      ..sort((a, b) {
        final cmp = a.displayOrder.compareTo(b.displayOrder);
        return cmp != 0 ? cmp : a.name.compareTo(b.name);
      });
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiOneUi.minimumSideMargin,
        vertical: HoomiSpacing.md,
      ),
      itemCount: sorted.length,
      separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.md),
      itemBuilder: (context, i) {
        final e = sorted[i];
        return _ExplorerRow(explorer: e);
      },
    );
  }
}

class _ExplorerRow extends ConsumerWidget {
  const _ExplorerRow({required this.explorer});

  final ExplorerOut explorer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final chartLabel = _chartTypeLabel(
      l10n,
      explorer.decodedSettings.chartType,
    );
    final description = explorer.decodedSettings.description;

    return HoomiOneUiFocusBlock(
      onTap: () =>
          context.push(Routes.expensesExplorerEdit_(explorerId: explorer.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: colors.surfaceAlt,
                foregroundColor: colors.accent,
                child: Icon(_iconFor(explorer.decodedSettings.chartType)),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      explorer.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                    Text(
                      chartLabel,
                      style: TextStyle(fontSize: 14, color: colors.inkMuted),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.expensesExplorerResultsRerun,
                icon: Icon(Icons.play_arrow_outlined, color: colors.accent),
                onPressed: () => context.push(
                  Routes.expensesExplorerResults_(explorerId: explorer.id),
                ),
              ),
            ],
          ),
          if (description != null && description.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14, color: colors.inkMuted),
            ),
          ],
        ],
      ),
    );
  }

  IconData _iconFor(ExplorerChartType type) {
    switch (type) {
      case ExplorerChartType.category:
        return Icons.pie_chart_outline;
      case ExplorerChartType.trend:
        return Icons.bar_chart_outlined;
      case ExplorerChartType.asset:
        return Icons.show_chart;
      case ExplorerChartType.sankey:
        return Icons.account_tree_outlined;
      case ExplorerChartType.heatmap:
        return Icons.grid_on_outlined;
    }
  }

  String _chartTypeLabel(AppLocalizations l10n, ExplorerChartType type) {
    switch (type) {
      case ExplorerChartType.category:
        return l10n.expensesExplorerChartTypeCategory;
      case ExplorerChartType.trend:
        return l10n.expensesExplorerChartTypeTrend;
      case ExplorerChartType.asset:
        return l10n.expensesExplorerChartTypeAsset;
      case ExplorerChartType.sankey:
        return l10n.expensesExplorerChartTypeSankey;
      case ExplorerChartType.heatmap:
        return l10n.expensesExplorerChartTypeHeatmap;
    }
  }
}
