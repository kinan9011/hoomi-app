import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/account_list_controller.dart';
import '../../data/category_list_controller.dart';
import '../../data/money_hub_provider.dart';
import '../../data/transaction_form_controller.dart';
import '../../data/transaction_list_controller.dart';
import '../../models/expenses_models.dart';
import '../../models/expenses_money.dart';
import 'category_tile.dart' show categoryIconFromName;

/// Opens "Add an expense" (`ExpenseSheet`, `hoomi-screens2.jsx:165-193`):
/// amount, category and wallet, saved with the transaction form's create
/// call; "More options" opens the full form instead.
Future<void> showExpenseQuickSheet(BuildContext context) async {
  final dismissible = ValueNotifier<bool>(true);
  try {
    await showGlassSheet<void>(
      context,
      title: AppLocalizations.of(context)!.expenseSheetTitle,
      dismissible: dismissible,
      builder: (_) => ExpenseQuickSheet(dismissible: dismissible),
    );
  } finally {
    dismissible.dispose();
  }
}

/// Wallets an expense can be booked on: active leaf wallets (the
/// transaction form's rule for a new transaction).
List<AccountOut> _bookable(List<AccountOut> all) {
  final parents = {for (final a in all) ?a.parentAccountId};
  return [
    for (final a in all)
      if (!parents.contains(a.id) && a.status == AccountStatus.active) a,
  ];
}

/// Expense categories, most used first (stable for ties).
List<CategoryOut> _expenseCategories(List<CategoryOut> all) {
  final list = [
    for (final c in all)
      if (c.categoryType == null ||
          c.categoryType == 'expense' ||
          c.categoryType == 'both')
        c,
  ];
  final order = {for (final (i, c) in list.indexed) c.id: i};
  return list..sort((a, b) {
    final byUse = b.transactionCount.compareTo(a.transactionCount);
    return byUse != 0 ? byUse : order[a.id]!.compareTo(order[b.id]!);
  });
}

String _currencySymbol(BuildContext context, String code) {
  try {
    return NumberFormat.simpleCurrency(
      locale: Localizations.localeOf(context).toString(),
      name: code.toUpperCase(),
    ).currencySymbol;
  } catch (_) {
    return code.toUpperCase();
  }
}

class ExpenseQuickSheet extends ConsumerStatefulWidget {
  const ExpenseQuickSheet({super.key, this.dismissible});

  /// Cleared while saving, so the sheet cannot be closed mid-request.
  final ValueNotifier<bool>? dismissible;

  @override
  ConsumerState<ExpenseQuickSheet> createState() => _ExpenseQuickSheetState();
}

class _ExpenseQuickSheetState extends ConsumerState<ExpenseQuickSheet> {
  static const _topCategories = 6;

  final _amount = TextEditingController();
  String? _categoryId;
  String? _accountId;
  bool _allCategories = false;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  double? get _parsed => parseExpensesAmount(
    _amount.text,
    decimalSeparator: expensesDecimalSeparator(context),
  );

  AccountOut? _wallet(List<AccountOut> wallets) =>
      wallets.where((a) => a.id == _accountId).firstOrNull ??
      wallets.firstOrNull;

  Future<void> _save(AccountOut wallet) async {
    if (_saving) return;
    final l10n = AppLocalizations.of(context)!;
    final amount = _parsed;
    if (amount == null || amount <= 0) {
      setState(() => _error = l10n.expenseSheetAmountRequired);
      return;
    }
    final navigator = Navigator.of(context);
    final saved = l10n.expenseSheetSaved(
      formatExpensesMoney(context, amount, currency: wallet.currency),
    );
    final now = DateTime.now();
    setState(() {
      _saving = true;
      _error = null;
    });
    widget.dismissible?.value = false;
    final TransactionOut tx;
    try {
      tx = await ref
          .read(transactionFormControllerProvider(null).notifier)
          .saveCreate(
            TransactionCreate(
              type: TransactionType.expense,
              accountId: wallet.id,
              categoryId: _categoryId,
              amount: expensesMajorToMinor(amount),
              transactionTime: now.millisecondsSinceEpoch.toString(),
              timezoneUtcOffset: now.timeZoneOffset.inMinutes,
            ),
          );
    } catch (_) {
      if (!mounted) return;
      widget.dismissible?.value = true;
      setState(() {
        _saving = false;
        _error = l10n.expensesTransactionSaveError;
      });
      return;
    }
    if (!mounted) return;
    refreshTransactionViews(ref, accountIds: {tx.accountId});
    ref.invalidate(moneyHubProvider);
    widget.dismissible?.value = true;
    navigator.pop();
    showHToast(navigator.context, saved);
  }

