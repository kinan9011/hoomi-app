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
import '../models/expenses_models.dart';

/// Budget list screen — shows all budgets with per-tile progress indicator.
class ExpensesBudgetListScreen extends ConsumerWidget {
  const ExpensesBudgetListScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(budgetListControllerProvider);

    return Scaffold(
      appBar: showAppBar ? AppBar(title: Text(l10n.expensesBudgetTitle)) : null,
      floatingActionButton: FloatingActionButton.extended(
        tooltip: l10n.expensesBudgetAddTitle,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(Routes.expensesBudgetCreate_),
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesBudgetAddTitle),
      ),
      body: SafeArea(child: _BudgetListBody(state: state)),
    );
  }
}

// ─── Body ──────────────────────────────────────────────────────────────────────

class _BudgetListBody extends ConsumerWidget {
  const _BudgetListBody({required this.state});

  final BudgetListState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    switch (state.status) {
      case BudgetListStatus.initial:
      case BudgetListStatus.loading:
        return const LoadingView();
      case BudgetListStatus.error:
        return ErrorView(
          message: l10n.expensesBudgetListLoadError,
          onRetry: () => ref.read(budgetListControllerProvider.notifier).load(),
        );
      case BudgetListStatus.loaded:
        if (state.budgets.isEmpty) {
          return EmptyStateView(
            icon: Icons.account_balance_wallet_outlined,
            title: l10n.expensesBudgetListEmpty,
            subtitle: l10n.expensesBudgetListEmptyBody,
          );
        }
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.md,
                  HoomiSpacing.xl,
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                ),
                child: HoomiOneUiViewingHeader(
                  title: l10n.expensesBudgetTitle,
                  subtitle: l10n
                      .expensesBudgetListEmptyBody, // or something appropriate
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(
                bottom: HoomiSpacing.xl2 + HoomiSpacing.xl2, // room for FAB
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => _BudgetTile(budget: state.budgets[i]),
                  childCount: state.budgets.length,
                ),
              ),
            ),
          ],
        );
    }
  }
}

// ─── Budget Tile ───────────────────────────────────────────────────────────────

class _BudgetTile extends ConsumerWidget {
  const _BudgetTile({required this.budget});

  final BudgetOut budget;

  Color _progressColor(double ratio, HoomiColors colors) {
    if (ratio >= 1.0) return colors.danger;
    if (ratio >= 0.75) return colors.warning;
    return colors.success;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final progressState = ref.watch(
      budgetProgressControllerProvider(budget.id),
    );

    double spent = 0.0;
    double limit = budget.amount;
    double ratio = 0.0;

    if (progressState.status == BudgetProgressStatus.loaded &&
        progressState.progress != null) {
      final p = progressState.progress!;
      spent = p.displaySpent;
      limit = p.displayLimit > 0 ? p.displayLimit : budget.amount;
      if (limit > 0) {
        ratio = spent / limit;
      }
    }

    final displayRatio = ratio.clamp(0.0, 1.0);
    final progressColor = _progressColor(ratio, colors);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: HoomiOneUiFocusBlock(
        onTap: () =>
            context.push(Routes.expensesBudgetDetail_(budgetId: budget.id)),
        child: InkWell(
          onLongPress: () => _showDeleteDialog(context, ref, l10n, colors),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      budget.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                  ),
                  Chip(
                    label: Text(
                      budget.repeatCycle.wireValue,
                      style: TextStyle(fontSize: 12, color: colors.inkMuted),
                    ),
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    backgroundColor: colors.surfaceAlt,
                    side: BorderSide.none,
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                '${budget.periodStart} → ${budget.periodEnd}',
                style: TextStyle(fontSize: 12, color: colors.inkMuted),
              ),
              const SizedBox(height: HoomiSpacing.md),
              LinearProgressIndicator(
                value: displayRatio,
                color: progressColor,
                backgroundColor: colors.hairlineSoft,
                minHeight: 6,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${spent.toStringAsFixed(2)} ${budget.currency} used',
                    style: TextStyle(fontSize: 12, color: colors.inkMuted),
                  ),
                  Text(
                    '${limit.toStringAsFixed(2)} ${budget.currency} limit',
                    style: TextStyle(fontSize: 12, color: colors.inkMuted),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.expensesBudgetDeleteTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesBudgetDeleteBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: colors.danger),
                onPressed: () async {
                  Navigator.pop(context);
                  await ref
                      .read(budgetListControllerProvider.notifier)
                      .delete(budget.id);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.expensesBudgetDeletedSuccess)),
                  );
                },
                child: Text(l10n.expensesBudgetDeleteConfirm),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.expensesBudgetDeleteCancel),
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }
}
