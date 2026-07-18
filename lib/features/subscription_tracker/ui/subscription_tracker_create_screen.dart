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

// ─── Hardcoded data ───────────────────────────────────────────────────────────

const _currencies = [
  ('USD', 'USD — US Dollar'),
  ('EUR', 'EUR — Euro'),
  ('GBP', 'GBP — British Pound'),
  ('AED', 'AED — UAE Dirham'),
  ('SAR', 'SAR — Saudi Riyal'),
  ('EGP', 'EGP — Egyptian Pound'),
  ('TRY', 'TRY — Turkish Lira'),
  ('INR', 'INR — Indian Rupee'),
  ('CNY', 'CNY — Chinese Yuan'),
  ('JPY', 'JPY — Japanese Yen'),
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

  // ─── Build ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? l10n.subTrackerEditTitle : l10n.subTrackerCreateTitle,
        ),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: HoomiSpacing.sm),
            child: TextButton(
              onPressed: _isSubmitting ? null : _submit,
              child: _isSubmitting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.subTrackerSaveSubscription),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Name
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: l10n.subTrackerName),
                textInputAction: TextInputAction.next,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Provider (optional)
              TextFormField(
                controller: _providerController,
                decoration: InputDecoration(
                  labelText: l10n.subTrackerProvider,
                  hintText: l10n.subTrackerProviderHint,
                ),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Amount + Currency row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      controller: _amountController,
                      decoration: InputDecoration(
                        labelText: l10n.subTrackerAmount,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Required';
                        }
                        if (double.tryParse(v.trim()) == null) {
                          return 'Enter a valid number';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<String>(
                      value: _currency,
                      decoration: InputDecoration(
                        labelText: l10n.subTrackerCurrency,
                      ),
                      items: _currencies
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.$1,
                              child: Text(c.$1),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _currency = v!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Billing Cycle
              DropdownButtonFormField<String>(
                value: _billingCycle,
                decoration: InputDecoration(
                  labelText: l10n.subTrackerBillingCycle,
                ),
                items: _billingCycles
                    .map(
                      (c) => DropdownMenuItem(
                        value: c,
                        child: Text(_cycleLabel(c, l10n)),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _billingCycle = v!),
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Category + CategoryBadge preview row
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _category,
                      decoration: InputDecoration(
                        labelText: l10n.subTrackerCategory,
                      ),
                      items: _categories
                          .map(
                            (c) => DropdownMenuItem(
                              value: c,
                              child: Text(
                                '${c[0].toUpperCase()}${c.substring(1)}',
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _category = v!),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  CategoryBadge(category: _category),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Contract Duration (nullable dropdown)
              DropdownButtonFormField<String?>(
                value: _contractDuration,
                decoration: InputDecoration(
                  labelText: l10n.subTrackerContractDurationOptional,
                ),
                items: _contractDurations
                    .map(
                      (d) => DropdownMenuItem<String?>(
                        value: d,
                        child: Text(d ?? l10n.subTrackerFilterAll),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _contractDuration = v),
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Next Billing Date picker
              Semantics(
                label: l10n.semanticsOpenSubscription,
                button: true,
                child: GestureDetector(
                  onTap: _pickNextBillingDate,
                  child: AbsorbPointer(
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: l10n.subTrackerNextBilling,
                        suffixIcon: const Icon(Icons.calendar_today_outlined),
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

              // Notes (optional)
              TextFormField(
                controller: _notesController,
                decoration: InputDecoration(
                  labelText: l10n.subTrackerNotesOptional,
                ),
                maxLines: 3,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: HoomiSpacing.xl),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
