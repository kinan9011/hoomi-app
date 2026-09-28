import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/budget_list_controller.dart';
import '../data/budget_progress_controller.dart';
import '../models/expenses_models.dart';

/// Budget detail screen — renders budget metadata + live progress widget.
class ExpensesBudgetDetailScreen extends ConsumerWidget {
  const ExpensesBudgetDetailScreen({
    super.key,
    required this.budgetId,
    this.showAppBar = true,
  });

  final String budgetId;
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final budgets = ref.watch(budgetListControllerProvider).budgets;
    final budget = budgets.where((b) => b.id == budgetId).firstOrNull;
    final progress = ref.watch(budgetProgressControllerProvider(budgetId));

    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              title: Text(budget?.name ?? l10n.expensesBudgetEditTitle),
              actions: [
                if (budget != null)
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () =>
                        context.push('/expenses/budgets/${budget.id}/edit'),
                  ),
              ],
            )
          : null,
      body: SafeArea(
        child: budget == null
            ? const LoadingView()
            : HoomiOneUiResponsiveContent(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ).copyWith(top: HoomiSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Header(budget: budget, colors: colors),
                      const SizedBox(height: HoomiSpacing.lg),
                      _ProgressBlock(progressState: progress, l10n: l10n),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.budget, required this.colors});

  final BudgetOut budget;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return HoomiOneUiFocusBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(budget.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            '${budget.currency} ${budget.amount.toStringAsFixed(2)}',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            '${budget.periodStart} → ${budget.periodEnd}',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            budget.repeatCycle.wireValue,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
          ),
        ],
      ),
    );
  }
}

class _ProgressBlock extends StatelessWidget {
  const _ProgressBlock({required this.progressState, required this.l10n});

  final BudgetProgressState progressState;
  final AppLocalizations l10n;

  Color _progressColor(double ratio, HoomiColors colors) {
    if (ratio >= 1.0) return colors.danger;
    if (ratio >= 0.75) return colors.warning;
    return colors.success;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    switch (progressState.status) {
      case BudgetProgressStatus.loading:
        return const HoomiOneUiFocusBlock(child: LoadingView());
      case BudgetProgressStatus.error:
        return HoomiOneUiFocusBlock(
          child: ErrorView(message: l10n.expensesBudgetSaveError),
        );
      case BudgetProgressStatus.loaded:
        final p = progressState.progress;
        if (p == null) {
          return HoomiOneUiFocusBlock(
            child: ErrorView(message: l10n.expensesBudgetSaveError),
          );
        }

        final percent = (p.percent / 100).clamp(0.0, 1.0);
        final progressColor = _progressColor(percent, colors);

        return HoomiOneUiFocusBlock(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${p.displaySpent.toStringAsFixed(2)} / '
                '${p.displayLimit.toStringAsFixed(2)} '
                '${p.currency}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              LinearProgressIndicator(
                value: percent,
                color: progressColor,
                backgroundColor: colors.hairlineSoft,
                minHeight: 8,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                '${p.percent.toStringAsFixed(1)}%',
                textAlign: TextAlign.end,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
            ],
          ),
        );
    }
  }
}
