import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_date.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/currencies/currencies_controller.dart';
import '../../_shared/currencies/currency_picker_field.dart';
import '../data/account_list_controller.dart';
import '../data/budget_form_controller.dart';
import '../data/budget_list_controller.dart';
import '../data/budget_progress_controller.dart';
import '../data/category_list_controller.dart';
import '../data/expenses_repository.dart';
import '../models/expenses_models.dart';
import 'expenses_budget_list_screen.dart' show budgetCycleLabel;
import '../models/expenses_money.dart';

/// Budget create / edit form screen.
///
/// Wire contract (repo_expenses.go `BudgetCreate` / `GetBudgetProgress`):
/// `amount` is major units, `periodStart` / `periodEnd` are RFC 3339 instants
/// and the end is **exclusive** (`transaction_time < periodEnd`). The form
/// shows an inclusive "last day" and sends `lastDay + 1 day` at UTC midnight.
/// Repeating budgets are evaluated by the backend over the current
/// week / month / quarter / year (UTC), so the date pickers only apply to a
/// custom (`none`) period; for repeating cycles the current cycle is sent.
class ExpensesBudgetFormScreen extends ConsumerStatefulWidget {
  const ExpensesBudgetFormScreen({
    super.key,
    this.budgetId,
    this.showAppBar = true,
  });

  final String? budgetId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesBudgetFormScreen> createState() =>
      _ExpensesBudgetFormScreenState();
}

/// Current cycle bounds in UTC, mirroring backend `computeCurrentPeriod`.
/// Returns (start, exclusiveEnd).
@visibleForTesting
(DateTime, DateTime) currentBudgetCycle(RepeatCycle cycle, DateTime nowUtc) {
  final now = nowUtc.toUtc();
  switch (cycle) {
    case RepeatCycle.weekly:
      final monday = DateTime.utc(
        now.year,
        now.month,
        now.day - (now.weekday - 1),
      );
      return (monday, DateTime.utc(monday.year, monday.month, monday.day + 7));
    case RepeatCycle.quarterly:
      final q = ((now.month - 1) ~/ 3) * 3 + 1;
      return (DateTime.utc(now.year, q), DateTime.utc(now.year, q + 3));
    case RepeatCycle.yearly:
      return (DateTime.utc(now.year), DateTime.utc(now.year + 1));
    case RepeatCycle.monthly:
    case RepeatCycle.none:
      return (
        DateTime.utc(now.year, now.month),
        DateTime.utc(now.year, now.month + 1),
      );
  }
}

