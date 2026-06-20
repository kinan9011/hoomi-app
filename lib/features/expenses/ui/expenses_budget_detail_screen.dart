import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/budget_list_controller.dart';
import '../models/expenses_models.dart';

/// Budget detail screen with progress bar colored by spend ratio.
class ExpensesBudgetDetailScreen extends ConsumerWidget {
  const ExpensesBudgetDetailScreen({super.key, required this.budgetId});

  final String budgetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final budget = ref.watch(
      budgetListControllerProvider.select(
        (s) => s.budgets.where((b) => b.id == budgetId).firstOrNull,
      ),
    );

    if (budget == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.expensesBudgetTitle)),
        body: Center(
          child: Text(
            l10n.expensesBudgetListLoadError,
            style: TextStyle(color: colors.inkMuted),
          ),
        ),
      );
    }

    // T-83-06: guard against division by zero
    final ratio = budget.limit > 0 ? budget.currentAmount / budget.limit : 0.0;
    final displayRatio = ratio.clamp(0.0, 1.0);
    final progressColor = ratio >= 1.0
        ? colors.danger
        : ratio >= 0.75
        ? colors.warning
        : colors.success;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.expensesBudgetTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.expensesBudgetEditTitle,
            onPressed: () =>
                context.push(AppRoutes.expensesBudgetEdit(budgetId)),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: colors.danger),
            tooltip: l10n.expensesBudgetDeleteTitle,
            onPressed: () => _showDeleteSheet(context, ref, l10n, colors),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              HoomiSpacing.lg,
              HoomiSpacing.md,
              HoomiSpacing.xl2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category chip
                Chip(
                  label: Text(budget.categoryId),
                  backgroundColor: colors.accentSoft,
                  side: BorderSide.none,
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Period
                _DetailRow(
                  icon: Icons.calendar_month_outlined,
                  label: l10n.expensesBudgetPeriodLabel,
                  value: _periodLabel(budget.period, l10n),
                ),
                Divider(color: colors.hairlineSoft),
                // Progress bar
                const SizedBox(height: HoomiSpacing.sm),
                LinearProgressIndicator(
                  value: displayRatio,
                  color: progressColor,
                  backgroundColor: colors.hairlineSoft,
                  minHeight: 12,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.expensesBudgetProgressOf(
                        budget.currentAmount.toStringAsFixed(2),
                        budget.limit.toStringAsFixed(2),
                      ),
                      style: TextStyle(fontSize: 14, color: colors.inkMuted),
                    ),
                    Text(
                      l10n.expensesBudgetProgressLabel(
                        (ratio * 100).toStringAsFixed(0),
                      ),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: progressColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Divider(color: colors.hairlineSoft),
                // Alert threshold
                _DetailRow(
                  icon: Icons.notifications_outlined,
                  label: l10n.expensesBudgetAlertThresholdLabel,
                  value: '${(budget.alertThreshold * 100).toStringAsFixed(0)}%',
                ),
                // Dates
                if (budget.startDate != null) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.event_outlined,
                    label: l10n.expensesBudgetStartDateLabel,
                    value: _formatDate(budget.startDate!),
                  ),
                ],
                if (budget.endDate != null) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.event_available_outlined,
                    label: l10n.expensesBudgetEndDateLabel,
                    value: _formatDate(budget.endDate!),
                  ),
                ],
              ],
            ),
          ),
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

  String _formatDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  void _showDeleteSheet(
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
                  try {
                    await ref
                        .read(budgetListControllerProvider.notifier)
                        .delete(budgetId);
                    if (!context.mounted) return;
                    context.pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.expensesBudgetDeletedSuccess),
                      ),
                    );
                  } catch (_) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.expensesBudgetDeleteError)),
                    );
                  }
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

// ─── Detail Row ────────────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.inkSoft, size: 20),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: colors.inkMuted,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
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
