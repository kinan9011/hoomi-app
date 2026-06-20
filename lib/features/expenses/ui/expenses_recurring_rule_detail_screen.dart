import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/recurring_rule_list_controller.dart';
import '../models/expenses_models.dart';

/// Recurring rule detail screen with pause/resume action button.
class ExpensesRecurringRuleDetailScreen extends ConsumerWidget {
  const ExpensesRecurringRuleDetailScreen({super.key, required this.ruleId});

  final String ruleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final rule = ref.watch(
      recurringRuleListControllerProvider.select(
        (s) => s.rules.where((r) => r.id == ruleId).firstOrNull,
      ),
    );

    if (rule == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.expensesRecurringTitle)),
        body: Center(
          child: Text(
            l10n.expensesRecurringListLoadError,
            style: TextStyle(color: colors.inkMuted),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.expensesRecurringTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.expensesRecurringEditTitle,
            onPressed: () => context.push(AppRoutes.recurringRuleEdit(ruleId)),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: colors.danger),
            tooltip: l10n.expensesRecurringDeleteTitle,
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
                // Status chip
                Chip(
                  label: Text(
                    rule.isPaused
                        ? l10n.expensesRecurringStatusPaused
                        : l10n.expensesRecurringStatusActive,
                    style: TextStyle(
                      color: rule.isPaused ? colors.warning : colors.success,
                    ),
                  ),
                  backgroundColor: rule.isPaused
                      ? colors.warning.withValues(alpha: 0.12)
                      : colors.success.withValues(alpha: 0.12),
                  side: BorderSide.none,
                ),
                const SizedBox(height: HoomiSpacing.md),
                _DetailRow(
                  icon: Icons.attach_money_outlined,
                  label: l10n.expensesRecurringAmountLabel,
                  value: rule.amount.toStringAsFixed(2),
                ),
                Divider(color: colors.hairlineSoft),
                _DetailRow(
                  icon: Icons.swap_horiz_outlined,
                  label: l10n.expensesRecurringTypeLabel,
                  value: _typeLabel(rule.type),
                ),
                Divider(color: colors.hairlineSoft),
                _DetailRow(
                  icon: Icons.account_balance_wallet_outlined,
                  label: l10n.expensesRecurringWalletLabel,
                  value: rule.walletId,
                ),
                Divider(color: colors.hairlineSoft),
                _DetailRow(
                  icon: Icons.repeat_outlined,
                  label: l10n.expensesRecurringScheduleLabel,
                  value: _scheduleLabel(rule.schedule, l10n),
                ),
                if (rule.categoryId != null) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.category_outlined,
                    label: l10n.expensesRecurringCategoryLabel,
                    value: rule.categoryId!,
                  ),
                ],
                if (rule.payee.isNotEmpty) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.person_outline,
                    label: l10n.expensesRecurringPayeeLabel,
                    value: rule.payee,
                  ),
                ],
                if (rule.notes.isNotEmpty) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.notes_outlined,
                    label: l10n.expensesRecurringNotesLabel,
                    value: rule.notes,
                  ),
                ],
                if (rule.nextRunDate != null) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.event_outlined,
                    label: l10n.expensesRecurringNextRunLabel,
                    value: _formatDate(rule.nextRunDate!),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.xl),
                // Pause / Resume button
                SizedBox(
                  width: double.infinity,
                  child: rule.isPaused
                      ? ElevatedButton.icon(
                          icon: const Icon(Icons.play_arrow_outlined),
                          label: Text(l10n.expensesRecurringResume),
                          onPressed: () =>
                              _togglePause(context, ref, rule, l10n),
                        )
                      : OutlinedButton.icon(
                          icon: const Icon(Icons.pause_outlined),
                          label: Text(l10n.expensesRecurringPause),
                          onPressed: () =>
                              _togglePause(context, ref, rule, l10n),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _togglePause(
    BuildContext context,
    WidgetRef ref,
    RecurringRuleOut rule,
    AppLocalizations l10n,
  ) async {
    final wasPaused = rule.isPaused;
    try {
      await ref
          .read(recurringRuleListControllerProvider.notifier)
          .togglePause(rule.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            wasPaused
                ? l10n.expensesRecurringResumedSuccess
                : l10n.expensesRecurringPausedSuccess,
          ),
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesRecurringPauseError)));
    }
  }

  String _typeLabel(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return 'Income';
      case TransactionType.expense:
        return 'Expense';
      case TransactionType.transfer:
        return 'Transfer';
      case TransactionType.fxTransfer:
        return 'FX Transfer';
    }
  }

  String _scheduleLabel(RecurringSchedule schedule, AppLocalizations l10n) {
    switch (schedule) {
      case RecurringSchedule.daily:
        return l10n.expensesRecurringScheduleDaily;
      case RecurringSchedule.weekly:
        return l10n.expensesRecurringScheduleWeekly;
      case RecurringSchedule.monthly:
        return l10n.expensesRecurringScheduleMonthly;
      case RecurringSchedule.yearly:
        return l10n.expensesRecurringScheduleYearly;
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
              l10n.expensesRecurringDeleteTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesRecurringDeleteBody,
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
                        .read(recurringRuleListControllerProvider.notifier)
                        .delete(ruleId);
                    if (!context.mounted) return;
                    context.pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.expensesRecurringDeletedSuccess),
                      ),
                    );
                  } catch (_) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.expensesRecurringDeleteError),
                      ),
                    );
                  }
                },
                child: Text(l10n.expensesRecurringDeleteConfirm),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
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
