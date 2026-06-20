import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/recurring_rule_list_controller.dart';
import '../models/expenses_models.dart';

/// Recurring rule list screen — shows all rules with inline pause/resume toggle.
class ExpensesRecurringRuleListScreen extends ConsumerWidget {
  const ExpensesRecurringRuleListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(recurringRuleListControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesRecurringTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesRecurringAddTitle,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(AppRoutes.recurringRuleCreate()),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: _RecurringRuleListBody(state: state)),
    );
  }
}

// ─── Body ──────────────────────────────────────────────────────────────────────

class _RecurringRuleListBody extends ConsumerWidget {
  const _RecurringRuleListBody({required this.state});

  final RecurringRuleListState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    switch (state.status) {
      case RecurringRuleListStatus.initial:
      case RecurringRuleListStatus.loading:
        return const LoadingView();
      case RecurringRuleListStatus.error:
        return ErrorView(
          message: l10n.expensesRecurringListLoadError,
          onRetry: () =>
              ref.read(recurringRuleListControllerProvider.notifier).load(),
        );
      case RecurringRuleListStatus.loaded:
        if (state.rules.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.repeat_outlined, size: 64, color: colors.inkMuted),
                  const SizedBox(height: HoomiSpacing.lg),
                  Text(
                    l10n.expensesRecurringListEmpty,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    l10n.expensesRecurringListEmptyBody,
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
          itemCount: state.rules.length,
          separatorBuilder: (ctx, idx) => Divider(color: colors.hairlineSoft),
          itemBuilder: (ctx, i) => _RecurringRuleTile(rule: state.rules[i]),
        );
    }
  }
}

// ─── Tile ──────────────────────────────────────────────────────────────────────

class _RecurringRuleTile extends ConsumerWidget {
  const _RecurringRuleTile({required this.rule});

  final RecurringRuleOut rule;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return ListTile(
      title: Text(
        '${rule.amount.toStringAsFixed(2)} ${_typeLabel(rule.type)}',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: colors.ink,
        ),
      ),
      subtitle: Wrap(
        spacing: HoomiSpacing.xs,
        children: [
          Chip(
            label: Text(
              _scheduleLabel(rule.schedule, l10n),
              style: TextStyle(fontSize: 11, color: colors.inkMuted),
            ),
            padding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
            backgroundColor: colors.surfaceAlt,
            side: BorderSide.none,
          ),
          Chip(
            label: Text(
              rule.isPaused
                  ? l10n.expensesRecurringStatusPaused
                  : l10n.expensesRecurringStatusActive,
              style: TextStyle(
                fontSize: 11,
                color: rule.isPaused ? colors.warning : colors.success,
              ),
            ),
            padding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
            backgroundColor: rule.isPaused
                ? colors.warning.withValues(alpha: 0.12)
                : colors.success.withValues(alpha: 0.12),
            side: BorderSide.none,
          ),
        ],
      ),
      trailing: IconButton(
        icon: Icon(
          rule.isPaused ? Icons.play_arrow_outlined : Icons.pause_outlined,
          color: colors.inkSoft,
        ),
        tooltip: rule.isPaused
            ? l10n.expensesRecurringResume
            : l10n.expensesRecurringPause,
        onPressed: () async {
          try {
            await ref
                .read(recurringRuleListControllerProvider.notifier)
                .togglePause(rule.id);
          } catch (_) {
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.expensesRecurringPauseError)),
            );
          }
        },
      ),
      onTap: () => context.push(AppRoutes.recurringRuleDetail(rule.id)),
      onLongPress: () => _showDeleteSheet(context, ref, l10n, colors),
    );
  }

  String _typeLabel(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return 'income';
      case TransactionType.expense:
        return 'expense';
      case TransactionType.transfer:
        return 'transfer';
      case TransactionType.fxTransfer:
        return 'fx transfer';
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
                  await ref
                      .read(recurringRuleListControllerProvider.notifier)
                      .delete(rule.id);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.expensesRecurringDeletedSuccess),
                    ),
                  );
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
