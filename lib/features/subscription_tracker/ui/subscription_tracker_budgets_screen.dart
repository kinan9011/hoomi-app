import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/auth/is_owner_provider.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/currencies/currency_picker_field.dart';
import '../data/subscription_tracker_repository.dart';
import '../data/subscription_tracker_sync.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/subscription_form_utils.dart';
import 'widgets/subscription_list_enums.dart';

final subscriptionTrackerBudgetsProvider =
    FutureProvider.autoDispose<BudgetsStatusOut>((ref) {
      watchSubscriptionTrackerChanges(ref);
      return ref.watch(subscriptionTrackerRepositoryProvider).fetchBudgets();
    });

/// What the edit sheet asks for: save [input], or remove the budget.
class _BudgetSheetResult {
  const _BudgetSheetResult.save(BudgetSetInput this.input) : remove = false;
  const _BudgetSheetResult.remove() : input = null, remove = true;

  final BudgetSetInput? input;
  final bool remove;
}

class SubscriptionTrackerBudgetsScreen extends ConsumerWidget {
  const SubscriptionTrackerBudgetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final async = ref.watch(subscriptionTrackerBudgetsProvider);
    // Budgets are owner-only writes on the backend (RBAC-01).
    final isOwner = ref.watch(isOwnerProvider).valueOrNull ?? false;
    final budgets = async.valueOrNull?.budgets ?? const <BudgetStatusOut>[];

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(
          l10n.subTrackerBudgetsTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (isOwner && budgets.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: l10n.stFormBudgetClearAll,
              onPressed: () => _confirmClear(context, ref),
            ),
        ],
      ),
      floatingActionButton: isOwner && budgets.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () => _editBudget(context, ref, null),
              icon: const Icon(Icons.add),
              label: Text(l10n.subTrackerBudgetAdd),
            )
          : null,
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: async.when(
            data: (status) {
              if (status.budgets.isEmpty) {
                return Center(
                  child: SingleChildScrollView(
                    child: EmptyStateView(
                      icon: Icons.account_balance_wallet_outlined,
                      title: l10n.subTrackerBudgetsEmpty,
                      subtitle: l10n.subTrackerBudgetEmptyBody,
                      action: isOwner
                          ? FilledButton.icon(
                              onPressed: () => _editBudget(context, ref, null),
                              icon: const Icon(Icons.add),
                              label: Text(l10n.subTrackerBudgetAdd),
                            )
                          : null,
                    ),
                  ),
                );
              }
              final budgetCurrencies = {
                for (final b in status.budgets) b.currency.toUpperCase(),
              };
              return RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(subscriptionTrackerBudgetsProvider);
                  try {
                    await ref.read(subscriptionTrackerBudgetsProvider.future);
                  } catch (_) {
                    // The error state renders its own retry.
                  }
                },
                child: HoomiOneUiResponsiveContent(
                  maxWidth: HoomiOneUi.detailMaxContentWidth,
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(
                      top: HoomiSpacing.md,
                      bottom: 96,
                    ),
                    itemCount: status.budgets.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: HoomiSpacing.sm),
                    itemBuilder: (_, i) {
                      final budget = status.budgets[i];
                      return _BudgetCard(
                        budget: budget,
                        uncounted: budget.excludedCurrencies
                            .where(
                              (c) =>
                                  !budgetCurrencies.contains(c.toUpperCase()),
                            )
                            .toList(),
                        onTap: isOwner
                            ? () => _editBudget(context, ref, budget)
                            : null,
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

  void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  String _errorText(AppLocalizations l10n, Object error) =>
      error is ForbiddenException
      ? l10n.stFormNoPermission
      : l10n.subTrackerSaveError;

  /// The endpoint replaces every budget, so read the current set, change one
  /// entry and write the whole list back.
  Future<void> _write(
    BuildContext context,
    WidgetRef ref,
    List<BudgetSetInput> Function(List<BudgetStatusOut> current) next,
    String success,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final repo = ref.read(subscriptionTrackerRepositoryProvider);
    try {
      final current = (await repo.fetchBudgets()).budgets;
      await repo.saveBudgets(next(current));
      ref.invalidate(subscriptionTrackerBudgetsProvider);
      ref.read(subscriptionTrackerDataRevisionProvider.notifier).bump();
      if (context.mounted) _snack(context, success);
    } catch (error) {
      if (context.mounted) _snack(context, _errorText(l10n, error));
    }
  }

  Future<void> _editBudget(
    BuildContext context,
    WidgetRef ref,
    BudgetStatusOut? existing,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showModalBottomSheet<_BudgetSheetResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _EditBudgetSheet(existing: existing),
    );
    if (result == null || !context.mounted) return;

    bool same(String a, String? b) =>
        b != null && a.toUpperCase() == b.toUpperCase();
    final replaced = result.input?.currency ?? existing?.currency;

    await _write(
      context,
      ref,
      (current) => [
        for (final b in current)
          if (!same(b.currency, existing?.currency) &&
              !same(b.currency, replaced))
            BudgetSetInput(monthlyLimit: b.limit, currency: b.currency),
        if (!result.remove) result.input!,
      ],
      result.remove ? l10n.stFormBudgetRemoved : l10n.stFormBudgetSaved,
    );
  }

  Future<void> _confirmClear(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_sweep_outlined,
        title: l10n.subTrackerBudgetClearConfirm,
        description: l10n.stFormBudgetClearBody,
        destructiveLabel: l10n.stFormBudgetClearAll,
        keepLabel: l10n.subTrackerDismiss,
        onConfirm: () => confirmed = true,
      ),
    );
    if (!confirmed || !context.mounted) return;
    await _write(context, ref, (_) => const [], l10n.stFormBudgetRemoved);
  }
}

