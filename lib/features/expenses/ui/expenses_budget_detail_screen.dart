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
import '../data/budget_list_controller.dart';
import '../data/budget_progress_controller.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_budget_list_screen.dart';
import '../models/expenses_money.dart';

/// Budget detail screen — renders budget metadata + live progress widget.
class ExpensesBudgetDetailScreen extends ConsumerWidget {
  const ExpensesBudgetDetailScreen({
    super.key,
    required this.budgetId,
    this.showAppBar = true,
  });

  final String budgetId;
  final bool showAppBar;

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(budgetProgressControllerProvider(budgetId));
    await ref.read(budgetListControllerProvider.notifier).load();
  }

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    await context.push(Routes.expensesBudgetEdit_(budgetId: budgetId));
    // Amount / period / category may have changed → recompute progress.
    ref.invalidate(budgetProgressControllerProvider(budgetId));
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    BudgetOut budget,
  ) async {
    final deleted = await confirmDeleteBudget(context, ref, budget);
    if (deleted && context.mounted) context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final listState = ref.watch(budgetListControllerProvider);
    final budget = listState.budgets.where((b) => b.id == budgetId).firstOrNull;
    final progress = ref.watch(budgetProgressControllerProvider(budgetId));

    final Widget body;
    if (budget != null) {
      body = HoomiOneUiResponsiveContent(
        child: RefreshIndicator(
          onRefresh: () => _refresh(ref),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
            ).copyWith(top: HoomiSpacing.lg, bottom: HoomiSpacing.xl),
            children: [
              _Header(budget: budget, progress: progress, colors: colors),
              const SizedBox(height: HoomiSpacing.lg),
              _ProgressBlock(
                budget: budget,
                progressState: progress,
                onRetry: () => ref
                    .read(budgetProgressControllerProvider(budgetId).notifier)
                    .load(),
              ),
            ],
          ),
        ),
      );
    } else if (listState.status == BudgetListStatus.error) {
      body = ErrorView(
        message: l10n.expensesBudgetListLoadError,
        retryLabel: l10n.commonRetry,
        onRetry: () => ref.read(budgetListControllerProvider.notifier).load(),
      );
    } else if (listState.status == BudgetListStatus.loaded) {
      body = EmptyStateView(
        icon: Icons.search_off_rounded,
        title: l10n.expensesBudgetNotFound,
      );
    } else {
      body = const LoadingView();
    }

    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              title: Text(
                budget?.name ?? l10n.expensesBudgetTitle,
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                if (budget != null) ...[
                  IconButton(
                    tooltip: l10n.expensesBudgetEditTitle,
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => _edit(context, ref),
                  ),
                  IconButton(
                    tooltip: l10n.expensesBudgetDeleteTitle,
                    icon: const Icon(Icons.delete_outline_rounded),
                    onPressed: () => _delete(context, ref, budget),
                  ),
                ],
              ],
            )
          : null,
      body: SafeArea(child: body),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({
    required this.budget,
    required this.progress,
    required this.colors,
  });

  final BudgetOut budget;
  final BudgetProgressState progress;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final muted = textTheme.bodyMedium?.copyWith(color: colors.inkMuted);
    final p = progress.progress;
    final start = p?.periodStartDate;
    final end = p?.periodEndDate;
    final period = start != null && end != null
        ? formatBudgetPeriod(context, start, end)
        : storedBudgetPeriod(context, budget);
    final categoryName = budget.categoryId == null
        ? null
        : ref
              .watch(categoryListControllerProvider)
              .categories
              .where((c) => c.id == budget.categoryId)
              .firstOrNull
              ?.name;

    return HoomiOneUiFocusBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(budget.name, style: textTheme.headlineSmall),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            formatExpensesMoney(
              context,
              budget.amount,
              currency: budget.currency,
            ),
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          if (period != null) Text(period, style: muted),
          const SizedBox(height: HoomiSpacing.xs),
          Text(budgetCycleLabel(l10n, budget.repeatCycle), style: muted),
          if (categoryName != null) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              '${l10n.expensesBudgetCategoryLabel}: $categoryName',
              style: muted,
            ),
          ],
        ],
      ),
    );
  }
}

class _ProgressBlock extends StatelessWidget {
  const _ProgressBlock({
    required this.budget,
    required this.progressState,
    required this.onRetry,
  });

  final BudgetOut budget;
  final BudgetProgressState progressState;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = progressState.progress;

    return switch (progressState.status) {
      BudgetProgressStatus.loading => const HoomiOneUiFocusBlock(
        child: LoadingView(),
      ),
      BudgetProgressStatus.loaded when p != null => HoomiOneUiFocusBlock(
        child: BudgetProgressSummary(
          progress: p,
          currency: p.currency.isEmpty ? budget.currency : p.currency,
          barHeight: 8,
        ),
      ),
      _ => HoomiOneUiFocusBlock(
        child: ErrorView(
          message: l10n.expensesBudgetProgressLoadError,
          retryLabel: l10n.commonRetry,
          onRetry: onRetry,
        ),
      ),
    };
  }
}