class _ExpensesBudgetFormScreenState
    extends ConsumerState<ExpensesBudgetFormScreen> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();

  // Calendar dates (no time); the end date is inclusive in the UI.
  late DateTime _periodStart;
  late DateTime _periodEnd;
  String _currency = '';
  RepeatCycle _repeatCycle = RepeatCycle.monthly;
  bool _rollover = false;
  String? _categoryId;
  String? _walletId;
  // Backend update treats a null categoryId / walletId as "unchanged", so a
  // link cannot be removed once set; the "—" option is disabled then.
  String? _originalCategoryId;
  String? _originalWalletId;

  bool _submitting = false;
  bool _loadingExisting = false;
  int _prefillVersion = 0;
  String? _nameError;
  String? _amountError;

  bool get _isEdit => widget.budgetId != null;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _periodStart = DateTime(now.year, now.month, 1);
    _periodEnd = DateTime(now.year, now.month + 1, 0);
    _currency = _initialCurrency();
    if (_isEdit) {
      _loadingExisting = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  String _initialCurrency() {
    final list = ref.read(currenciesControllerProvider);
    if (list.isNotEmpty) return list.first.code;
    return 'EUR';
  }

  Future<void> _prefill() async {
    var budget = ref
        .read(budgetListControllerProvider)
        .budgets
        .where((b) => b.id == widget.budgetId)
        .firstOrNull;
    if (budget == null) {
      // Deep link / list not loaded yet: fetch the single budget.
      try {
        budget = await ref
            .read(expensesRepositoryProvider)
            .fetchBudget(widget.budgetId!);
      } catch (_) {
        budget = null;
      }
    }
    if (!mounted) return;
    if (budget == null) {
      setState(() => _loadingExisting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.expensesBudgetNotFound),
        ),
      );
      return;
    }
    final b = budget;
    setState(() {
      _loadingExisting = false;
      _prefillVersion++;
      _nameController.text = b.name;
      _amountController.text = _formatAmountForInput(b.amount);
      _currency = b.currency;
      final parsedStart = DateTime.tryParse(b.periodStart)?.toUtc();
      if (parsedStart != null) {
        _periodStart = DateTime(
          parsedStart.year,
          parsedStart.month,
          parsedStart.day,
        );
      }
      final parsedEnd = DateTime.tryParse(b.periodEnd)?.toUtc();
      if (parsedEnd != null) {
        // Stored end is exclusive → show the last included day.
        final last = DateTime(
          parsedEnd.year,
          parsedEnd.month,
          parsedEnd.day - 1,
        );
        _periodEnd = last.isBefore(_periodStart) ? _periodStart : last;
      }
      _repeatCycle = b.repeatCycle;
      _rollover = b.rollover;
      _categoryId = b.categoryId;
      _walletId = b.walletId;
      _originalCategoryId = b.categoryId;
      _originalWalletId = b.walletId;
    });
  }

  static String _formatAmountForInput(double amount) {
    return amount == amount.roundToDouble()
        ? amount.toStringAsFixed(0)
        : amount.toStringAsFixed(2);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? nameErr;
    String? amountErr;

    if (_nameController.text.trim().isEmpty) {
      nameErr = l10n.expensesBudgetNameRequired;
    }

    final amt = parseExpensesAmount(
      _amountController.text,
      decimalSeparator: expensesDecimalSeparator(context),
    );
    if (amt == null || amt <= 0) {
      amountErr = l10n.expensesBudgetAmountInvalid;
    }

    setState(() {
      _nameError = nameErr;
      _amountError = amountErr;
    });

    return nameErr == null && amountErr == null;
  }

  Future<void> _pickPeriodStart() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _periodStart,
      firstDate: DateTime(DateTime.now().year - 5),
      lastDate: DateTime(DateTime.now().year + 5),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _periodStart = DateTime(picked.year, picked.month, picked.day);
      if (_periodEnd.isBefore(_periodStart)) {
        _periodEnd = _periodStart;
      }
    });
  }

  Future<void> _pickPeriodEnd() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _periodEnd,
      firstDate: _periodStart,
      lastDate: DateTime(DateTime.now().year + 5),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _periodEnd = DateTime(picked.year, picked.month, picked.day);
    });
  }

  /// (periodStart, periodEnd) wire strings for the current selection.
  (String, String) _wirePeriod() {
    if (_repeatCycle == RepeatCycle.none) {
      final endExclusive = DateTime(
        _periodEnd.year,
        _periodEnd.month,
        _periodEnd.day + 1,
      );
      return (
        apiDateWithMidnightUTC(_periodStart),
        apiDateWithMidnightUTC(endExclusive),
      );
    }
    final (start, end) = currentBudgetCycle(_repeatCycle, DateTime.now());
    return (apiDateWithMidnightUTC(start), apiDateWithMidnightUTC(end));
  }

  Future<void> _submit() async {
    if (_submitting || _loadingExisting || !_validate()) return;
    setState(() => _submitting = true);
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);

    try {
      final amount = parseExpensesAmount(
        _amountController.text,
        decimalSeparator: expensesDecimalSeparator(context),
      )!;
      final (periodStart, periodEnd) = _wirePeriod();
      final currency = _currency.toUpperCase();
      final controller = ref.read(
        budgetFormControllerProvider(widget.budgetId).notifier,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.budgetId!,
          BudgetUpdate(
            name: _nameController.text.trim(),
            amount: amount,
            currency: currency,
            periodStart: periodStart,
            periodEnd: periodEnd,
            repeatCycle: _repeatCycle,
            rollover: _rollover,
            categoryId: _categoryId,
            walletId: _walletId,
          ),
        );
        ref.invalidate(budgetProgressControllerProvider(widget.budgetId!));
      } else {
        await controller.saveCreate(
          BudgetCreate(
            name: _nameController.text.trim(),
            amount: amount,
            currency: currency,
            periodStart: periodStart,
            periodEnd: periodEnd,
            repeatCycle: _repeatCycle,
            rollover: _rollover,
            categoryId: _categoryId,
            walletId: _walletId,
          ),
        );
      }

      unawaited(ref.read(budgetListControllerProvider.notifier).load());

      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEdit
                ? l10n.expensesBudgetUpdatedSuccess
                : l10n.expensesBudgetSavedSuccess,
          ),
        ),
      );
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesBudgetSaveError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    // Budgets sum expense transactions only (GetBudgetProgress), so only
    // expense categories are meaningful — keep the current one selectable.
    final categories = ref
        .watch(categoryListControllerProvider)
        .categories
        .where((c) => c.categoryType == 'expense' || c.id == _categoryId)
        .toList(growable: false);
    final accounts = ref.watch(accountListControllerProvider).activeAccounts;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final categoryValue = categories.any((c) => c.id == _categoryId)
        ? _categoryId
        : null;
    final walletValue = accounts.any((a) => a.id == _walletId)
        ? _walletId
        : null;
    final canSubmit = !_submitting && !_loadingExisting;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: widget.showAppBar
          ? _FormTopBar(
              title: _isEdit
                  ? l10n.expensesBudgetEditTitle
                  : l10n.expensesBudgetAddTitle,
              desk: MediaQuery.sizeOf(context).width >= 900,
              action: _TopSave(
                label: l10n.expensesBudgetSave,
                onPressed: canSubmit ? _submit : null,
              ),
            )
          : null,
      body: SafeArea(
        top: !widget.showAppBar,
        child: _loadingExisting
            ? const LoadingView()
            : HoomiOneUiResponsiveContent(
                maxWidth: HoomiOneUi.formMaxContentWidth,
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HoomiOneUiFormSection(
                        title: l10n.budgetFormBasics,
                        description: '',
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _nameController,
                              maxLength: 64,
                              textCapitalization: TextCapitalization.sentences,
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                labelText: l10n.expensesBudgetNameLabel,
                                errorText: _nameError,
                                counterText: '',
                              ),
                            ),
                            const SizedBox(height: HoomiSpacing.md),
                            TextFormField(
                              controller: _amountController,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              textInputAction: TextInputAction.done,
                              decoration: InputDecoration(
                                labelText: l10n.expensesBudgetAmountLabel,
                                errorText: _amountError,
                                suffixText: _currency.toUpperCase(),
                              ),
                            ),
                            const SizedBox(height: HoomiSpacing.md),
                            CurrencyPickerField(
                              value: _currency.isEmpty ? null : _currency,
                              onChanged: (v) =>
                                  setState(() => _currency = v ?? ''),
                              decoration: InputDecoration(
                                labelText: l10n.expensesBudgetCurrencyLabel,
                              ),
                            ),
                          ],
                        ),
                      ),
                      HoomiOneUiFormSection(
                        title: l10n.expensesBudgetCategoryLabel,
                        description: '',
                        child: Column(
                          children: [
                            DropdownButtonFormField<String?>(
                              key: ValueKey('category-$_prefillVersion'),
                              initialValue: categoryValue,
                              isExpanded: true,
                              decoration: InputDecoration(
                                labelText: l10n.expensesBudgetCategoryLabel,
                              ),
                              items: [
                                DropdownMenuItem<String?>(
                                  value: null,
                                  enabled: _originalCategoryId == null,
                                  child: const Text('—'),
                                ),
                                ...categories.map(
                                  (c) => DropdownMenuItem<String?>(
                                    value: c.id,
                                    child: Text(
                                      c.parentId == null
                                          ? c.name
                                          : '  ${c.name}',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                              onChanged: (v) => setState(() => _categoryId = v),
                            ),
                            const SizedBox(height: HoomiSpacing.md),
                            DropdownButtonFormField<String?>(
                              key: ValueKey('wallet-$_prefillVersion'),
                              initialValue: walletValue,
                              isExpanded: true,
                              decoration: InputDecoration(
                                labelText: l10n.expensesTransactionWalletLabel,
                              ),
                              items: [
                                DropdownMenuItem<String?>(
                                  value: null,
                                  enabled: _originalWalletId == null,
                                  child: const Text('—'),
                                ),
                                ...accounts.map(
                                  (a) => DropdownMenuItem<String?>(
                                    value: a.id,
                                    child: Text(
                                      a.name,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                              onChanged: (v) => setState(() {
                                _walletId = v;
                                // Progress only counts transactions in the
                                // budget currency, so follow the wallet's.
                                final wallet = accounts
                                    .where((a) => a.id == v)
                                    .firstOrNull;
                                if (wallet != null &&
                                    wallet.currency.isNotEmpty) {
                                  _currency = wallet.currency.toUpperCase();
                                }
                              }),
                            ),
                          ],
                        ),
                      ),
                      HoomiOneUiFormSection(
                        title: l10n.expensesBudgetPeriodLabel,
                        description: '',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.expensesBudgetRepeatCycleLabel,
                              style: hText(
                                context,
                                14.5,
                                weight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final c in RepeatCycle.values)
                                  HChip(
                                    label: budgetCycleLabel(l10n, c),
                                    selected: _repeatCycle == c,
                                    onTap: () =>
                                        setState(() => _repeatCycle = c),
                                  ),
                              ],
                            ),
                            if (_repeatCycle == RepeatCycle.none) ...[
                              const SizedBox(height: HoomiSpacing.md),
                              _DatePickerTile(
                                label: l10n.expensesBudgetStartDateLabel,
                                value: _periodStart,
                                locale: locale,
                                onTap: _pickPeriodStart,
                              ),
                              const SizedBox(height: HoomiSpacing.md),
                              _DatePickerTile(
                                label: l10n.expensesBudgetEndDateLabel,
                                value: _periodEnd,
                                locale: locale,
                                onTap: _pickPeriodEnd,
                              ),
                            ],
                            const SizedBox(height: HoomiSpacing.md),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    l10n.expensesBudgetRolloverLabel,
                                    style: hText(context, 16, color: g.ink),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                HToggle(
                                  value: _rollover,
                                  semanticLabel:
                                      l10n.expensesBudgetRolloverLabel,
                                  onChanged: (v) =>
                                      setState(() => _rollover = v),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      HButton(
                        full: true,
                        icon: Icons.check_rounded,
                        label: l10n.expensesBudgetSave,
                        loading: _submitting,
                        onPressed: canSubmit ? _submit : null,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _DatePickerTile extends StatelessWidget {
  const _DatePickerTile({
    required this.label,
    required this.value,
    required this.locale,
    required this.onTap,
  });

  final String label;
  final DateTime value;
  final String locale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(Icons.calendar_today_outlined),
        ),
        child: Text(DateFormat.yMMMd(locale).format(value)),
      ),
    );
  }
}

/// Form top bar (`TopBar left="close"`, `hoomi-screens1.jsx:134`): close,
/// centred title, small primary Save (the Wave 08 form idiom).
///
/// Not the shell GlassTopBar: on desktop that one adds search, bell and
/// Add, which don't belong on a form.
class _FormTopBar extends StatelessWidget implements PreferredSizeWidget {
  const _FormTopBar({required this.title, required this.desk, this.action});

  final String title;
  final Widget? action;

  /// ≥ 900 px: the desktop paddings (22 + 44 + 14 = 80; phone 10 + 44 + 10).
  final bool desk;

  @override
  Size get preferredSize => Size.fromHeight(desk ? 80 : 64);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        desk ? 32 : 16,
        mq.padding.top + (desk ? 22 : 10),
        desk ? 32 : 16,
        desk ? 14 : 10,
      ),
      child: Row(
        children: [
          HIconButton(
            icon: Icons.close_rounded,
            label: l10n.commonClose,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: desk ? TextAlign.start : TextAlign.center,
                style: hText(
                  context,
                  desk ? 22 : 16,
                  weight: desk ? FontWeight.w800 : FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          action ?? const SizedBox(width: 44),
        ],
      ),
    );
  }
}

/// Small primary Save; an accent check icon on narrow / large-text bars so
/// the title keeps its room.
class _TopSave extends StatelessWidget {
  const _TopSave({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    if (MediaQuery.sizeOf(context).width / scale < 400) {
      return HIconButton(
        icon: Icons.check_rounded,
        label: label,
        accent: true,
        onPressed: onPressed,
      );
    }
    // The small pill is 40; stretch it to the 44 px tap-target floor.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: HButton(small: true, label: label, onPressed: onPressed),
    );
  }
}
