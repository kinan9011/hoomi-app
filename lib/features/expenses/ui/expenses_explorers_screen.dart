import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../data/explorers_list_controller.dart';
import '../models/expenses_models.dart';

/// Saved analysis configurations — list, create, edit, delete.
/// Phase 109 — UI-12.
class ExpensesExplorersScreen extends ConsumerWidget {
  const ExpensesExplorersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(explorersListControllerProvider);
    final title = BigTitle(
      title: l10n.expensesExplorersTitle,
      module: HoomiModule.expenses,
    );
    Future<void> reload() =>
        ref.read(explorersListControllerProvider.notifier).load();

    final Widget body;
    switch (state.status) {
      case ExplorersListStatus.initial:
      case ExplorersListStatus.loading:
      case ExplorersListStatus.error:
        // List pattern: the title stays above loading / error.
        body = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: title,
            ),
            Expanded(
              child: state.status == ExplorersListStatus.error
                  ? ErrorView(
                      message: l10n.expensesExplorersLoadError,
                      onRetry: reload,
                    )
                  : const LoadingView(),
            ),
          ],
        );
      case ExplorersListStatus.loaded:
        body = GlassScreen(
          onRefresh: reload,
          children: [
            title,
            if (state.explorers.isEmpty)
              const _ExplorersEmptyState()
            else
              _ExplorersList(explorers: state.explorers),
            // Keeps the last row's Re-run clear of the FAB (with the
            // screen's own 40 → the 120 the list roots use).
            const SizedBox(height: 80),
          ],
        );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: HFab(
        label: l10n.expensesAddExplorerCta,
        onPressed: () => context.push(Routes.expensesExplorerCreate_),
      ),
      body: body,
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
      action: HButton(
        icon: Icons.add_rounded,
        label: l10n.expensesAddExplorerCta,
        onPressed: () => context.push(Routes.expensesExplorerCreate_),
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
    // ponytail: simple list — UI-12 is "list + editor + results viewer",
    // no ordering/pinning UI yet. Sort by displayOrder, then name.
    final sorted = [...explorers]
      ..sort((a, b) {
        final cmp = a.displayOrder.compareTo(b.displayOrder);
        return cmp != 0 ? cmp : a.name.compareTo(b.name);
      });
    return GlassList(
      children: [for (final e in sorted) _ExplorerRow(explorer: e)],
    );
  }
}

class _ExplorerRow extends StatelessWidget {
  const _ExplorerRow({required this.explorer});

  final ExplorerOut explorer;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final chartLabel = _chartTypeLabel(
      l10n,
      explorer.decodedSettings.chartType,
    );
    final description = explorer.decodedSettings.description;

    return HRow(
      onTap: () =>
          context.push(Routes.expensesExplorerEdit_(explorerId: explorer.id)),
      leading: HThumb(
        icon: _iconFor(explorer.decodedSettings.chartType),
        hue: HoomiModule.expenses.hue,
        size: 50,
      ),
      title: Text(explorer.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(chartLabel),
          if (description != null && description.isNotEmpty)
            Text(description, maxLines: 3, overflow: TextOverflow.ellipsis),
        ],
      ),
      trailing: HIconButton(
        icon: Icons.play_arrow_rounded,
        label: l10n.expensesExplorerResultsRerun,
        accent: true,
        onPressed: () => context.push(
          Routes.expensesExplorerResults_(explorerId: explorer.id),
        ),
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
