import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_detail_controller.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_stats_provider.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/category_badge.dart';

// ─── Hardcoded data (keys) ────────────────────────────────────────────────────────

const _currencies = [
  'USD',
  'EUR',
  'GBP',
  'AED',
  'SAR',
  'EGP',
  'TRY',
  'INR',
  'CNY',
  'JPY',
];

const _billingCycles = ['weekly', 'monthly', 'quarterly', 'yearly'];

const _categories = [
  'streaming',
  'software',
  'utilities',
  'insurance',
  'fitness',
  'other',
];

const _contractDurations = [
  null,
  'monthly',
  'quarterly',
  'yearly',
  '2yr',
  '3yr',
];

// ─── Screen ───────────────────────────────────────────────────────────────────

class SubscriptionTrackerCreateScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerCreateScreen({super.key, this.subscriptionId});

  final String? subscriptionId;

  @override
  ConsumerState<SubscriptionTrackerCreateScreen> createState() =>
      _SubscriptionTrackerCreateScreenState();
}

class _SubscriptionTrackerCreateScreenState
    extends ConsumerState<SubscriptionTrackerCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _providerController;
  late final TextEditingController _amountController;
  late final TextEditingController _notesController;

  String _currency = 'USD';
  String _billingCycle = 'monthly';
  String _category = 'streaming';
  String? _contractDuration;
  DateTime _nextBilling = DateTime.now().add(const Duration(days: 30));
  bool _isSubmitting = false;
  bool _populated = false;

  bool get _isEditing => widget.subscriptionId != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _providerController = TextEditingController();
    _amountController = TextEditingController();
    _notesController = TextEditingController();

    if (_isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final detail = ref
            .read(
              subscriptionTrackerDetailControllerProvider(
                widget.subscriptionId!,
              ),
            )
            .detail;
        if (detail != null) {
          _populated = true;
          _populateForm();
        } else {
          ref.listenManual(
            subscriptionTrackerDetailControllerProvider(widget.subscriptionId!),
            (_, next) {
              if (next.detail != null && !_populated && mounted) {
                _populated = true;
                _populateForm();
              }
            },
          );
        }
      });
    }
  }

  void _populateForm() {
    final detail = ref
        .read(
          subscriptionTrackerDetailControllerProvider(widget.subscriptionId!),
        )
        .detail;
    if (detail == null) return;

    _nameController.text = detail.name;
    _providerController.text = detail.provider;
    _amountController.text = detail.amount.toString();
    _notesController.text = detail.notes;

    setState(() {
      _currency = detail.currency.toUpperCase();
      _billingCycle = detail.billingCycle;
      _category = detail.category;
      _contractDuration = detail.contractDuration.isEmpty
          ? null
          : detail.contractDuration;
      _nextBilling = detail.nextBilling;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _providerController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────────

  String _cycleLabel(String cycle, AppLocalizations l10n) {
    return switch (cycle) {
      'weekly' => l10n.subTrackerCycleWeekly,
      'monthly' => l10n.subTrackerCycleMonthly,
      'quarterly' => l10n.subTrackerCycleQuarterly,
      'yearly' => l10n.subTrackerCycleYearly,
      _ => cycle,
    };
  }

  String _currencyLabel(String currency, AppLocalizations l10n) {
    return switch (currency) {
      'USD' => l10n.subTrackerCurrencyUSD,
      'EUR' => l10n.subTrackerCurrencyEUR,
      'GBP' => l10n.subTrackerCurrencyGBP,
      'AED' => l10n.subTrackerCurrencyAED,
      'SAR' => l10n.subTrackerCurrencySAR,
      'EGP' => l10n.subTrackerCurrencyEGP,
      'TRY' => l10n.subTrackerCurrencyTRY,
      'INR' => l10n.subTrackerCurrencyINR,
      'CNY' => l10n.subTrackerCurrencyCNY,
      'JPY' => l10n.subTrackerCurrencyJPY,
      _ => currency,
    };
  }

  String _categoryLabel(String category, AppLocalizations l10n) {
    return switch (category) {
      'streaming' => l10n.subTrackerCategoryStreaming,
      'software' => l10n.subTrackerCategorySoftware,
      'utilities' => l10n.subTrackerCategoryUtilities,
      'insurance' => l10n.subTrackerCategoryInsurance,
      'fitness' => l10n.subTrackerCategoryFitness,
      'other' => l10n.subTrackerCategoryOther,
      _ => category,
    };
  }

  String _durationLabel(String? duration, AppLocalizations l10n) {
    if (duration == null) return l10n.subTrackerFilterAll;
    return switch (duration) {
      'monthly' => l10n.subTrackerCycleMonthly,
      'quarterly' => l10n.subTrackerCycleQuarterly,
      'yearly' => l10n.subTrackerCycleYearly,
      '2yr' => l10n.subTrackerContract2yr,
      '3yr' => l10n.subTrackerContract3yr,
      _ => duration,
    };
  }

  Future<void> _pickNextBillingDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _nextBilling,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _nextBilling = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() => _isSubmitting = true);
    try {
      final amountStr = _amountController.text.trim();
      final amountValue = double.tryParse(amountStr);
      if (amountValue == null) {
        setState(() => _isSubmitting = false);
        return;
      }

      if (_isEditing) {
        await ref
            .read(
              subscriptionTrackerDetailControllerProvider(
                widget.subscriptionId!,
              ).notifier,
            )
            .update(
              TrackedSubscriptionUpdate(
                name: _nameController.text.trim(),
                provider: _providerController.text.trim(),
                amount: amountValue,
                currency: _currency.toLowerCase(),
                billingCycle: _billingCycle,
                category: _category,
                contractDuration: _contractDuration ?? '',
                nextBilling: _nextBilling,
                notes: _notesController.text.trim(),
              ),
            );
        if (mounted) {
          setState(() => _isSubmitting = false);
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSavedEdit)));
          context.pop();
        }
      } else {
        await ref
            .read(subscriptionTrackerListControllerProvider.notifier)
            .createSubscription(
              TrackedSubscriptionCreate(
                name: _nameController.text.trim(),
                provider: _providerController.text.trim(),
                amount: amountValue,
                currency: _currency.toLowerCase(),
                billingCycle: _billingCycle,
                category: _category,
                contractDuration: _contractDuration ?? '',
                nextBilling: _nextBilling,
                startedAt: DateTime.now(),
                notes: _notesController.text.trim(),
              ),
            );
        ref.invalidate(subscriptionTrackerStatsProvider);
        ref.invalidate(subscriptionTrackerUpcomingProvider);
        ref.invalidate(subscriptionTrackerListControllerProvider);
        if (mounted) {
          setState(() => _isSubmitting = false);
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSavedCreate)));
          context.pop();
        }
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSaveError)));
      }
    }
  }

  // ─── UI Builders ──────────────────────────────────────────────────────────────

  InputDecoration _buildInputDecoration(BuildContext context, String label, {String? hint, Widget? suffixIcon}) {
    final theme = Theme.of(context);
    return InputDecoration(
      labelText: label,
      hintText: hint,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: theme.colorScheme.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: theme.colorScheme.error, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  Widget _buildSection({required String title, required List<Widget> children, required BuildContext context}) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: HoomiSpacing.xl),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          ...children,
        ],
      ),
    );
  }

  // ─── Build ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(
          _isEditing ? l10n.subTrackerEditTitle : l10n.subTrackerCreateTitle,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      body: SafeArea(
        child: Center(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSection(
                      context: context,
                      title: l10n.subTrackerGeneralInfo,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: _buildInputDecoration(context, l10n.subTrackerName),
                          textInputAction: TextInputAction.next,
                          validator: (v) => (v == null || v.trim().isEmpty) ? l10n.subTrackerErrorRequired : null,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _providerController,
                          decoration: _buildInputDecoration(
                            context,
                            l10n.subTrackerProvider,
                            hint: l10n.subTrackerProviderHint,
                          ),
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 2,
                              child: DropdownButtonFormField<String>(
                                // ignore: deprecated_member_use
                                value: _category,
                                decoration: _buildInputDecoration(context, l10n.subTrackerCategory),
                                items: _categories
                                    .map((c) => DropdownMenuItem(
                                          value: c,
                                          child: Text(_categoryLabel(c, l10n)),
                                        ))
                                    .toList(),
                                onChanged: (v) => setState(() => _category = v!),
                                icon: const Icon(Icons.keyboard_arrow_down),
                              ),
                            ),
                            const SizedBox(width: HoomiSpacing.md),
                            CategoryBadge(category: _category),
                          ],
                        ),
                      ],
                    ),

                    _buildSection(
                      context: context,
                      title: l10n.subTrackerBillingDetails,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 2,
                              child: TextFormField(
                                controller: _amountController,
                                decoration: _buildInputDecoration(context, l10n.subTrackerAmount),
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                textInputAction: TextInputAction.next,
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return l10n.subTrackerErrorRequired;
                                  }
                                  if (double.tryParse(v.trim()) == null) {
                                    return l10n.subTrackerErrorInvalidNumber;
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: HoomiSpacing.md),
                            Expanded(
                              flex: 3,
                              child: DropdownButtonFormField<String>(
                                // ignore: deprecated_member_use
                                value: _currency,
                                decoration: _buildInputDecoration(context, l10n.subTrackerCurrency),
                                items: _currencies
                                    .map((c) => DropdownMenuItem(
                                          value: c,
                                          child: Text(_currencyLabel(c, l10n), overflow: TextOverflow.ellipsis),
                                        ))
                                    .toList(),
                                onChanged: (v) => setState(() => _currency = v!),
                                icon: const Icon(Icons.keyboard_arrow_down),
                                isExpanded: true,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        DropdownButtonFormField<String>(
                          // ignore: deprecated_member_use
                          value: _billingCycle,
                          decoration: _buildInputDecoration(context, l10n.subTrackerBillingCycle),
                          items: _billingCycles
                              .map((c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(_cycleLabel(c, l10n)),
                                  ))
                              .toList(),
                          onChanged: (v) => setState(() => _billingCycle = v!),
                          icon: const Icon(Icons.keyboard_arrow_down),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        Semantics(
                          label: l10n.semanticsOpenSubscription,
                          button: true,
                          child: GestureDetector(
                            onTap: _pickNextBillingDate,
                            child: AbsorbPointer(
                              child: TextFormField(
                                decoration: _buildInputDecoration(
                                  context,
                                  l10n.subTrackerNextBilling,
                                  suffixIcon: Icon(Icons.calendar_today_outlined, color: theme.colorScheme.primary),
                                ),
                                controller: TextEditingController(
                                  text: DateFormat('MMM d, y').format(_nextBilling),
                                ),
                                readOnly: true,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        DropdownButtonFormField<String?>(
                          // ignore: deprecated_member_use
                          value: _contractDuration,
                          decoration: _buildInputDecoration(context, l10n.subTrackerContractDurationOptional),
                          items: _contractDurations
                              .map((d) => DropdownMenuItem<String?>(
                                    value: d,
                                    child: Text(_durationLabel(d, l10n)),
                                  ))
                              .toList(),
                          onChanged: (v) => setState(() => _contractDuration = v),
                          icon: const Icon(Icons.keyboard_arrow_down),
                        ),
                      ],
                    ),

                    _buildSection(
                      context: context,
                      title: l10n.subTrackerAdditionalInfo,
                      children: [
                        TextFormField(
                          controller: _notesController,
                          decoration: _buildInputDecoration(context, l10n.subTrackerNotesOptional),
                          maxLines: 3,
                          textInputAction: TextInputAction.done,
                        ),
                      ],
                    ),

                    const SizedBox(height: HoomiSpacing.lg),

                    // Submit Button
                    FilledButton(
                      onPressed: _isSubmitting ? null : _submit,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              l10n.subTrackerSaveSubscription,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    const SizedBox(height: HoomiSpacing.xl),
                  ],
                ),
              ),
            ),
        ),
      ),
    );
  }
}
