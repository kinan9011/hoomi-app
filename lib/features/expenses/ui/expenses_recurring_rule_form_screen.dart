import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/category_list_controller.dart';
import '../data/recurring_rule_form_controller.dart';
import '../data/recurring_rule_list_controller.dart';
import '../data/wallet_list_controller.dart';
import '../models/expenses_models.dart';

/// Recurring rule create / edit form screen.
///
/// T-83-09: Only income and expense types are valid for recurring rules;
/// transfer/fx_transfer are excluded from the dropdown.
class ExpensesRecurringRuleFormScreen extends ConsumerStatefulWidget {
  const ExpensesRecurringRuleFormScreen({super.key, this.ruleId});

  final String? ruleId;

  @override
  ConsumerState<ExpensesRecurringRuleFormScreen> createState() =>
      _ExpensesRecurringRuleFormScreenState();
}

class _ExpensesRecurringRuleFormScreenState
    extends ConsumerState<ExpensesRecurringRuleFormScreen> {
  String? _selectedWalletId;
  TransactionType _selectedType = TransactionType.expense;
  String? _selectedCategoryId;
  RecurringSchedule _selectedSchedule = RecurringSchedule.monthly;
  final _amountController = TextEditingController();
  final _payeeController = TextEditingController();
  final _notesController = TextEditingController();

  bool _submitting = false;
  String? _walletError;
  String? _amountError;

  bool get _isEdit => widget.ruleId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  void _prefill() {
    final rules = ref.read(recurringRuleListControllerProvider).rules;
    final rule = rules.where((r) => r.id == widget.ruleId).firstOrNull;
    if (rule == null || !mounted) return;
    setState(() {
      _selectedWalletId = rule.walletId;
      _selectedType = rule.type;
      _selectedCategoryId = rule.categoryId;
      _selectedSchedule = rule.schedule;
      _amountController.text = rule.amount.toString();
      _payeeController.text = rule.payee;
      _notesController.text = rule.notes;
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _payeeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? walletErr;
    String? amountErr;

    if (_selectedWalletId == null || _selectedWalletId!.isEmpty) {
      walletErr = l10n.expensesRecurringWalletRequired;
    }

    final amountVal = double.tryParse(_amountController.text.trim());
    if (amountVal == null || amountVal <= 0) {
      amountErr = l10n.expensesRecurringAmountInvalid;
    }

    setState(() {
      _walletError = walletErr;
      _amountError = amountErr;
    });

    return walletErr == null && amountErr == null;
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    setState(() => _submitting = true);

    try {
      final amount = double.parse(_amountController.text.trim());
      final controller = ref.read(
        recurringRuleFormControllerProvider(widget.ruleId).notifier,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.ruleId!,
          RecurringRuleUpdate(
            amount: amount,
            type: _selectedType,
            categoryId: _selectedCategoryId,
            schedule: _selectedSchedule,
            payee: _payeeController.text.trim(),
            notes: _notesController.text.trim(),
          ),
        );
      } else {
        await controller.saveCreate(
          RecurringRuleCreate(
            walletId: _selectedWalletId!,
            amount: amount,
            type: _selectedType,
            categoryId: _selectedCategoryId,
            schedule: _selectedSchedule,
            payee: _payeeController.text.trim(),
            notes: _notesController.text.trim(),
          ),
        );
      }

      // Refresh list so detail screen sees updated data.
      ref.read(recurringRuleListControllerProvider.notifier).load();

      if (!mounted) return;
      setState(() => _submitting = false);
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.expensesRecurringSaveError,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final walletState = ref.watch(walletListControllerProvider);
    final wallets = walletState.wallets;
    final categoryState = ref.watch(categoryListControllerProvider);
    final categories = categoryState.categories;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit
              ? l10n.expensesRecurringEditTitle
              : l10n.expensesRecurringAddTitle,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
            ).copyWith(top: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Wallet dropdown (required, disabled in edit mode)
                DropdownButtonFormField<String>(
                  initialValue: _selectedWalletId,
                  decoration: InputDecoration(
                    labelText: l10n.expensesRecurringWalletLabel,
                    errorText: _walletError,
                  ),
                  items: wallets.map((w) {
                    return DropdownMenuItem<String>(
                      value: w.id,
                      child: Text(w.name),
                    );
                  }).toList(),
                  onChanged: (_submitting || _isEdit)
                      ? null
                      : (val) => setState(() {
                          _selectedWalletId = val;
                          _walletError = null;
                        }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Amount field
                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesRecurringAmountLabel,
                    errorText: _amountError,
                  ),
                  onChanged: (_) => setState(() => _amountError = null),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Transaction type dropdown — income/expense only (T-83-09)
                DropdownButtonFormField<TransactionType>(
                  initialValue: _selectedType,
                  decoration: InputDecoration(
                    labelText: l10n.expensesRecurringTypeLabel,
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: TransactionType.income,
                      child: Text('Income'),
                    ),
                    DropdownMenuItem(
                      value: TransactionType.expense,
                      child: Text('Expense'),
                    ),
                  ],
                  onChanged: _submitting
                      ? null
                      : (val) => setState(
                          () => _selectedType = val ?? TransactionType.expense,
                        ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Category dropdown (optional)
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategoryId,
                  decoration: InputDecoration(
                    labelText: l10n.expensesRecurringCategoryLabel,
                  ),
                  items: [
                    const DropdownMenuItem<String>(
                      value: null,
                      child: Text('None'),
                    ),
                    ...categories.map((cat) {
                      return DropdownMenuItem<String>(
                        value: cat.id,
                        child: Text(cat.name),
                      );
                    }),
                  ],
                  onChanged: _submitting
                      ? null
                      : (val) => setState(() => _selectedCategoryId = val),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Schedule dropdown
                DropdownButtonFormField<RecurringSchedule>(
                  initialValue: _selectedSchedule,
                  decoration: InputDecoration(
                    labelText: l10n.expensesRecurringScheduleLabel,
                  ),
                  items: [
                    DropdownMenuItem(
                      value: RecurringSchedule.daily,
                      child: Text(l10n.expensesRecurringScheduleDaily),
                    ),
                    DropdownMenuItem(
                      value: RecurringSchedule.weekly,
                      child: Text(l10n.expensesRecurringScheduleWeekly),
                    ),
                    DropdownMenuItem(
                      value: RecurringSchedule.monthly,
                      child: Text(l10n.expensesRecurringScheduleMonthly),
                    ),
                    DropdownMenuItem(
                      value: RecurringSchedule.yearly,
                      child: Text(l10n.expensesRecurringScheduleYearly),
                    ),
                  ],
                  onChanged: _submitting
                      ? null
                      : (val) => setState(
                          () => _selectedSchedule =
                              val ?? RecurringSchedule.monthly,
                        ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Payee field (optional)
                TextFormField(
                  controller: _payeeController,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesRecurringPayeeLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Notes field (optional)
                TextFormField(
                  controller: _notesController,
                  enabled: !_submitting,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.expensesRecurringNotesLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xl),
                // Save button
                FilledButton(
                  onPressed: _submitting ? null : _submit,
                  child: _submitting
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.accentInk,
                          ),
                        )
                      : Text(l10n.expensesRecurringSave),
                ),
                const SizedBox(height: HoomiSpacing.xl2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
