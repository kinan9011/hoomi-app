import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_repository.dart';
import '../models/subscription_tracker_models.dart';

final subscriptionTrackerBudgetsProvider =
    FutureProvider.autoDispose<BudgetsStatusOut>((ref) {
      return ref.read(subscriptionTrackerRepositoryProvider).fetchBudgets();
    });

class SubscriptionTrackerBudgetsScreen extends ConsumerWidget {
  const SubscriptionTrackerBudgetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(subscriptionTrackerBudgetsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.subTrackerBudgetsTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: l10n.subTrackerDelete,
            onPressed: () => _confirmClear(context, ref),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _editBudget(context, ref, null),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: async.when(
          data: (status) {
            if (status.budgets.isEmpty) {
              return Center(
                child: Text(
                  l10n.subTrackerBudgetsEmpty,
                  style: TextStyle(
                    color: Theme.of(context).extension<HoomiColors>()!.inkMuted,
                  ),
                ),
              );
          }
          return ListView.builder(
            itemCount: status.budgets.length,
            itemBuilder: (_, i) {
              final b = status.budgets[i];
              return _BudgetTile(
                budget: b,
                onTap: () => _editBudget(context, ref, b),
              );
            },
          );
        },
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          retryLabel: 'Retry',
          onRetry: () => ref.invalidate(subscriptionTrackerBudgetsProvider),
        ),
      ),
      ),
    );
  }

  Future<void> _editBudget(
    BuildContext context,
    WidgetRef ref,
    BudgetStatusOut? existing,
  ) async {
    final moneyCtl = TextEditingController(
      text: existing != null ? existing.limit.toStringAsFixed(2) : '',
    );
    final currCtl = TextEditingController(text: existing?.currency ?? 'USD');
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: HoomiSpacing.md,
            right: HoomiSpacing.md,
            top: HoomiSpacing.md,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + HoomiSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: moneyCtl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(
                    ctx,
                  )!.subTrackerBudgetMonthlyLimit,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: currCtl,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(ctx)!.subTrackerCurrency,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(AppLocalizations.of(ctx)!.subTrackerBudgetSet),
              ),
            ],
          ),
        );
      },
    );
    if (saved != true) return;
    final limit = double.tryParse(moneyCtl.text.trim());
    if (limit == null || limit <= 0) return;
    final currency = currCtl.text.trim().toUpperCase();
    if (currency.length != 3) return;
    final repo = ref.read(subscriptionTrackerRepositoryProvider);
    final current = (await repo.fetchBudgets()).budgets;
    final next = <BudgetSetInput>[
      ...current
          .where((b) => b.currency != currency)
          .map(
            (b) => BudgetSetInput(monthlyLimit: b.limit, currency: b.currency),
          ),
      BudgetSetInput(monthlyLimit: limit, currency: currency),
    ];
    await repo.saveBudgets(next);
    ref.invalidate(subscriptionTrackerBudgetsProvider);
  }

  Future<void> _confirmClear(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.subTrackerBudgetClearConfirm,
        description: l10n.subTrackerConfirmDelete,
        destructiveLabel: l10n.subTrackerDelete,
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (ok != true) return;
    await ref.read(subscriptionTrackerRepositoryProvider).saveBudgets(const []);
    ref.invalidate(subscriptionTrackerBudgetsProvider);
  }
}

class _BudgetTile extends StatelessWidget {
  const _BudgetTile({required this.budget, required this.onTap});

  final BudgetStatusOut budget;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final money = NumberFormat.simpleCurrency(name: budget.currency);
    final double pct = budget.limit == 0
        ? 0
        : (budget.spent / budget.limit.toDouble()).clamp(0.0, 1.0);
    return ListTile(
      title: Text(budget.currency),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.subTrackerBudgetSpent}: ${money.format(budget.spent)} / ${money.format(budget.limit.toDouble())}',
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(value: pct),
        ],
      ),
      trailing: Icon(Icons.edit, color: colors.inkMuted),
      onTap: onTap,
    );
  }
}
