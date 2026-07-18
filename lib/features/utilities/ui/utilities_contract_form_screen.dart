import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_contract_form_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';

const _currencyPresets = ['EUR', 'USD', 'GBP', 'CHF'];
const _currencyCustomSentinel = '__custom__';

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
  final _customCurrencyController = TextEditingController();

  BillingModel? _billingModel;
  PeriodKind? _periodKind;
  StandingChargeCycle _standingChargeCycle = StandingChargeCycle.none;
  PrepaymentCycle _prepaymentCycle = PrepaymentCycle.monthly;
  bool _autoRenew = true;
  double _allowanceWarnPercent = 90;
  String _currencyPreset = 'EUR';
  bool _isCustomCurrency = false;

  DateTime? _periodStart;
  DateTime? _validFrom;
  DateTime? _validUntil;

  String? _providerError;
  String? _billingModelError;
  String? _periodKindError;
  String? _periodStartError;
  String? _validFromError;
  String? _validUntilError;
  String? _currencyError;
  String? _contractNumberError;
  String? _notesError;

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
    _customCurrencyController.dispose();
    super.dispose();
  }

  Future<void> _loadContract() async {
    try {
      final contract = await ref
          .read(utilitiesRepositoryProvider)
          .fetchContract(widget.contractId!);
      if (!mounted) return;
      final preset = _currencyPresets
          .where((c) => c == contract.currency.toUpperCase())
          .cast<String?>()
          .firstWhere((_) => true, orElse: () => null);
      setState(() {
        _providerController.text = contract.provider;
        _contractNumberController.text = contract.contractNumber ?? '';
        if (preset != null) {
          _currencyPreset = preset;
          _isCustomCurrency = false;
          _currencyController.text = preset;
        } else {
          _currencyPreset = _currencyCustomSentinel;
          _isCustomCurrency = true;
          _customCurrencyController.text = contract.currency;
          _currencyController.text = contract.currency;
        }
        _basePriceController.text = _formatNumber(contract.basePrice);
        _includedUnitsController.text = _formatNumber(contract.includedUnits);
        _unitRateController.text = _formatNumber(contract.unitRate);
        _standingChargeController.text = contract.standingCharge > 0
            ? _formatNumber(contract.standingCharge)
            : '';
        _prepaymentController.text = contract.prepaymentAmount > 0
            ? _formatNumber(contract.prepaymentAmount)
            : '';
        _notesController.text = contract.notes;
        _allowanceWarnPercent = contract.allowanceWarnPercent;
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
    final currencyValue = _isCustomCurrency
        ? _customCurrencyController.text.trim()
        : _currencyPreset;
    final currencyErr = currencyValue.length < 3
        ? l10n.utilitiesContractCurrencyRequired
        : null;
    final contractNumberErr = _contractNumberController.text.trim().length > 64
        ? l10n.utilitiesContractNumberTooLong
        : null;
    final notesErr = _notesController.text.trim().length > 500
        ? l10n.utilitiesContractNotesTooLong
        : null;
    String? validUntilErr;
    if (_validUntil != null &&
        _validFrom != null &&
        _validUntil!.isBefore(_validFrom!)) {
      validUntilErr = l10n.utilitiesContractValidUntilInPastError;
    }

    setState(() {
      _providerError = providerErr;
      _billingModelError = billingErr;
      _periodKindError = periodErr;
      _periodStartError = periodStartErr;
      _validFromError = validFromErr;
      _validUntilError = validUntilErr;
      _currencyError = currencyErr;
      _contractNumberError = contractNumberErr;
      _notesError = notesErr;
    });
    return providerErr == null &&
        billingErr == null &&
        periodErr == null &&
        periodStartErr == null &&
        validFromErr == null &&
        validUntilErr == null &&
        currencyErr == null &&
        contractNumberErr == null &&
        notesErr == null;
  }

  double _parseDouble(String s) => double.tryParse(s.trim()) ?? 0.0;

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_validateAll(l10n)) return;

    setState(() => _submitting = true);

    final currency = _isCustomCurrency
        ? _customCurrencyController.text.trim()
        : _currencyPreset;

    final request = MeterContractCreate(
      billingModel: _billingModel!,
      provider: _providerController.text.trim(),
      contractNumber: _contractNumberController.text.trim().isEmpty
          ? null
          : _contractNumberController.text.trim(),
      currency: currency,
      periodKind: _periodKind!,
      periodStart: _periodStart!,
      validFrom: _validFrom!,
      validUntil: _validUntil,
      autoRenew: _autoRenew,
      basePrice: _parseDouble(_basePriceController.text),
      includedUnits: _parseDouble(_includedUnitsController.text),
      unitRate: _parseDouble(_unitRateController.text),
      standingCharge: _parseDouble(_standingChargeController.text),
      standingChargeCycle: _standingChargeCycle,
      prepaymentAmount: _parseDouble(_prepaymentController.text),
      prepaymentCycle: _prepaymentCycle,
      notes: _notesController.text.trim(),
      allowanceWarnPercent: _allowanceWarnPercent,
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
        actions: [
          TextButton(
            onPressed: _submitting ? null : () => context.pop(),
            child: Text(l10n.utilitiesContractCancel),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SectionCard(
                    title:
                        (l10n as dynamic).utilitiesContractSectionBasic ??
                        'Basic Information',
                    children: [
                      _LabeledField(
                        label: l10n.utilitiesContractProvider,
                        helpText:
                            (l10n as dynamic).utilitiesContractProviderHelp,
                        errorText: _providerError,
                        child: TextField(
                          controller: _providerController,
                          enabled: !_submitting,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) {
                            if (_providerError != null) {
                              setState(() => _providerError = null);
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _LabeledField(
                        label: l10n.utilitiesContractNumber,
                        helpText: (l10n as dynamic).utilitiesContractNumberHelp,
                        errorText: _contractNumberError,
                        child: TextField(
                          controller: _contractNumberController,
                          enabled: !_submitting,
                          maxLength: 64,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(64),
                          ],
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            counterText: '',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.md),

                  _SectionCard(
                    title: l10n.utilitiesContractBillingModel,
                    children: [
                      _LabeledField(
                        label: l10n.utilitiesContractBillingModel,
                        errorText: _billingModelError,
                        child: _BillingModelRadioCards(
                          value: _billingModel,
                          enabled: !_submitting,
                          onChanged: (v) => setState(() {
                            _billingModel = v;
                            _billingModelError = null;
                          }),
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _CurrencyPicker(
                        presetValue: _currencyPreset,
                        customController: _customCurrencyController,
                        isCustom: _isCustomCurrency,
                        enabled: !_submitting,
                        errorText: _currencyError,
                        helpText:
                            (l10n as dynamic).utilitiesContractCurrencyHelp,
                        onPresetChanged: (v) {
                          setState(() {
                            if (v == _currencyCustomSentinel) {
                              _isCustomCurrency = true;
                              _currencyPreset = _currencyCustomSentinel;
                              _currencyController.text =
                                  _customCurrencyController.text;
                            } else {
                              _isCustomCurrency = false;
                              _currencyPreset = v;
                              _currencyController.text = v;
                            }
                            _currencyError = null;
                          });
                        },
                        onCustomChanged: (v) {
                          _currencyController.text = v;
                          if (_currencyError != null) {
                            setState(() => _currencyError = null);
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.md),

                  _SectionCard(
                    title:
                        (l10n as dynamic).utilitiesContractSectionDates ??
                        'Billing & Dates',
                    children: [
                      _LabeledField(
                        label: l10n.utilitiesContractPeriodKind,
                        helpText:
                            (l10n as dynamic).utilitiesContractPeriodKindHelp,
                        errorText: _periodKindError,
                        child: DropdownButtonFormField<PeriodKind>(
                          initialValue: _periodKind,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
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
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _DatePickerField(
                        label: l10n.utilitiesContractPeriodStart,
                        helpText:
                            (l10n as dynamic).utilitiesContractPeriodStartHelp,
                        value: _periodStart,
                        enabled: !_submitting,
                        errorText: _periodStartError,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                        onChanged: (d) => setState(() {
                          _periodStart = d;
                          _periodStartError = null;
                        }),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _DatePickerField(
                        label: l10n.utilitiesContractValidFrom,
                        helpText:
                            (l10n as dynamic).utilitiesContractValidFromHelp,
                        value: _validFrom,
                        enabled: !_submitting,
                        errorText: _validFromError,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                        onChanged: (d) => setState(() {
                          _validFrom = d;
                          _validFromError = null;
                        }),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _DatePickerField(
                        label: l10n.utilitiesContractValidUntil,
                        helpText:
                            (l10n as dynamic).utilitiesContractValidUntilHelp,
                        value: _validUntil,
                        enabled: !_submitting,
                        errorText: _validUntilError,
                        showClear: true,
                        firstDate: _validFrom ?? DateTime(2000),
                        lastDate: DateTime(2100),
                        onChanged: (d) => setState(() => _validUntil = d),
                        onClear: () => setState(() => _validUntil = null),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            child: _SectionLabel(
                              text: l10n.utilitiesContractAutoRenew,
                              helpText: (l10n as dynamic)
                                  .utilitiesContractAutoRenewHelp,
                            ),
                          ),
                          Switch(
                            value: _autoRenew,
                            onChanged: _submitting
                                ? null
                                : (v) => setState(() => _autoRenew = v),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.md),

                  if (_billingModel != null)
                    _SectionCard(
                      title:
                          (l10n as dynamic).utilitiesContractSectionRates ??
                          'Rates & Allowances',
                      children: [
                        if (_billingModel == BillingModel.allowance ||
                            _billingModel == BillingModel.flatRate) ...[
                          _LabeledField(
                            label: l10n.utilitiesContractBasePrice,
                            helper: l10n.utilitiesContractBasePriceDesc,
                            helpText: (l10n as dynamic).utilitiesContractBasePriceHelp,
                            child: TextField(
                              controller: _basePriceController,
                              enabled: !_submitting,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        if (_billingModel == BillingModel.allowance) ...[
                          _LabeledField(
                            label: l10n.utilitiesContractIncludedUnits,
                            helper: l10n.utilitiesContractIncludedUnitsDesc,
                            helpText: (l10n as dynamic).utilitiesContractIncludedUnitsHelp,
                            child: TextField(
                              controller: _includedUnitsController,
                              enabled: !_submitting,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        _LabeledField(
                          label: _billingModel == BillingModel.allowance
                              ? l10n.utilitiesContractOverageRate
                              : l10n.utilitiesContractUnitRate,
                          helper: l10n.utilitiesContractUnitRateDesc,
                          helpText: _billingModel == BillingModel.allowance
                              ? (l10n as dynamic).utilitiesContractOverageRateHelp
                              : (l10n as dynamic).utilitiesContractUnitRateHelp,
                          child: TextField(
                            controller: _unitRateController,
                            enabled: !_submitting,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        if (_billingModel != BillingModel.flatRate) ...[
                          const SizedBox(height: HoomiSpacing.md),
                          _LabeledField(
                            label: l10n.utilitiesContractStandingCharge,
                            helper: l10n.utilitiesContractStandingChargeDesc,
                            helpText: (l10n as dynamic).utilitiesContractStandingChargeHelp,
                            child: TextField(
                              controller: _standingChargeController,
                              enabled: !_submitting,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          _LabeledField(
                            label: l10n.utilitiesContractStandingChargeCycle,
                            helpText: (l10n as dynamic).utilitiesContractStandingChargeCycleHelp,
                            child: DropdownButtonFormField<StandingChargeCycle>(
                              initialValue: _standingChargeCycle,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                              ),
                              items: StandingChargeCycle.values
                                  .map(
                                    (c) => DropdownMenuItem(
                                      value: c,
                                      child: Text(
                                        standingChargeCycleLabel(l10n, c),
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: _submitting
                                  ? null
                                  : (val) => setState(
                                      () => _standingChargeCycle = val!,
                                    ),
                            ),
                          ),
                        ],
                        const SizedBox(height: HoomiSpacing.md),
                        _LabeledField(
                          label: l10n.utilitiesContractPrepayment,
                          helper: l10n.utilitiesContractPrepaymentDesc,
                          helpText: (l10n as dynamic).utilitiesContractPrepaymentHelp,
                          child: TextField(
                            controller: _prepaymentController,
                            enabled: !_submitting,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        _LabeledField(
                          label: l10n.utilitiesContractPrepaymentCycle,
                          helpText: (l10n as dynamic).utilitiesContractPrepaymentCycleHelp,
                          child: DropdownButtonFormField<PrepaymentCycle>(
                            initialValue: _prepaymentCycle,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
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
                                : (val) =>
                                      setState(() => _prepaymentCycle = val!),
                          ),
                        ),
                        if (_billingModel == BillingModel.allowance) ...[
                          const SizedBox(height: HoomiSpacing.md),
                          _AllowanceWarnSlider(
                            value: _allowanceWarnPercent,
                            enabled: !_submitting,
                            onChanged: (v) =>
                                setState(() => _allowanceWarnPercent = v),
                          ),
                        ],
                      ],
                    ),
                  if (_billingModel != null)
                    const SizedBox(height: HoomiSpacing.md),

                  _SectionCard(
                    title:
                        (l10n as dynamic).utilitiesContractSectionOther ??
                        'Other',
                    children: [
                      _LabeledField(
                        label: l10n.utilitiesContractNotes,
                        helpText: (l10n as dynamic).utilitiesContractNotesHelp,
                        errorText: _notesError,
                        child: TextField(
                          controller: _notesController,
                          enabled: !_submitting,
                          maxLines: 4,
                          maxLength: 500,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(500),
                          ],
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.xl),
                  SizedBox(
                    height: 56,
                    child: FilledButton(
                      onPressed: _submitting ? null : _submit,
                      child: _submitting
                          ? SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colors.accentInk,
                              ),
                            )
                          : Text(
                              _submitting
                                  ? l10n.utilitiesContractSaving
                                  : (_isEdit
                                        ? l10n.utilitiesContractSaveChanges
                                        : l10n.utilitiesContractSave),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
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

String _formatNumber(double v) {
  if (v == 0) return '';
  return v.toStringAsFixed(2);
}

// ─── Help Dialog Helper ────────────────────────────────────────────────────────

void _showHelpDialog(BuildContext context, String title, String content) {
  final l10n = AppLocalizations.of(context)!;
  final titleText = (l10n as dynamic).utilitiesContractFieldHelpTitle ?? 'Help';
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.info_outline, size: 28),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Text(
                    titleText,
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              title,
              style: Theme.of(
                ctx,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(content, style: Theme.of(ctx).textTheme.bodyLarge),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    ),
  );
}

// ─── Section Card ────────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colors.hairline, width: 1),
      ),
      color: theme.colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.ink,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            ...children,
          ],
        ),
      ),
    );
  }
}

// ─── Section Label ────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text, this.errorText, this.helpText});

  final String text;
  final String? errorText;
  final String? helpText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: Text(text, style: theme.textTheme.titleSmall)),
            if (helpText != null) ...[
              const SizedBox(width: 4),
              InkWell(
                onTap: () => _showHelpDialog(context, text, helpText!),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Icon(
                    Icons.info_outline,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ],
        ),
        if (errorText != null) ...[
          const SizedBox(height: 2),
          Text(
            errorText!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        ],
      ],
    );
  }
}

// ─── Labeled Field ────────────────────────────────────────────────────────────

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.child,
    this.errorText,
    this.helper,
    this.helpText,
  });

  final String label;
  final Widget child;
  final String? errorText;
  final String? helper;
  final String? helpText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                label,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (helpText != null) ...[
              const SizedBox(width: 4),
              InkWell(
                onTap: () => _showHelpDialog(context, label, helpText!),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Icon(
                    Icons.info_outline,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: HoomiSpacing.xs),
        child,
        if (errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            errorText!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        ] else if (helper != null) ...[
          const SizedBox(height: 4),
          Text(
            helper!,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
        ],
      ],
    );
  }
}

// ─── Billing Model Radio Cards ────────────────────────────────────────────────

class _BillingModelRadioCards extends StatelessWidget {
  const _BillingModelRadioCards({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  final BillingModel? value;
  final bool enabled;
  final ValueChanged<BillingModel> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final options = <(_BillingModelOption, BillingModel)>[
      (
        _BillingModelOption(
          label: l10n.utilitiesBillingModelPerUnit,
          description: l10n.utilitiesBillingModelPerUnitDesc,
        ),
        BillingModel.perUnit,
      ),
      (
        _BillingModelOption(
          label: l10n.utilitiesBillingModelAllowance,
          description: l10n.utilitiesBillingModelAllowanceDesc,
        ),
        BillingModel.allowance,
      ),
      (
        _BillingModelOption(
          label: l10n.utilitiesBillingModelFlatRate,
          description: l10n.utilitiesBillingModelFlatRateDesc,
        ),
        BillingModel.flatRate,
      ),
    ];

    void handleChanged(BillingModel? v) {
      if (v != null) {
        onChanged(v);
      }
    }

    return Column(
      children: [
        for (final (opt, model) in options)
          Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: InkWell(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              onTap: enabled ? () => onChanged(model) : null,
              child: Container(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: value == model ? colors.accent : colors.hairline,
                    width: value == model ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  color: value == model
                      ? colors.accent.withValues(alpha: 0.06)
                      : Colors.transparent,
                ),
                child: Row(
                  children: [
                    Radio<BillingModel>(
                      value: model,
                      groupValue: value,
                      onChanged: enabled ? handleChanged : null,
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            opt.label,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            opt.description,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _BillingModelOption {
  const _BillingModelOption({required this.label, required this.description});
  final String label;
  final String description;
}

// ─── Currency Picker ──────────────────────────────────────────────────────────

class _CurrencyPicker extends StatelessWidget {
  const _CurrencyPicker({
    required this.presetValue,
    required this.customController,
    required this.isCustom,
    required this.enabled,
    required this.errorText,
    this.helpText,
    required this.onPresetChanged,
    required this.onCustomChanged,
  });

  final String presetValue;
  final TextEditingController customController;
  final bool isCustom;
  final bool enabled;
  final String? errorText;
  final String? helpText;
  final ValueChanged<String> onPresetChanged;
  final ValueChanged<String> onCustomChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return _LabeledField(
      label: l10n.utilitiesContractCurrency,
      helpText: helpText,
      errorText: errorText,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            initialValue: presetValue,
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: [
              for (final code in _currencyPresets)
                DropdownMenuItem(
                  value: code,
                  child: Text(_currencyLabel(l10n, code)),
                ),
              DropdownMenuItem(
                value: _currencyCustomSentinel,
                child: Text(l10n.utilitiesContractCurrencyCustom),
              ),
            ],
            onChanged: enabled
                ? (v) => v == null ? null : onPresetChanged(v)
                : null,
          ),
          if (isCustom) ...[
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: customController,
              enabled: enabled,
              maxLength: 3,
              textCapitalization: TextCapitalization.characters,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z]')),
                LengthLimitingTextInputFormatter(3),
              ],
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'EUR',
                counterText: '',
              ),
              onChanged: onCustomChanged,
            ),
          ],
        ],
      ),
    );
  }

  static String _currencyLabel(AppLocalizations l10n, String code) {
    switch (code) {
      case 'EUR':
        return l10n.utilitiesContractCurrencyEur;
      case 'USD':
        return l10n.utilitiesContractCurrencyUsd;
      case 'GBP':
        return l10n.utilitiesContractCurrencyGbp;
      case 'CHF':
        return l10n.utilitiesContractCurrencyChf;
      default:
        return code;
    }
  }
}

// ─── Date Picker Field ────────────────────────────────────────────────────────

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({
    required this.label,
    required this.value,
    required this.enabled,
    required this.onChanged,
    required this.firstDate,
    required this.lastDate,
    this.errorText,
    this.helpText,
    this.showClear = false,
    this.onClear,
  });

  final String label;
  final DateTime? value;
  final bool enabled;
  final void Function(DateTime?) onChanged;
  final String? errorText;
  final String? helpText;
  final bool showClear;
  final VoidCallback? onClear;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formatted = value != null
        ? DateFormat('d MMM yyyy').format(value!)
        : null;

    return _LabeledField(
      label: label,
      errorText: errorText,
      helpText: helpText,
      child: InkWell(
        onTap: enabled
            ? () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: value ?? DateTime.now(),
                  firstDate: firstDate,
                  lastDate: lastDate,
                );
                if (picked != null) onChanged(picked);
              }
            : null,
        child: InputDecorator(
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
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
      ),
    );
  }
}

// ─── Allowance Warn Slider ────────────────────────────────────────────────────

class _AllowanceWarnSlider extends StatelessWidget {
  const _AllowanceWarnSlider({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  final double value;
  final bool enabled;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final percent = value.round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.utilitiesContractAllowanceWarnPercent,
              style: theme.textTheme.titleSmall?.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: colors.accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$percent%',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colors.accent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Slider(
          value: value.clamp(50, 100),
          min: 50,
          max: 100,
          divisions: 50,
          label: '$percent%',
          onChanged: enabled ? onChanged : null,
        ),
        Text(
          l10n.utilitiesContractAllowanceWarnDesc(percent),
          style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
        ),
      ],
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

String billingModelLabel(AppLocalizations l10n, BillingModel b) => switch (b) {
  BillingModel.perUnit => l10n.utilitiesBillingModelPerUnit,
  BillingModel.allowance => l10n.utilitiesBillingModelAllowance,
  BillingModel.flatRate => l10n.utilitiesBillingModelFlatRate,
};

String periodKindLabel(AppLocalizations l10n, PeriodKind p) => switch (p) {
  PeriodKind.monthly => l10n.utilitiesContractBillingMonthly,
  PeriodKind.quarterly => l10n.utilitiesContractBillingQuarterly,
  PeriodKind.yearly => l10n.utilitiesContractBillingAnnual,
};

String standingChargeCycleLabel(AppLocalizations l10n, StandingChargeCycle c) =>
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