  /// Full transaction form, carrying over the amount, wallet and category.
  void _moreOptions(AccountOut wallet) {
    final amount = _parsed;
    final router = GoRouter.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    Navigator.of(context).pop();
    router
        .push(
          Uri(
            path: Routes.expensesTransactionCreate_,
            queryParameters: {
              'accountId': wallet.id,
              if (amount != null && amount > 0)
                'amount': amount.toStringAsFixed(2),
              'categoryId': ?_categoryId,
            },
          ).toString(),
        )
        // The hub may be underneath: show what the full form saved.
        .then((_) => container.invalidate(moneyHubProvider));
  }

  void _addWallet() {
    final router = GoRouter.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    Navigator.of(context).pop();
    router
        .push(Routes.expensesWalletCreate_)
        .then((_) => container.invalidate(moneyHubProvider));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final accounts = ref.watch(accountListControllerProvider);
    final categories = _expenseCategories(
      ref.watch(categoryListControllerProvider).categories,
    );
    final wallets = _bookable(accounts.accounts);
    final wallet = _wallet(wallets);
    final label = hText(context, 14, weight: FontWeight.w700, color: g.inkSoft);

    if (wallet == null) {
      if (accounts.status == AccountListStatus.loaded) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.expenseSheetNoWallet, style: hText(context, 15)),
            const SizedBox(height: 16),
            HButton(
              full: true,
              icon: Icons.add_card_rounded,
              label: l10n.expensesAddWalletCta,
              onPressed: _addWallet,
            ),
          ],
        );
      }
      if (accounts.status == AccountListStatus.error) {
        return Text(l10n.expensesWalletsLoadError, style: hText(context, 15));
      }
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final shown = _allCategories
        ? categories
        : categories.take(_topCategories).toList(growable: false);
    final big = hText(context, 52, weight: FontWeight.w800, letterSpacing: -1);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 4),
        Text(
          l10n.expenseSheetHowMuch,
          textAlign: TextAlign.center,
          style: label,
        ),
        // The 52 px figure would not fit a phone at 2x text.
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Flexible(
                child: Text(
                  _currencySymbol(context, wallet.currency),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: big.copyWith(fontSize: 40),
                ),
              ),
              const SizedBox(width: 4),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 200),
                child: IntrinsicWidth(
                  child: Semantics(
                    label: l10n.expensesTransactionAmountLabel,
                    child: TextField(
                      controller: _amount,
                      autofocus: true,
                      enabled: !_saving,
                      textAlign: TextAlign.center,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.done,
                      onChanged: (_) {
                        if (_error != null) setState(() => _error = null);
                      },
                      onSubmitted: (_) => _save(wallet),
                      style: big,
                      cursorColor: g.accent,
                      decoration: InputDecoration(
                        isDense: true,
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minWidth: 80),
                        hintText: '0',
                        hintStyle: big.copyWith(
                          color: g.ink.withValues(alpha: 0.35),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        if (categories.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 8),
            child: Text(l10n.expenseSheetWhatFor, style: label),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in shown)
                HChip(
                  label: c.name,
                  icon: categoryIconFromName(c.icon),
                  selected: c.id == _categoryId,
                  onTap: _saving
                      ? null
                      : () => setState(
                          () => _categoryId = c.id == _categoryId ? null : c.id,
                        ),
                ),
              if (!_allCategories && categories.length > _topCategories)
                HChip(
                  label: l10n.expenseSheetMoreCategories,
                  icon: Icons.more_horiz_rounded,
                  onTap: () => setState(() => _allCategories = true),
                ),
            ],
          ),
          const SizedBox(height: 18),
        ],
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 8),
          child: Text(l10n.expenseSheetPaidFrom, style: label),
        ),
        if (wallets.length <= 3)
          HSeg<String>(
            value: wallet.id,
            options: [
              for (final w in wallets) HSegOption(value: w.id, label: w.name),
            ],
            onChanged: (id) {
              if (!_saving) setState(() => _accountId = id);
            },
          )
        else
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: [
                for (final (i, w) in wallets.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  HChip(
                    label: w.name,
                    selected: w.id == wallet.id,
                    onTap: _saving
                        ? null
                        : () => setState(() => _accountId = w.id),
                  ),
                ],
              ],
            ),
          ),
        if (_error != null) ...[
          const SizedBox(height: 14),
          Semantics(
            liveRegion: true,
            child: Row(
              children: [
                Icon(Icons.error_rounded, size: 18, color: g.danger.fg),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _error!,
                    style: hText(
                      context,
                      13.5,
                      weight: FontWeight.w700,
                      color: g.danger.fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
        HButton(
          full: true,
          icon: Icons.check_rounded,
          label: l10n.expenseSheetSave,
          loading: _saving,
          onPressed: _saving ? null : () => _save(wallet),
        ),
        const SizedBox(height: 8),
        HButton.ghost(
          full: true,
          label: l10n.moreOptions,
          onPressed: _saving ? null : () => _moreOptions(wallet),
        ),
      ],
    );
  }
}
