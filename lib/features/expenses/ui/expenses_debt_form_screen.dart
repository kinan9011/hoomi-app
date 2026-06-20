import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/debt_form_controller.dart';
import '../data/debt_list_controller.dart';
import '../models/expenses_models.dart';

/// Debt create / edit form screen.
///
/// T-83-07: Amount <= 0 is rejected by _validate().
/// Settlement is NOT done here — it lives on the detail screen.
class ExpensesDebtFormScreen extends ConsumerStatefulWidget {
  const ExpensesDebtFormScreen({super.key, this.debtId});

  final String? debtId;

  @override
  ConsumerState<ExpensesDebtFormScreen> createState() =>
      _ExpensesDebtFormScreenState();
}

class _ExpensesDebtFormScreenState
    extends ConsumerState<ExpensesDebtFormScreen> {
  final _counterpartyController = TextEditingController();
  final _amountController = TextEditingController();
  final _currencyController = TextEditingController(text: 'USD');
  final _notesController = TextEditingController();
  DebtDirection _selectedDirection = DebtDirection.iOwe;
  DateTime? _dueDate;

  bool _submitting = false;
  String? _counterpartyError;
  String? _amountError;
  String? _currencyError;

  bool get _isEdit => widget.debtId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  void _prefill() {
    final debts = ref.read(debtListControllerProvider).debts;
    final debt = debts.where((d) => d.id == widget.debtId).firstOrNull;
    if (debt == null || !mounted) return;
    setState(() {
      _counterpartyController.text = debt.counterparty;
      _amountController.text = debt.amount.toString();
      _currencyController.text = debt.currency;
      _selectedDirection = debt.direction;
      _dueDate = debt.dueDate;
      _notesController.text = debt.notes;
    });
  }

  @override
  void dispose() {
    _counterpartyController.dispose();
    _amountController.dispose();
    _currencyController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? cpErr;
    String? amountErr;
    String? currencyErr;

    if (_counterpartyController.text.trim().isEmpty) {
      cpErr = l10n.expensesDebtCounterpartyRequired;
    }

    final amountVal = double.tryParse(_amountController.text.trim());
    if (amountVal == null || amountVal <= 0) {
      amountErr = l10n.expensesDebtAmountInvalid;
    }

    if (_currencyController.text.trim().isEmpty) {
      currencyErr = l10n.expensesDebtCurrencyRequired;
    }

    setState(() {
      _counterpartyError = cpErr;
      _amountError = amountErr;
      _currencyError = currencyErr;
    });

    return cpErr == null && amountErr == null && currencyErr == null;
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    setState(() => _submitting = true);

    try {
      final amount = double.parse(_amountController.text.trim());
      final controller = ref.read(
        debtFormControllerProvider(widget.debtId).notifier,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.debtId!,
          DebtUpdate(
            counterparty: _counterpartyController.text.trim(),
            amount: amount,
            currency: _currencyController.text.trim().toUpperCase(),
            direction: _selectedDirection,
            dueDate: _dueDate,
            notes: _notesController.text.trim(),
          ),
        );
      } else {
        await controller.saveCreate(
          DebtCreate(
            counterparty: _counterpartyController.text.trim(),
            amount: amount,
            currency: _currencyController.text.trim().toUpperCase(),
            direction: _selectedDirection,
            dueDate: _dueDate,
            notes: _notesController.text.trim(),
          ),
        );
      }

      // Refresh list so detail screen sees updated data.
      ref.read(debtListControllerProvider.notifier).load();

      if (!mounted) return;
      setState(() => _submitting = false);
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.expensesDebtSaveError),
        ),
      );
    }
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (!mounted || picked == null) return;
    setState(() => _dueDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? l10n.expensesDebtEditTitle : l10n.expensesDebtAddTitle,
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
                // Counterparty field (required)
                TextFormField(
                  controller: _counterpartyController,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesDebtCounterpartyLabel,
                    hintText: l10n.expensesDebtCounterpartyHint,
                    errorText: _counterpartyError,
                  ),
                  onChanged: (_) => setState(() => _counterpartyError = null),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Amount field (required, positive)
                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesDebtAmountLabel,
                    errorText: _amountError,
                  ),
                  onChanged: (_) => setState(() => _amountError = null),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Currency field (required)
                TextFormField(
                  controller: _currencyController,
                  enabled: !_submitting,
                  maxLength: 10,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    labelText: l10n.expensesDebtCurrencyLabel,
                    errorText: _currencyError,
                    counterText: '',
                  ),
                  onChanged: (_) => setState(() => _currencyError = null),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Direction toggle
                Text(
                  l10n.expensesDebtDirectionLabel,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: colors.inkMuted,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                SegmentedButton<DebtDirection>(
                  segments: [
                    ButtonSegment(
                      value: DebtDirection.iOwe,
                      label: Text(l10n.expensesDebtDirectionIOwe),
                    ),
                    ButtonSegment(
                      value: DebtDirection.owedToMe,
                      label: Text(l10n.expensesDebtDirectionOwedToMe),
                    ),
                  ],
                  selected: {_selectedDirection},
                  onSelectionChanged: _submitting
                      ? null
                      : (val) => setState(() {
                          _selectedDirection = val.first;
                        }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Due date picker (optional)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.expensesDebtDueDateLabel),
                  subtitle: _dueDate != null
                      ? Text(
                          '${_dueDate!.year}-${_dueDate!.month.toString().padLeft(2, '0')}-${_dueDate!.day.toString().padLeft(2, '0')}',
                        )
                      : null,
                  trailing: const Icon(Icons.calendar_today_outlined),
                  onTap: _submitting ? null : _pickDueDate,
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Notes field (optional)
                TextFormField(
                  controller: _notesController,
                  enabled: !_submitting,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.expensesDebtNotesLabel,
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
                      : Text(l10n.expensesDebtSave),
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
