import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/debt_list_controller.dart';
import '../models/expenses_models.dart';

/// Debt detail screen with settlement bottom sheet.
///
/// T-83-08: Settlement is irreversible. _SettleConfirmSheet must return true
///   before settle() is called — no optimistic update.
/// T-83-10: Delete action is disabled when debt.isPaid == true.
class ExpensesDebtDetailScreen extends ConsumerWidget {
  const ExpensesDebtDetailScreen({super.key, required this.debtId});

  final String debtId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final debt = ref.watch(
      debtListControllerProvider.select(
        (s) => s.debts.where((d) => d.id == debtId).firstOrNull,
      ),
    );

    if (debt == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.expensesDebtTitle)),
        body: Center(
          child: Text(
            l10n.expensesDebtListLoadError,
            style: TextStyle(color: colors.inkMuted),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.expensesDebtTitle),
        actions: [
          // Edit is allowed regardless of settled state
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.expensesDebtEditTitle,
            onPressed: () => context.push(AppRoutes.debtEdit(debtId)),
          ),
          // T-83-10: Delete disabled when settled
          IconButton(
            icon: Icon(
              Icons.delete_outline,
              color: debt.isPaid ? colors.inkMuted : colors.danger,
            ),
            tooltip: l10n.expensesDebtDeleteTitle,
            onPressed: debt.isPaid
                ? null
                : () => _showDeleteSheet(context, ref, l10n, colors),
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
                    debt.isPaid
                        ? l10n.expensesDebtStatusSettled
                        : l10n.expensesDebtStatusOutstanding,
                    style: TextStyle(
                      color: debt.isPaid ? colors.success : colors.inkMuted,
                    ),
                  ),
                  backgroundColor: debt.isPaid
                      ? colors.success.withValues(alpha: 0.12)
                      : colors.surfaceAlt,
                  side: BorderSide.none,
                ),
                const SizedBox(height: HoomiSpacing.md),
                _DetailRow(
                  icon: Icons.person_outline,
                  label: l10n.expensesDebtCounterpartyLabel,
                  value: debt.counterparty,
                ),
                Divider(color: colors.hairlineSoft),
                _DetailRow(
                  icon: Icons.attach_money_outlined,
                  label: l10n.expensesDebtAmountLabel,
                  value: '${debt.amount.toStringAsFixed(2)} ${debt.currency}',
                ),
                Divider(color: colors.hairlineSoft),
                _DetailRow(
                  icon: Icons.swap_horiz_outlined,
                  label: l10n.expensesDebtDirectionLabel,
                  value: debt.direction == DebtDirection.iOwe
                      ? l10n.expensesDebtDirectionIOwe
                      : l10n.expensesDebtDirectionOwedToMe,
                ),
                if (debt.dueDate != null) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.event_outlined,
                    label: l10n.expensesDebtDueDateLabel,
                    value: _formatDate(debt.dueDate!),
                  ),
                ],
                if (debt.notes.isNotEmpty) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.notes_outlined,
                    label: l10n.expensesDebtNotesLabel,
                    value: debt.notes,
                  ),
                ],
                if (debt.settledAt != null) ...[
                  Divider(color: colors.hairlineSoft),
                  _DetailRow(
                    icon: Icons.check_circle_outline,
                    label: l10n.expensesDebtStatusSettled,
                    value: _formatDate(debt.settledAt!),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.xl),
                // Settle button — only shown when not yet settled
                if (!debt.isPaid)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.check_circle_outline),
                      label: Text(l10n.expensesDebtSettleTitle),
                      onPressed: () => _settle(context, ref, debt, l10n),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // T-83-08: Show confirmation sheet before calling settle().
  Future<void> _settle(
    BuildContext context,
    WidgetRef ref,
    DebtOut debt,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => _SettleConfirmSheet(l10n: l10n),
    );

    if (confirmed == true && context.mounted) {
      try {
        await ref.read(debtListControllerProvider.notifier).settle(debt.id);
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.expensesDebtSettledSuccess)),
        );
      } catch (_) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesDebtSettleError)));
      }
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
              l10n.expensesDebtDeleteTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesDebtDeleteBody,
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
                        .read(debtListControllerProvider.notifier)
                        .delete(debtId);
                    if (!context.mounted) return;
                    context.pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.expensesDebtDeletedSuccess)),
                    );
                  } catch (_) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.expensesDebtDeleteError)),
                    );
                  }
                },
                child: Text(l10n.expensesDebtDeleteConfirm),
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

// ─── Settle Confirm Sheet ─────────────────────────────────────────────────────

/// Private bottom sheet for debt settlement confirmation (T-83-08).
/// Returns true when the user taps Confirm, false/null otherwise.
class _SettleConfirmSheet extends StatelessWidget {
  const _SettleConfirmSheet({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_outline, size: 48, color: colors.success),
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.expensesDebtSettleTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.expensesDebtSettleBody,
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
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.expensesDebtSettleConfirm),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.expensesDebtSettleCancel),
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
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
