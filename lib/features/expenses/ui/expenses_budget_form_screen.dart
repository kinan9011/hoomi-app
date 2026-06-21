import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/budget_form_controller.dart';
import '../data/budget_list_controller.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';

/// Budget create / edit form screen.
class ExpensesBudgetFormScreen extends ConsumerStatefulWidget {
  const ExpensesBudgetFormScreen({super.key, this.budgetId});

  final String? budgetId;

  @override
  ConsumerState<ExpensesBudgetFormScreen> createState() =>
      _ExpensesBudgetFormScreenState();
}

class _ExpensesBudgetFormScreenState
    extends ConsumerState<ExpensesBudgetFormScreen> {
  String? _selectedCategoryId;
  BudgetPeriod _selectedPeriod = BudgetPeriod.monthly;
  final _limitController = TextEditingController();
  final _alertThresholdController = TextEditingController(text: '0.75');
  DateTime? _startDate;
  DateTime? _endDate;

  bool _submitting = false;
  String? _categoryError;
  String? _limitError;
  String? _alertThresholdError;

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
      _selectedCategoryId = budget.categoryId;
      _selectedPeriod = budget.period;
      _limitController.text = budget.limit.toString();
      _alertThresholdController.text = budget.alertThreshold.toString();
      _startDate = budget.startDate;
      _endDate = budget.endDate;
    });
  }

  @override
  void dispose() {
    _limitController.dispose();
    _alertThresholdController.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? catErr;
    String? limitErr;
    String? threshErr;

    if (_selectedCategoryId == null || _selectedCategoryId!.isEmpty) {
      catErr = l10n.expensesBudgetCategoryRequired;
    }

    final limitVal = double.tryParse(_limitController.text.trim());
    if (limitVal == null || limitVal <= 0) {
      limitErr = l10n.expensesBudgetLimitInvalid;
    }

    final threshVal = double.tryParse(_alertThresholdController.text.trim());
    if (threshVal == null || threshVal <= 0.0 || threshVal > 1.0) {
      threshErr = l10n.expensesBudgetAlertThresholdHint;
    }

    setState(() {
      _categoryError = catErr;
      _limitError = limitErr;
      _alertThresholdError = threshErr;
    });

    return catErr == null && limitErr == null && threshErr == null;
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    setState(() => _submitting = true);

    try {
      final limit = double.parse(_limitController.text.trim());
      final alertThreshold = double.parse(
        _alertThresholdController.text.trim(),
      );
      final controller = ref.read(
        budgetFormControllerProvider(widget.budgetId).notifier,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.budgetId!,
          BudgetUpdate(
            period: _selectedPeriod,
            limit: limit,
            alertThreshold: alertThreshold,
            startDate: _startDate,
            endDate: _endDate,
          ),
        );
      } else {
        await controller.saveCreate(
          BudgetCreate(
            categoryId: _selectedCategoryId!,
            period: _selectedPeriod,
            limit: limit,
            alertThreshold: alertThreshold,
            startDate: _startDate,
            endDate: _endDate,
          ),
        );
      }

      // Refresh list so BudgetDetailScreen sees updated data.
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

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (!mounted || picked == null) return;
    setState(() => _startDate = picked);
  }

  Future<void> _pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? (_startDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (!mounted || picked == null) return;
    setState(() => _endDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final categoryState = ref.watch(categoryListControllerProvider);
    final categories = categoryState.categories;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? l10n.expensesBudgetEditTitle : l10n.expensesBudgetAddTitle,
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
                // Category dropdown
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategoryId,
                  decoration: InputDecoration(
                    labelText: l10n.expensesBudgetCategoryLabel,
                    errorText: _categoryError,
                  ),
                  items: categories.map((cat) {
                    return DropdownMenuItem<String>(
                      value: cat.id,
                      child: Text(cat.name),
                    );
                  }).toList(),
                  onChanged: _submitting
                      ? null
                      : (val) => setState(() {
                          _selectedCategoryId = val;
                          _categoryError = null;
                        }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Period dropdown
                DropdownButtonFormField<BudgetPeriod>(
                  initialValue: _selectedPeriod,
                  decoration: InputDecoration(
                    labelText: l10n.expensesBudgetPeriodLabel,
                  ),
                  items: [
                    DropdownMenuItem(
                      value: BudgetPeriod.monthly,
                      child: Text(l10n.expensesBudgetPeriodMonthly),
                    ),
                    DropdownMenuItem(
                      value: BudgetPeriod.weekly,
                      child: Text(l10n.expensesBudgetPeriodWeekly),
                    ),
                    DropdownMenuItem(
                      value: BudgetPeriod.custom,
                      child: Text(l10n.expensesBudgetPeriodCustom),
                    ),
                  ],
                  onChanged: _submitting
                      ? null
                      : (val) => setState(
                          () => _selectedPeriod = val ?? BudgetPeriod.monthly,
                        ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Limit field
                TextFormField(
                  controller: _limitController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesBudgetLimitLabel,
                    errorText: _limitError,
                  ),
                  onChanged: (_) => setState(() => _limitError = null),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Alert threshold field
                TextFormField(
                  controller: _alertThresholdController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesBudgetAlertThresholdLabel,
                    hintText: l10n.expensesBudgetAlertThresholdHint,
                    errorText: _alertThresholdError,
                  ),
                  onChanged: (_) => setState(() => _alertThresholdError = null),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Start date picker
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.expensesBudgetStartDateLabel),
                  subtitle: _startDate != null
                      ? Text(
                          '${_startDate!.year}-${_startDate!.month.toString().padLeft(2, '0')}-${_startDate!.day.toString().padLeft(2, '0')}',
                        )
                      : null,
                  trailing: const Icon(Icons.calendar_today_outlined),
                  onTap: _submitting ? null : _pickStartDate,
                ),
                // End date picker (always shown; required for custom)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.expensesBudgetEndDateLabel),
                  subtitle: _endDate != null
                      ? Text(
                          '${_endDate!.year}-${_endDate!.month.toString().padLeft(2, '0')}-${_endDate!.day.toString().padLeft(2, '0')}',
                        )
                      : null,
                  trailing: const Icon(Icons.calendar_today_outlined),
                  onTap: _submitting ? null : _pickEndDate,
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
                      : Text(l10n.expensesBudgetSave),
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
