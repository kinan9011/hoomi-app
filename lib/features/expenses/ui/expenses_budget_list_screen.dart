import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/budget_list_controller.dart';
import '../models/expenses_models.dart';

/// Budget list screen — shows all budgets with per-tile progress indicator.
class ExpensesBudgetListScreen extends ConsumerWidget {
  const ExpensesBudgetListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(budgetListControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesBudgetTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesBudgetAddTitle,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(AppRoutes.expensesBudgetCreate()),
        child: const Icon(Icons.add),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;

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
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 64,
                    color: colors.inkMuted,
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  Text(
                    l10n.expensesBudgetListEmpty,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    l10n.expensesBudgetListEmptyBody,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: colors.inkMuted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.only(
            top: HoomiSpacing.sm,
            bottom: HoomiSpacing.xl2,
          ),
          itemCount: state.budgets.length,
          separatorBuilder: (ctx, idx) => Divider(color: colors.hairlineSoft),
          itemBuilder: (ctx, i) => _BudgetTile(budget: state.budgets[i]),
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

    final ratio = budget.limit > 0 ? budget.currentAmount / budget.limit : 0.0;
    final displayRatio = ratio.clamp(0.0, 1.0);
    final progressColor = _progressColor(ratio, colors);

    return InkWell(
      onTap: () => context.push(AppRoutes.expensesBudgetDetail(budget.id)),
      onLongPress: () => _showDeleteDialog(context, ref, l10n, colors),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    budget.categoryId,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                  ),
                ),
                Chip(
                  label: Text(
                    _periodLabel(budget.period, l10n),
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
            LinearProgressIndicator(
              value: displayRatio,
              color: progressColor,
              backgroundColor: colors.hairlineSoft,
              minHeight: 6,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              '${budget.currentAmount.toStringAsFixed(2)} / ${budget.limit.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 12, color: colors.inkMuted),
            ),
          ],
        ),
      ),
    );
  }

  String _periodLabel(BudgetPeriod period, AppLocalizations l10n) {
    switch (period) {
      case BudgetPeriod.monthly:
        return l10n.expensesBudgetPeriodMonthly;
      case BudgetPeriod.weekly:
        return l10n.expensesBudgetPeriodWeekly;
      case BudgetPeriod.custom:
        return l10n.expensesBudgetPeriodCustom;
    }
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
          top: Radius.circular(HoomiSpacing.radiusLg),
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
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.expensesBudgetDeleteCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }
}
