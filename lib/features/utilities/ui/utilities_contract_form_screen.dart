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
  final _providerController = TextEditingController();
  final _contractNumberController = TextEditingController();
  final _currencyController = TextEditingController(text: 'EUR');
  final _basePriceController = TextEditingController();
  final _includedUnitsController = TextEditingController();
  final _unitRateController = TextEditingController();
  final _standingChargeController = TextEditingController();
  final _prepaymentController = TextEditingController();
  final _notesController = TextEditingController();
  final _allowanceWarnController = TextEditingController(text: '90');

  BillingModel? _billingModel;
  PeriodKind? _periodKind;
  StandingChargeCycle _standingChargeCycle = StandingChargeCycle.none;
  PrepaymentCycle _prepaymentCycle = PrepaymentCycle.monthly;
  bool _autoRenew = false;
  DateTime? _periodStart;
  DateTime? _validFrom;
  DateTime? _validUntil;

  String? _providerError;
  String? _currencyError;
  String? _billingModelError;
  String? _periodKindError;
  String? _periodStartError;
  String? _validFromError;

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
    _providerController.dispose();
    _contractNumberController.dispose();
    _currencyController.dispose();
    _basePriceController.dispose();
    _includedUnitsController.dispose();
    _unitRateController.dispose();
    _standingChargeController.dispose();
    _prepaymentController.dispose();
    _notesController.dispose();
    _allowanceWarnController.dispose();
    super.dispose();
  }

  Future<void> _loadContract() async {
    try {
      final contract = await ref
          .read(utilitiesRepositoryProvider)
          .fetchContract(widget.contractId!);
      if (!mounted) return;
      setState(() {
        _providerController.text = contract.provider;
        _contractNumberController.text = contract.contractNumber ?? '';
        _currencyController.text = contract.currency;
        _basePriceController.text = contract.basePrice.toString();
        _includedUnitsController.text = contract.includedUnits.toString();
        _unitRateController.text = contract.unitRate.toString();
        _standingChargeController.text = contract.standingCharge > 0
            ? contract.standingCharge.toString()
            : '';
        _prepaymentController.text = contract.prepaymentAmount > 0
            ? contract.prepaymentAmount.toString()
            : '';
        _notesController.text = contract.notes;
        _allowanceWarnController.text = contract.allowanceWarnPercent.toString();
        _billingModel = contract.billingModel;
        _periodKind = contract.periodKind;
        _standingChargeCycle = contract.standingChargeCycle;
        _prepaymentCycle = contract.prepaymentCycle;
        _autoRenew = contract.autoRenew;
        _periodStart = contract.periodStart;
        _validFrom = contract.validFrom;
        _validUntil = contract.validUntil;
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
    final providerErr = _providerController.text.trim().isEmpty
        ? l10n.utilitiesContractProviderRequired
        : null;
    final currencyErr = _currencyController.text.trim().length < 3
        ? l10n.utilitiesContractCurrencyRequired
        : null;
    final billingErr = _billingModel == null
        ? l10n.utilitiesContractBillingModelRequired
        : null;
    final periodErr = _periodKind == null
        ? l10n.utilitiesContractPeriodKindRequired
        : null;
    final periodStartErr = _periodStart == null
        ? l10n.utilitiesContractPeriodStartRequired
        : null;
    final validFromErr = _validFrom == null
        ? l10n.utilitiesContractValidFromRequired
        : null;
    setState(() {
      _providerError = providerErr;
      _currencyError = currencyErr;
      _billingModelError = billingErr;
      _periodKindError = periodErr;
      _periodStartError = periodStartErr;
      _validFromError = validFromErr;
    });
    return providerErr == null &&
        currencyErr == null &&
        billingErr == null &&
        periodErr == null &&
        periodStartErr == null &&
        validFromErr == null;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_validateAll(l10n)) return;

    setState(() => _submitting = true);

    final request = MeterContractCreate(
      billingModel: _billingModel!,
      provider: _providerController.text.trim(),
      contractNumber: _contractNumberController.text.trim().isEmpty
          ? null
          : _contractNumberController.text.trim(),
      currency: _currencyController.text.trim(),
      periodKind: _periodKind!,
      periodStart: _periodStart!,
      validFrom: _validFrom!,
      validUntil: _validUntil,
      autoRenew: _autoRenew,
      basePrice: double.tryParse(_basePriceController.text.trim()) ?? 0.0,
      includedUnits:
          double.tryParse(_includedUnitsController.text.trim()) ?? 0.0,
      unitRate: double.tryParse(_unitRateController.text.trim()) ?? 0.0,
      standingCharge:
          double.tryParse(_standingChargeController.text.trim()) ?? 0.0,
      standingChargeCycle: _standingChargeCycle,
      prepaymentAmount: double.tryParse(_prepaymentController.text.trim()) ?? 0.0,
      prepaymentCycle: _prepaymentCycle,
      notes: _notesController.text.trim(),
      allowanceWarnPercent:
          double.tryParse(_allowanceWarnController.text.trim()) ?? 90.0,
    );

    try {
      if (_isEdit) {
        await ref
            .read(contractFormControllerProvider.notifier)
            .submitUpdate(
              widget.meterId,
              widget.contractId!,
              _createAsUpdate(request),
            );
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
                DropdownButtonFormField<BillingModel>(
                  initialValue: _billingModel,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractBillingModel,
                    errorText: _billingModelError,
                  ),
                  items: BillingModel.values
                      .map(
                        (b) => DropdownMenuItem(
                          value: b,
                          child: Text(billingModelLabel(l10n, b)),
                        ),
                      )
                      .toList(),
                  onChanged: _submitting
                      ? null
                      : (val) => setState(() {
                          _billingModel = val;
                          _billingModelError = null;
                        }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _providerController,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractProvider,
                    errorText: _providerError,
                  ),
                  onChanged: (_) {
                    if (_providerError != null) {
                      setState(() => _providerError = null);
                    }
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _contractNumberController,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractNumber,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _currencyController,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractCurrency,
                    errorText: _currencyError,
                  ),
                  onChanged: (_) {
                    if (_currencyError != null) {
                      setState(() => _currencyError = null);
                    }
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<PeriodKind>(
                  initialValue: _periodKind,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractPeriodKind,
                    errorText: _periodKindError,
                  ),
                  items: PeriodKind.values
                      .map(
                        (p) => DropdownMenuItem(
                          value: p,
                          child: Text(periodKindLabel(l10n, p)),
                        ),
                      )
                      .toList(),
                  onChanged: _submitting
                      ? null
                      : (val) => setState(() {
                          _periodKind = val;
                          _periodKindError = null;
                        }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                _DatePickerField(
                  label: l10n.utilitiesContractPeriodStart,
                  value: _periodStart,
                  enabled: !_submitting,
                  errorText: _periodStartError,
                  onChanged: (d) => setState(() {
                    _periodStart = d;
                    _periodStartError = null;
                  }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                _DatePickerField(
                  label: l10n.utilitiesContractValidFrom,
                  value: _validFrom,
                  enabled: !_submitting,
                  errorText: _validFromError,
                  onChanged: (d) => setState(() {
                    _validFrom = d;
                    _validFromError = null;
                  }),
                ),
                const SizedBox(height: HoomiSpacing.md),
                _DatePickerField(
                  label: l10n.utilitiesContractValidUntil,
                  value: _validUntil,
                  enabled: !_submitting,
                  showClear: true,
                  onChanged: (d) => setState(() => _validUntil = d),
                  onClear: () => setState(() => _validUntil = null),
                ),
                const SizedBox(height: HoomiSpacing.md),
                SwitchListTile(
                  value: _autoRenew,
                  onChanged: _submitting
                      ? null
                      : (v) => setState(() => _autoRenew = v),
                  title: Text(l10n.utilitiesContractAutoRenew),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: _basePriceController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractBasePrice,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _includedUnitsController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractIncludedUnits,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _unitRateController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractUnitRate,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _standingChargeController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractStandingCharge,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<StandingChargeCycle>(
                  initialValue: _standingChargeCycle,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractStandingChargeCycle,
                  ),
                  items: StandingChargeCycle.values
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(standingChargeCycleLabel(l10n, c)),
                        ),
                      )
                      .toList(),
                  onChanged: _submitting
                      ? null
                      : (val) =>
                          setState(() => _standingChargeCycle = val!),
                ),
                const SizedBox(height: HoomiSpacing.md),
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
                DropdownButtonFormField<PrepaymentCycle>(
                  initialValue: _prepaymentCycle,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractPrepaymentCycle,
                  ),
                  items: PrepaymentCycle.values
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(prepaymentCycleLabel(l10n, c)),
                        ),
                      )
                      .toList(),
                  onChanged: _submitting
                      ? null
                      : (val) => setState(() => _prepaymentCycle = val!),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _allowanceWarnController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractAllowanceWarnPercent,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _notesController,
                  enabled: !_submitting,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesContractNotes,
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

MeterContractUpdate _createAsUpdate(MeterContractCreate r) =>
    MeterContractUpdate(
      billingModel: r.billingModel,
      provider: r.provider,
      contractNumber: r.contractNumber,
      currency: r.currency,
      periodKind: r.periodKind,
      periodStart: r.periodStart,
      validFrom: r.validFrom,
      validUntil: r.validUntil,
      autoRenew: r.autoRenew,
      basePrice: r.basePrice,
      includedUnits: r.includedUnits,
      unitRate: r.unitRate,
      standingCharge: r.standingCharge,
      standingChargeCycle: r.standingChargeCycle,
      prepaymentAmount: r.prepaymentAmount,
      prepaymentCycle: r.prepaymentCycle,
      notes: r.notes,
      allowanceWarnPercent: r.allowanceWarnPercent,
    );

// ─── Localized Enum Labels ────────────────────────────────────────────────────

String billingModelLabel(AppLocalizations l10n, BillingModel b) =>
    switch (b) {
      BillingModel.perUnit => l10n.utilitiesBillingModelPerUnit,
      BillingModel.allowance => l10n.utilitiesBillingModelAllowance,
      BillingModel.flatRate => l10n.utilitiesBillingModelFlatRate,
    };

String periodKindLabel(AppLocalizations l10n, PeriodKind p) => switch (p) {
      PeriodKind.monthly => l10n.utilitiesContractBillingMonthly,
      PeriodKind.quarterly => l10n.utilitiesContractBillingQuarterly,
      PeriodKind.yearly => l10n.utilitiesContractBillingAnnual,
    };

String standingChargeCycleLabel(
  AppLocalizations l10n,
  StandingChargeCycle c,
) =>
    switch (c) {
      StandingChargeCycle.none => l10n.utilitiesStandingChargeCycleNone,
      StandingChargeCycle.daily => l10n.utilitiesStandingChargeCycleDaily,
      StandingChargeCycle.monthly => l10n.utilitiesContractBillingMonthly,
      StandingChargeCycle.yearly => l10n.utilitiesContractBillingAnnual,
    };

String prepaymentCycleLabel(AppLocalizations l10n, PrepaymentCycle c) =>
    switch (c) {
      PrepaymentCycle.monthly => l10n.utilitiesContractBillingMonthly,
      PrepaymentCycle.quarterly => l10n.utilitiesContractBillingQuarterly,
      PrepaymentCycle.yearly => l10n.utilitiesContractBillingAnnual,
    };

// ─── Navigator pop extension ──────────────────────────────────────────────────

extension _ContextPop on BuildContext {
  void pop() => Navigator.of(this).pop();
}