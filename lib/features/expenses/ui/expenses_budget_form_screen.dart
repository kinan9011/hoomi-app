import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/budget_form_controller.dart';
import '../data/budget_list_controller.dart';
import '../models/expenses_models.dart';

/// Budget create / edit form screen.
class ExpensesBudgetFormScreen extends ConsumerStatefulWidget {
  const ExpensesBudgetFormScreen({super.key, this.budgetId, this.showAppBar = true});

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
  final _currencyController = TextEditingController(text: 'EUR');
  final _periodStartController = TextEditingController();
  final _periodEndController = TextEditingController();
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
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  void _prefill() {
    final budgets = ref.read(budgetListControllerProvider).budgets;
    final budget = budgets.where((b) => b.id == widget.budgetId).firstOrNull;
    if (budget == null || !mounted) return;
    setState(() {
      _nameController.text = budget.name;
      _amountController.text = budget.amount.toString();
      _currencyController.text = budget.currency;
      _periodStartController.text = budget.periodStart;
      _periodEndController.text = budget.periodEnd;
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
    _currencyController.dispose();
    _periodStartController.dispose();
    _periodEndController.dispose();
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

  Future<void> _submit() async {
    if (!_validate()) return;
    setState(() => _submitting = true);

    try {
      final amount = double.parse(_amountController.text.trim());
      final controller = ref.read(
        budgetFormControllerProvider(widget.budgetId).notifier,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.budgetId!,
          BudgetUpdate(
            name: _nameController.text.trim(),
            amount: amount,
            currency: _currencyController.text.trim(),
            periodStart: _periodStartController.text.trim(),
            periodEnd: _periodEndController.text.trim(),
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
            currency: _currencyController.text.trim(),
            periodStart: _periodStartController.text.trim(),
            periodEnd: _periodEndController.text.trim(),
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

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(
                _isEdit ? l10n.expensesBudgetEditTitle : l10n.expensesBudgetAddTitle,
              ),
            )
          : null,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _submitting,
        submitLabel: l10n.expensesBudgetSave,
        cancelLabel: l10n.expensesBudgetDeleteCancel, // using as general cancel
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
                    title: l10n.expensesBudgetTitle, // or 'Name & Amount' if there was a key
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
                        TextFormField(
                          controller: _currencyController,
                          decoration: InputDecoration(
                            labelText: l10n.expensesBudgetCurrencyLabel,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xl),
                  HoomiOneUiFormSection(
                    title: l10n.expensesBudgetPeriodStartLabel, // Placeholder for period
                    description: '',
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _periodStartController,
                          decoration: InputDecoration(
                            labelText: l10n.expensesBudgetPeriodStartLabel,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _periodEndController,
                          decoration: InputDecoration(
                            labelText: l10n.expensesBudgetPeriodEndLabel,
                          ),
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
                          onChanged: (v) =>
                              setState(() => _repeatCycle = v ?? RepeatCycle.monthly),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xl),
                  HoomiOneUiFormSection(
                    title: 'Options', // Doesn't have translation based on previous code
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
