import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_contract_form_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';

/// Create and edit form for utility meter contracts.
class UtilitiesContractFormScreen extends ConsumerStatefulWidget {
  const UtilitiesContractFormScreen({
    super.key,
    required this.meterId,
    this.contractId,
  });

  final String meterId;
  final String? contractId;

  @override
  ConsumerState<UtilitiesContractFormScreen> createState() =>
      _UtilitiesContractFormScreenState();
}

class _UtilitiesContractFormScreenState
    extends ConsumerState<UtilitiesContractFormScreen> {
  final _allowanceAmountController = TextEditingController();
  final _allowanceUnitController = TextEditingController();
  final _standingChargeController = TextEditingController();
  final _prepaymentController = TextEditingController();
  final _costTierRulesController = TextEditingController();

  BillingCycle? _billingCycle;
  DateTime? _startDate;
  DateTime? _endDate;

  String? _allowanceAmountError;
  String? _billingCycleError;
  String? _standingChargeError;
  String? _endDateError;

  bool _isLoading = false;
  bool _submitting = false;

  bool get _isEdit => widget.contractId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _isLoading = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadContract());
    }
  }

  @override
  void dispose() {
    _allowanceAmountController.dispose();
    _allowanceUnitController.dispose();
    _standingChargeController.dispose();
    _prepaymentController.dispose();
    _costTierRulesController.dispose();
    super.dispose();
  }

  Future<void> _loadContract() async {
    try {
      final contract = await ref
          .read(utilitiesRepositoryProvider)
          .fetchContract(widget.meterId, widget.contractId!);
      if (!mounted) return;
      setState(() {
        _allowanceAmountController.text = contract.allowanceAmount.toString();
        _allowanceUnitController.text = contract.allowanceUnit;
        _standingChargeController.text = contract.standingCharge > 0
            ? contract.standingCharge.toString()
            : '';
        _prepaymentController.text = contract.prepaymentAmount != null
            ? contract.prepaymentAmount.toString()
            : '';
        _costTierRulesController.text = contract.costTierRules;
        _billingCycle = contract.billingCycle;
        _startDate = contract.startDate;
        _endDate = contract.endDate;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.utilitiesContractSaveError,
          ),
        ),
      );
    }
  }

  bool _validateAll(AppLocalizations l10n) {
    final amountText = _allowanceAmountController.text.trim();
    final amountVal = double.tryParse(amountText);
    final amountErr = amountText.isEmpty || amountVal == null || amountVal <= 0
        ? l10n.utilitiesContractAllowanceAmountRequired
        : null;

    final cycleErr = _billingCycle == null
        ? l10n.utilitiesContractBillingCycleRequired
        : null;

    final scText = _standingChargeController.text.trim();
    final scErr = scText.isNotEmpty && double.tryParse(scText) == null
        ? l10n.utilitiesContractStandingChargeInvalid
        : null;

    String? dateErr;
    if (_startDate != null && _endDate != null) {
      if (!_endDate!.isAfter(_startDate!)) {
        dateErr = l10n.utilitiesContractEndDateInvalid;
      }
    }

    setState(() {
      _allowanceAmountError = amountErr;
      _billingCycleError = cycleErr;
      _standingChargeError = scErr;
      _endDateError = dateErr;
    });

    return amountErr == null &&
        cycleErr == null &&
        scErr == null &&
        dateErr == null;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_validateAll(l10n)) return;

    setState(() => _submitting = true);

    final request = MeterContractCreate(
      allowanceAmount: double.parse(_allowanceAmountController.text.trim()),
      allowanceUnit: _allowanceUnitController.text.trim(),
      billingCycle: _billingCycle!,
      standingCharge:
          double.tryParse(_standingChargeController.text.trim()) ?? 0.0,
      prepaymentAmount: double.tryParse(_prepaymentController.text.trim()),
      costTierRules: _costTierRulesController.text.trim(),
      startDate: _startDate,
      endDate: _endDate,
    );

    try {
      if (_isEdit) {
        final updateReq = MeterContractUpdate(
          allowanceAmount: request.allowanceAmount,
          allowanceUnit: request.allowanceUnit,
          billingCycle: request.billingCycle,
          standingCharge: request.standingCharge,
          prepaymentAmount: request.prepaymentAmount,
          costTierRules: request.costTierRules,
          startDate: request.startDate,
          endDate: request.endDate,
        );
        await ref
            .read(contractFormControllerProvider.notifier)
            .submitUpdate(widget.meterId, widget.contractId!, updateReq);
      } else {
        await ref
            .read(contractFormControllerProvider.notifier)
            .submit(widget.meterId, request);
      }
      if (!mounted) return;
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEdit
                ? l10n.utilitiesContractUpdatedSuccess
                : l10n.utilitiesContractSavedSuccess,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesContractSaveError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            _isEdit
                ? l10n.utilitiesEditContractTitle
                : l10n.utilitiesAddContractTitle,
          ),
        ),
        body: const LoadingView(),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit
              ? l10n.utilitiesEditContractTitle
              : l10n.utilitiesAddContractTitle,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
            ).copyWith(top: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Billing Cycle
                DropdownButtonFormField<BillingCycle>(
                  initialValue: _billingCycle,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractBillingCycle,
                    errorText: _billingCycleError,
                  ),
                  items: [
                    DropdownMenuItem(
                      value: BillingCycle.monthly,
                      child: Text(l10n.utilitiesContractBillingMonthly),
                    ),
                    DropdownMenuItem(
                      value: BillingCycle.quarterly,
                      child: Text(l10n.utilitiesContractBillingQuarterly),
                    ),
                    DropdownMenuItem(
                      value: BillingCycle.annual,
                      child: Text(l10n.utilitiesContractBillingAnnual),
                    ),
                    DropdownMenuItem(
                      value: BillingCycle.custom,
                      child: Text(l10n.utilitiesContractBillingCustom),
                    ),
                  ],
                  onChanged: _submitting
                      ? null
                      : (val) => setState(() {
                          _billingCycle = val;
                          _billingCycleError = null;
                        }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Allowance Amount
                TextField(
                  controller: _allowanceAmountController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractAllowanceAmount,
                    errorText: _allowanceAmountError,
                  ),
                  onChanged: (_) {
                    if (_allowanceAmountError != null) {
                      setState(() => _allowanceAmountError = null);
                    }
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Allowance Unit
                TextField(
                  controller: _allowanceUnitController,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractAllowanceUnit,
                    hintText: l10n.utilitiesContractAllowanceHint,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Standing Charge
                TextField(
                  controller: _standingChargeController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractStandingCharge,
                    errorText: _standingChargeError,
                  ),
                  onChanged: (_) {
                    if (_standingChargeError != null) {
                      setState(() => _standingChargeError = null);
                    }
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Prepayment
                TextField(
                  controller: _prepaymentController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractPrepayment,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Start Date
                _DatePickerField(
                  label: l10n.utilitiesContractStartDate,
                  value: _startDate,
                  enabled: !_submitting,
                  onChanged: (d) => setState(() => _startDate = d),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // End Date
                _DatePickerField(
                  label: l10n.utilitiesContractEndDate,
                  value: _endDate,
                  enabled: !_submitting,
                  errorText: _endDateError,
                  showClear: true,
                  onChanged: (d) => setState(() {
                    _endDate = d;
                    _endDateError = null;
                  }),
                  onClear: () => setState(() {
                    _endDate = null;
                    _endDateError = null;
                  }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Cost Tier Rules
                TextField(
                  controller: _costTierRulesController,
                  enabled: !_submitting,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractCostTierRules,
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xl),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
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
                        : Text(
                            _isEdit
                                ? l10n.utilitiesContractSaveChanges
                                : l10n.utilitiesContractSave,
                          ),
                  ),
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

// ─── Date Picker Field ────────────────────────────────────────────────────────

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({
    required this.label,
    required this.value,
    required this.enabled,
    required this.onChanged,
    this.errorText,
    this.showClear = false,
    this.onClear,
  });

  final String label;
  final DateTime? value;
  final bool enabled;
  final void Function(DateTime?) onChanged;
  final String? errorText;
  final bool showClear;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formatted = value != null
        ? DateFormat('d MMM yyyy').format(value!)
        : null;

    return InkWell(
      onTap: enabled
          ? () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: value ?? DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (picked != null) onChanged(picked);
            }
          : null,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          suffixIcon: showClear && value != null
              ? IconButton(
                  icon: Icon(Icons.clear, size: 18, color: colors.inkMuted),
                  onPressed: enabled ? onClear : null,
                )
              : const Icon(Icons.calendar_today_outlined, size: 18),
        ),
        isEmpty: value == null,
        child: Text(
          formatted ?? '',
          style: TextStyle(
            fontSize: 16,
            color: value != null ? colors.ink : colors.inkMuted,
          ),
        ),
      ),
    );
  }
}

// ─── Navigator pop extension ──────────────────────────────────────────────────

extension _ContextPop on BuildContext {
  void pop() => Navigator.of(this).pop();
}
