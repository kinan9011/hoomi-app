import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/currencies/currency_picker_field.dart';
import '../data/subscription_tracker_repository.dart';
import '../models/subscription_tracker_models.dart';

final subscriptionTrackerBudgetsProvider =
    FutureProvider.autoDispose<BudgetsStatusOut>((ref) {
      return ref.read(subscriptionTrackerRepositoryProvider).fetchBudgets();
    });

class SubscriptionTrackerBudgetsScreen extends ConsumerWidget {
  const SubscriptionTrackerBudgetsScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final async = ref.watch(subscriptionTrackerBudgetsProvider);

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(
          l10n.subTrackerBudgetsTitle,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: l10n
                .subTrackerDelete, // Wait, maybe use a better tooltip or just use existing
            onPressed: async.valueOrNull?.budgets.isNotEmpty ?? false
                ? () => _confirmClear(context, ref)
                : null,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editBudget(context, ref, null),
        icon: const Icon(Icons.add),
        label: Text(l10n.subTrackerBudgetAdd), // 'Add Budget'
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
      ),
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: async.when(
            data: (status) {
              if (status.budgets.isEmpty) {
                return EmptyStateView(
                  icon: Icons.account_balance_wallet_outlined,
                  title: l10n.subTrackerBudgetsEmpty,
                  subtitle: l10n.subTrackerBudgetEmptyBody,
                  action: FilledButton.icon(
                    onPressed: () => _editBudget(context, ref, null),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.subTrackerBudgetAdd),
                  ),
                );
              }
              return RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(subscriptionTrackerBudgetsProvider);
                  await ref.read(subscriptionTrackerBudgetsProvider.future);
                },
                child: HoomiOneUiResponsiveContent(
                  maxWidth: HoomiOneUi.detailMaxContentWidth,
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(
                      top: HoomiSpacing.md,
                      bottom: 100,
                    ),
                    itemCount: status.budgets.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: HoomiSpacing.sm),
                    itemBuilder: (_, i) {
                      final budget = status.budgets[i];
                      return _BudgetCard(
                        budget: budget,
                        onTap: () => _editBudget(context, ref, budget),
                      );
                    },
                  ),
                ),
              );
            },
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(
              message: l10n.subTrackerBudgetsError,
              retryLabel: l10n.retry,
              onRetry: () => ref.invalidate(subscriptionTrackerBudgetsProvider),
            ),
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
    final result = await showModalBottomSheet<BudgetSetInput>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _EditBudgetSheet(existing: existing),
    );

    if (result == null) return;

    final repo = ref.read(subscriptionTrackerRepositoryProvider);
    try {
      final current = (await repo.fetchBudgets()).budgets;
      final next = <BudgetSetInput>[
        ...current
            .where(
              (budget) =>
                  budget.currency != result.currency &&
                  budget.currency != existing?.currency,
            )
            .map(
              (budget) => BudgetSetInput(
                monthlyLimit: budget.limit,
                currency: budget.currency,
              ),
            ),
        result,
      ];
      await repo.saveBudgets(next);
      ref.invalidate(subscriptionTrackerBudgetsProvider);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.subTrackerSaveError),
        ),
      );
    }
  }

  Future<void> _confirmClear(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_sweep_outlined,
        title: l10n.subTrackerBudgetClearConfirm,
        description: l10n.subTrackerConfirmDelete, // this is ok for now
        destructiveLabel: l10n.subTrackerDelete,
        keepLabel: l10n.subTrackerDismiss,
        onConfirm: () => confirmed = true,
      ),
    );
    if (!confirmed) return;
    try {
      await ref
          .read(subscriptionTrackerRepositoryProvider)
          .saveBudgets(const []);
      ref.invalidate(subscriptionTrackerBudgetsProvider);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.subTrackerSaveError)));
    }
  }
}

class _EditBudgetSheet extends StatefulWidget {
  final BudgetStatusOut? existing;

