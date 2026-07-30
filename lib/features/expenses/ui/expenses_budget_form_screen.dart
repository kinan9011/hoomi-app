import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_date.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/currencies/currencies_controller.dart';
import '../../_shared/currencies/currency_picker_field.dart';
import '../data/account_list_controller.dart';
import '../data/budget_form_controller.dart';
import '../data/budget_list_controller.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';

/// Budget create / edit form screen.
///
/// Mirrors the Vue `BudgetFormDialog.vue` reference: period inputs use a date
/// picker (so the wire-format `yyyy-MM-dd` is always populated), defaults are
/// today + last day of next month, currency is selected from the app's
/// currencies list, and category / wallet dropdowns source from the existing
/// list controllers (with a `—` None option that serializes to `null`).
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

class _ExpensesBudgetFormScreenState
    extends ConsumerState<ExpensesBudgetFormScreen> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();

  late DateTime _periodStart;
  late DateTime _periodEnd;
  String _currency = '';
  RepeatCycle _repeatCycle = RepeatCycle.monthly;
  bool _rollover = false;
  String? _categoryId;
  String? _walletId;

  bool _submitting = false;
  String? _nameError;
  String? _amountError;

  bool get _isEdit => widget.budgetId != null;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _periodStart = DateTime(now.year, now.month, now.day);
    final nextMonthFirst = DateTime(now.year, now.month + 1, 1);
    _periodEnd = DateTime(
      nextMonthFirst.year,
      nextMonthFirst.month + 1,
      0,
    );
    _currency = _initialCurrency();
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  String _initialCurrency() {
    final list = ref.read(currenciesControllerProvider);
    if (list.isNotEmpty) return list.first.code;
    return 'EUR';
  }

  void _prefill() {
    final budgets = ref.read(budgetListControllerProvider).budgets;
    final budget = budgets.where((b) => b.id == widget.budgetId).firstOrNull;
    if (budget == null || !mounted) return;
    setState(() {
      _nameController.text = budget.name;
      _amountController.text = budget.amount.toString();
      _currency = budget.currency;
      final parsedStart = DateTime.tryParse(budget.periodStart);
      if (parsedStart != null) {
        _periodStart = DateTime(
          parsedStart.year,
          parsedStart.month,
          parsedStart.day,
        );
      }
      final parsedEnd = DateTime.tryParse(budget.periodEnd);
      if (parsedEnd != null) {
        _periodEnd = DateTime(
          parsedEnd.year,
          parsedEnd.month,
          parsedEnd.day,
        );
      }
      _repeatCycle = budget.repeatCycle;
      _rollover = budget.rollover;
      _categoryId = budget.categoryId;
      _walletId = budget.walletId;
    });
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

    final amt = double.tryParse(_amountController.text.trim());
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

  Future<void> _submit() async {
    if (!_validate()) return;
    setState(() => _submitting = true);

    try {
      final amount = double.parse(_amountController.text.trim());
      final periodStart = apiDateWithMidnightUTC(_periodStart);
      final periodEnd = apiDateWithMidnightUTC(_periodEnd);
      final controller = ref.read(
        budgetFormControllerProvider(widget.budgetId).notifier,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.budgetId!,
          BudgetUpdate(
            name: _nameController.text.trim(),
            amount: amount,
            currency: _currency,
            periodStart: periodStart,
            periodEnd: periodEnd,
            repeatCycle: _repeatCycle,
            rollover: _rollover,
            categoryId: _categoryId,
            walletId: _walletId,
          ),
        );
      } else {
        await controller.saveCreate(
          BudgetCreate(
            name: _nameController.text.trim(),
            amount: amount,
            currency: _currency,
            periodStart: periodStart,
            periodEnd: periodEnd,
            repeatCycle: _repeatCycle,
            rollover: _rollover,
            categoryId: _categoryId,
            walletId: _walletId,
          ),
        );
      }

      ref.read(budgetListControllerProvider.notifier).load();

      if (!mounted) return;
      setState(() => _submitting = false);
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.expensesBudgetSaveError),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final accounts = ref.watch(accountListControllerProvider).activeAccounts;

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(
                _isEdit
                    ? l10n.expensesBudgetEditTitle
                    : l10n.expensesBudgetAddTitle,
              ),
            )
          : null,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _submitting,
        submitLabel: l10n.expensesBudgetSave,
        cancelLabel: l10n.expensesBudgetDeleteCancel,
        onCancel: () => context.pop(),
        onSubmit: _submit,
      ),
      body: SafeArea(
        child: HoomiOneUiResponsiveContent(
          maxWidth: HoomiOneUi.formMaxContentWidth,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HoomiOneUiFormSection(
                    title: l10n.expensesBudgetTitle,
                    description: '',
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: l10n.expensesBudgetNameLabel,
                            errorText: _nameError,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _amountController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: l10n.expensesBudgetAmountLabel,
                            errorText: _amountError,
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
                  const SizedBox(height: HoomiSpacing.xl),
                  HoomiOneUiFormSection(
                    title: l10n.expensesBudgetCategoryLabel,
                    description: '',
                    child: Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String?>(
                            initialValue: _categoryId,
                            decoration: InputDecoration(
                              labelText: l10n.expensesBudgetCategoryLabel,
                            ),
                            items: [
                              const DropdownMenuItem<String?>(
                                value: null,
                                child: Text('—'),
                              ),
                              ...categories.map(
                                (c) => DropdownMenuItem<String?>(
                                  value: c.id,
                                  child: Text(
                                    c.name,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                            onChanged: (v) =>
                                setState(() => _categoryId = v),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Expanded(
                          child: DropdownButtonFormField<String?>(
                            initialValue: _walletId,
                            decoration: InputDecoration(
                              labelText: l10n.expensesTransactionWalletLabel,
                            ),
                            items: [
                              const DropdownMenuItem<String?>(
                                value: null,
                                child: Text('—'),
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
                            onChanged: (v) =>
                                setState(() => _walletId = v),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xl),
                  HoomiOneUiFormSection(
                    title: l10n.expensesBudgetPeriodStartLabel,
                    description: '',
                    child: Column(
                      children: [
                        _DatePickerTile(
                          label: l10n.expensesBudgetPeriodStartLabel,
                          value: _periodStart,
                          onTap: _pickPeriodStart,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        _DatePickerTile(
                          label: l10n.expensesBudgetPeriodEndLabel,
                          value: _periodEnd,
                          onTap: _pickPeriodEnd,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        DropdownButtonFormField<RepeatCycle>(
                          initialValue: _repeatCycle,
                          decoration: InputDecoration(
                            labelText: l10n.expensesBudgetRepeatCycleLabel,
                          ),
                          items: RepeatCycle.values
                              .map(
                                (c) => DropdownMenuItem<RepeatCycle>(
                                  value: c,
                                  child: Text(c.wireValue),
                                ),
                              )
                              .toList(),
                          onChanged: (v) => setState(
                            () => _repeatCycle = v ?? RepeatCycle.monthly,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xl),
                  HoomiOneUiFormSection(
                    title: l10n.expensesBudgetRolloverLabel,
                    description: '',
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.expensesBudgetRolloverLabel),
                      value: _rollover,
                      onChanged: (v) => setState(() => _rollover = v),
                    ),
                  ),
                ],
              ),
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
    required this.onTap,
  });

  final String label;
  final DateTime value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(labelText: label),
        child: Text(DateFormat('yyyy-MM-dd').format(value)),
      ),
    );
  }
}