class _EditBudgetSheet extends StatefulWidget {
  const _EditBudgetSheet({this.existing});

  final BudgetStatusOut? existing;

  @override
  State<_EditBudgetSheet> createState() => _EditBudgetSheetState();
}

class _EditBudgetSheetState extends State<_EditBudgetSheet> {
  final _moneyCtl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _currency;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final existing = widget.existing;
    _currency = existing?.currency.toUpperCase();
    if (existing != null) {
      _moneyCtl.text = formatEditableAmount(
        existing.limit,
        Localizations.localeOf(context).toString(),
      );
    }
  }

  @override
  void dispose() {
    _moneyCtl.dispose();
    super.dispose();
  }

  String get _locale => Localizations.localeOf(context).toString();

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final limit = parseLocalizedAmount(_moneyCtl.text, locale: _locale);
    if (limit == null || limit <= 0 || _currency == null) return;
    Navigator.of(context).pop(
      _BudgetSheetResult.save(
        BudgetSetInput(monthlyLimit: limit, currency: _currency!),
      ),
    );
  }

  Future<void> _remove() async {
    final l10n = AppLocalizations.of(context)!;
    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.stFormBudgetRemoveTitle(widget.existing!.currency),
        description: l10n.stFormBudgetClearBody,
        destructiveLabel: l10n.stFormBudgetDelete,
        keepLabel: l10n.subTrackerDismiss,
        onConfirm: () => confirmed = true,
      ),
    );
    if (confirmed && mounted) {
      Navigator.of(context).pop(const _BudgetSheetResult.remove());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final existing = widget.existing;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.only(
          start: HoomiOneUi.minimumSideMargin,
          end: HoomiOneUi.minimumSideMargin,
          top: HoomiSpacing.lg,
          bottom: HoomiSpacing.lg,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                existing == null
                    ? l10n.subTrackerBudgetAdd
                    : l10n.stFormBudgetEdit(existing.currency),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              CurrencyPickerField(
                value: _currency,
                onChanged: (val) {
                  if (val != null) setState(() => _currency = val);
                },
                decoration: InputDecoration(labelText: l10n.subTrackerCurrency),
                validator: (val) => val == null || val.isEmpty
                    ? l10n.subTrackerErrorRequired
                    : null,
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _moneyCtl,
                autofocus: existing == null,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _save(),
                decoration: InputDecoration(
                  labelText: l10n.subTrackerBudgetMonthlyLimit,
                  prefixIcon: const Icon(Icons.payments_outlined),
                  suffixText: _currency,
                  errorMaxLines: 2,
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.subTrackerErrorRequired;
                  }
                  final parsed = parseLocalizedAmount(val, locale: _locale);
                  if (parsed == null || parsed <= 0) {
                    return l10n.stFormAmountInvalid;
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.xl),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
                onPressed: _save,
                child: Text(l10n.save),
              ),
              if (existing != null) ...[
                const SizedBox(height: HoomiSpacing.sm),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    minimumSize: const Size(64, 48),
                    foregroundColor: theme.colorScheme.error,
                  ),
                  onPressed: _remove,
                  icon: const Icon(Icons.delete_outline),
                  label: Text(l10n.stFormBudgetDelete),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _BudgetCard extends StatelessWidget {
  const _BudgetCard({
    required this.budget,
    required this.uncounted,
    required this.onTap,
  });

  final BudgetStatusOut budget;

  /// Currencies with active subscriptions and no budget of their own.
  final List<String> uncounted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final colors = theme.extension<HoomiColors>()!;
    final locale = subscriptionIntlLocale(context);

    final pct = budget.limit <= 0 ? 0.0 : budget.spent / budget.limit;
    final progressColor = pct < 0.5
        ? theme.colorScheme.primary
        : pct < 0.85
        ? colors.warning
        : theme.colorScheme.error;
    final percentText = NumberFormat.percentPattern(locale).format(pct);
    final spent = formatSubscriptionMoney(
      context,
      budget.spent,
      budget.currency,
    );
    final limit = formatSubscriptionMoney(
      context,
      budget.limit,
      budget.currency,
    );

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: HoomiSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                    ),
                    child: Text(
                      budget.currency,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (onTap != null)
                    Icon(
                      Icons.edit_outlined,
                      color: colors.inkMuted,
                      size: 20,
                      semanticLabel: l10n.stFormBudgetEdit(budget.currency),
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                spent,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: pct >= 1
                      ? theme.colorScheme.error
                      : theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              // Wrap: "of €50.00" and "64 % used" drop to a second line instead
              // of squeezing each other at 320dp / large text.
              Wrap(
                spacing: HoomiSpacing.md,
                runSpacing: 2,
                children: [
                  Text(
                    '${l10n.subTrackerBudgetLimit}: $limit',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  Text(
                    l10n.stFormBudgetPercentUsed(percentText),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: progressColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: pct.clamp(0.0, 1.0),
                  minHeight: 8,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                  semanticsLabel: l10n.subTrackerBudgetSpentOf(spent, limit),
                ),
              ),
              if (pct >= 1) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: theme.colorScheme.error,
                      size: 16,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Flexible(
                      child: Text(
                        l10n.subTrackerBudgetExceeded,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              if (uncounted.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.stFormBudgetExcluded(uncounted.join(', ')),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