  const _EditBudgetSheet({this.existing});

  @override
  State<_EditBudgetSheet> createState() => _EditBudgetSheetState();
}

class _EditBudgetSheetState extends State<_EditBudgetSheet> {
  late final TextEditingController _moneyCtl;
  String? _selectedCurrency;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _moneyCtl = TextEditingController(
      text: widget.existing != null
          ? widget.existing!.limit.toStringAsFixed(2)
          : '',
    );
    _selectedCurrency = widget.existing?.currency ?? 'USD';
  }

  @override
  void dispose() {
    _moneyCtl.dispose();
    super.dispose();
  }

  void _save(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    final limit = double.tryParse(_moneyCtl.text.trim());
    if (limit == null || limit <= 0 || _selectedCurrency == null) return;

    Navigator.of(
      context,
    ).pop(BudgetSetInput(monthlyLimit: limit, currency: _selectedCurrency!));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsetsDirectional.only(
          start: HoomiOneUi.minimumSideMargin,
          end: HoomiOneUi.minimumSideMargin,
          top: HoomiSpacing.md,
          bottom: HoomiSpacing.lg,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurfaceVariant.withValues(
                      alpha: 0.4,
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Text(
                widget.existing == null
                    ? l10n.subTrackerBudgetAdd
                    : l10n.subTrackerBudgetSet,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xl),

              CurrencyPickerField(
                value: _selectedCurrency,
                onChanged: (val) {
                  if (val != null) {
                    setState(() => _selectedCurrency = val);
                  }
                },
                decoration: InputDecoration(
                  labelText: l10n.subTrackerCurrency,
                  filled: true,
                  fillColor: theme.colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (val) => val == null || val.isEmpty
                    ? l10n.subTrackerErrorRequired
                    : null,
              ),

              const SizedBox(height: HoomiSpacing.md),

              TextFormField(
                controller: _moneyCtl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _save(context),
                decoration: InputDecoration(
                  labelText: l10n.subTrackerBudgetMonthlyLimit,
                  filled: true,
                  fillColor: theme.colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(Icons.attach_money),
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.subTrackerErrorRequired;
                  }
                  final parsed = double.tryParse(val.trim());
                  if (parsed == null || !parsed.isFinite || parsed <= 0) {
                    return l10n.subTrackerErrorInvalidNumber;
                  }
                  return null;
                },
              ),

              const SizedBox(height: HoomiSpacing.xl),
              FilledButton(
                onPressed: () => _save(context),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.md,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  l10n.save,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BudgetCard extends StatelessWidget {
  const _BudgetCard({required this.budget, required this.onTap});

  final BudgetStatusOut budget;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final colors = theme.extension<HoomiColors>()!;

    final locale = Localizations.localeOf(context).toLanguageTag();
    final money = NumberFormat.currency(
      locale: locale,
      name: budget.currency,
      symbol: budget.currency.toUpperCase(),
    );
    final double pct = budget.limit == 0
        ? 0
        : (budget.spent / budget.limit.toDouble());

    final clampedPct = pct.clamp(0.0, 1.0);

    Color progressColor;
    if (pct < 0.5) {
      progressColor = theme.colorScheme.primary;
    } else if (pct < 0.85) {
      progressColor = colors.warning;
    } else {
      progressColor = theme.colorScheme.error;
    }

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          budget.currency,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Icon(Icons.edit_outlined, color: colors.inkMuted, size: 20),
                ],
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          money.format(budget.spent),
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: pct >= 1.0
                                ? theme.colorScheme.error
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          l10n.subTrackerBudgetSpentOf(
                            money.format(budget.spent),
                            money.format(budget.limit),
                          ),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${(pct * 100).toStringAsFixed(0)}%',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: progressColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: clampedPct,
                  minHeight: 8,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                ),
              ),
              if (pct >= 1.0) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: theme.colorScheme.error,
                      size: 16,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      l10n.subTrackerBudgetExceeded,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
