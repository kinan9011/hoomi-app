import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/debt_list_controller.dart';
import '../models/expenses_models.dart';

/// Debt list screen — shows all debts with direction chip and settled badge.
class ExpensesDebtListScreen extends ConsumerWidget {
  const ExpensesDebtListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(debtListControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesDebtTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesDebtAddTitle,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(AppRoutes.debtCreate()),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: _DebtListBody(state: state)),
    );
  }
}

// ─── Body ──────────────────────────────────────────────────────────────────────

class _DebtListBody extends ConsumerWidget {
  const _DebtListBody({required this.state});

  final DebtListState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    switch (state.status) {
      case DebtListStatus.initial:
      case DebtListStatus.loading:
        return const LoadingView();
      case DebtListStatus.error:
        return ErrorView(
          message: l10n.expensesDebtListLoadError,
          onRetry: () => ref.read(debtListControllerProvider.notifier).load(),
        );
      case DebtListStatus.loaded:
        if (state.debts.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.handshake_outlined,
                    size: 64,
                    color: colors.inkMuted,
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  Text(
                    l10n.expensesDebtListEmpty,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    l10n.expensesDebtListEmptyBody,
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
          itemCount: state.debts.length,
          separatorBuilder: (ctx, idx) => Divider(color: colors.hairlineSoft),
          itemBuilder: (ctx, i) => _DebtTile(debt: state.debts[i]),
        );
    }
  }
}

// ─── Tile ──────────────────────────────────────────────────────────────────────

class _DebtTile extends ConsumerWidget {
  const _DebtTile({required this.debt});

  final DebtOut debt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return ListTile(
      title: Text(
        debt.counterparty,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: colors.ink,
        ),
      ),
      subtitle: Wrap(
        spacing: HoomiSpacing.xs,
        children: [
          Text(
            '${debt.amount.toStringAsFixed(2)} ${debt.currency}',
            style: TextStyle(fontSize: 13, color: colors.inkMuted),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          Chip(
            label: Text(
              debt.direction == DebtDirection.iOwe
                  ? l10n.expensesDebtDirectionIOwe
                  : l10n.expensesDebtDirectionOwedToMe,
              style: TextStyle(fontSize: 11, color: colors.inkMuted),
            ),
            padding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
            backgroundColor: colors.surfaceAlt,
            side: BorderSide.none,
          ),
        ],
      ),
      trailing: debt.isPaid
          ? Chip(
              label: Text(
                l10n.expensesDebtStatusSettled,
                style: TextStyle(fontSize: 11, color: colors.success),
              ),
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              backgroundColor: colors.success.withValues(alpha: 0.12),
              side: BorderSide.none,
            )
          : Text(
              l10n.expensesDebtStatusOutstanding,
              style: TextStyle(fontSize: 12, color: colors.inkMuted),
            ),
      onTap: () => context.push(AppRoutes.debtDetail(debt.id)),
      onLongPress: debt.isPaid
          ? null
          : () => _showDeleteSheet(context, ref, l10n, colors),
    );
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
                  await ref
                      .read(debtListControllerProvider.notifier)
                      .delete(debt.id);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.expensesDebtDeletedSuccess)),
                  );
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
