import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_detail_controller.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../../_shared/currencies/currency_picker_field.dart';
import '../data/subscription_tracker_stats_provider.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/category_badge.dart';

// ─── Hardcoded data (keys) ────────────────────────────────────────────────────────

const _billingCycles = ['weekly', 'monthly', 'quarterly', 'yearly'];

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
  const SubscriptionTrackerCreateScreen({
    super.key,
    this.subscriptionId,
    // this.showAppBar = true,
  });

  final String? subscriptionId;
  // final bool showAppBar;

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

  String? _currency;
  String _billingCycle = 'monthly';
  String? _category;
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
    if (_isSubmitting || !_formKey.currentState!.validate()) return;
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
                currency: (_currency ?? 'USD').toLowerCase(),
                billingCycle: _billingCycle,
                category: _category ?? 'other',
                contractDuration: _contractDuration ?? '',
                nextBilling: _nextBilling,
                notes: _notesController.text.trim(),
              ),
            );
        if (!mounted) return;
        final result = ref.read(
          subscriptionTrackerDetailControllerProvider(widget.subscriptionId!),
        );
        if (result.mutationStatus ==
            SubscriptionTrackerDetailMutationStatus.success) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSavedEdit)));
          context.pop();
        } else {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSaveError)));
        }
      } else {
        await ref
            .read(subscriptionTrackerListControllerProvider.notifier)
            .createSubscription(
              TrackedSubscriptionCreate(
                name: _nameController.text.trim(),
                provider: _providerController.text.trim(),
                amount: amountValue,
                currency: (_currency ?? 'USD').toLowerCase(),
                billingCycle: _billingCycle,
                category: _category ?? 'other',
                contractDuration: _contractDuration ?? '',
                nextBilling: _nextBilling,
                startedAt: DateTime.now(),
                notes: _notesController.text.trim(),
              ),
            );
        if (!mounted) return;
        final result = ref.read(subscriptionTrackerListControllerProvider);
        if (result.createStatus == SubscriptionTrackerMutationStatus.success) {
          ref.invalidate(subscriptionTrackerStatsProvider);
          ref.invalidate(subscriptionTrackerUpcomingProvider);
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSavedCreate)));
          context.pop();
        } else {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSaveError)));
        }
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSaveError)));
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  // ─── UI Builders ──────────────────────────────────────────────────────────────

  InputDecoration _buildInputDecoration(
    BuildContext context,
    String label, {
    String? hint,
    Widget? suffixIcon,
  }) {
    final theme = Theme.of(context);
    return InputDecoration(
      labelText: label,
      hintText: hint,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: theme.colorScheme.surfaceContainerHighest.withValues(
        alpha: 0.3,
      ),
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

  Widget _buildSection({
    required String title,
    required String description,
    required List<Widget> children,
  }) {
    return HoomiOneUiFormSection(
      title: title,
      description: description,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  // ─── Build ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();

    final categoriesAsync = ref.watch(
      subscriptionTrackerManagedCategoriesProvider,
    );
    final categoryList = categoriesAsync.maybeWhen(
      data: (data) => data.map((c) => c.name).toList(),
      orElse: () => [
        'streaming',
        'software',
        'utilities',
        'insurance',
        'fitness',
        'other',
      ],
    );

    if (_category != null && !categoryList.contains(_category)) {
      categoryList.add(_category!);
    }

    if (_isEditing && !_populated) {
      final detailState = ref.watch(
        subscriptionTrackerDetailControllerProvider(widget.subscriptionId!),
      );
      if (detailState.status == SubscriptionTrackerDetailStatus.failure) {
        return Scaffold(
          // appBar: widget.showAppBar ? _buildAppBar(context) : null,
          appBar: AppBar(title: Text(l10n.subTrackerEditTitle)),
          body: HoomiFoldAwarePane(
            child: SafeArea(
              child: ErrorView(
                message: l10n.subTrackerErrorDetail,
                retryLabel: l10n.retry,
                onRetry: () => ref
                    .read(
                      subscriptionTrackerDetailControllerProvider(
                        widget.subscriptionId!,
                      ).notifier,
                    )
                    .load(),
              ),
            ),
          ),
        );
      }
      return Scaffold(
        // appBar: widget.showAppBar ? _buildAppBar(context) : null,
        appBar: AppBar(title: Text(l10n.subTrackerEditTitle)),
        body: HoomiFoldAwarePane(
          child: SafeArea(
            child: LoadingView(message: l10n.subTrackerLoadingDetail),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, this title and close action
      // must not be duplicated by a page header in the body.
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
      bottomNavigationBar: HoomiFoldAwarePane(
        child: HoomiOneUiSubmitBar(
          isSubmitting: _isSubmitting,
          submitLabel: l10n.subTrackerSaveSubscription,
          cancelLabel: l10n.subTrackerDismiss,
          onCancel: _isSubmitting ? null : () => context.pop(),
          onSubmit: _isSubmitting ? null : _submit,
        ),
      ),
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.formMaxContentWidth,
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSection(
                      title: l10n.subTrackerGeneralInfo,
                      description: l10n.subTrackerGeneralInfoDescription,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: _buildInputDecoration(
                            context,
                            l10n.subTrackerName,
                          ),
                          textInputAction: TextInputAction.next,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? l10n.subTrackerErrorRequired
                              : null,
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
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final picker = DropdownButtonFormField<String>(
                              initialValue: _category,
                              decoration: _buildInputDecoration(
                                context,
                                l10n.subTrackerCategory,
                              ),
                              items: categoryList
                                  .map(
                                    (category) => DropdownMenuItem(
                                      value: category,
                                      child: Text(
                                        _categoryLabel(category, l10n),
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) =>
                                  setState(() => _category = value),
                              validator: (value) => value == null
                                  ? l10n.subTrackerErrorRequired
                                  : null,
                              icon: const Icon(Icons.keyboard_arrow_down),
                            );
                            final badge = _category == null
                                ? null
                                : CategoryBadge(category: _category!);
                            if (constraints.maxWidth < 520 ||
                                HoomiOneUi.isLargeText(context)) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  picker,
                                  if (badge != null) ...[
                                    const SizedBox(height: HoomiSpacing.sm),
                                    Align(
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: badge,
                                    ),
                                  ],
                                ],
                              );
                            }
                            return Row(
                              children: [
                                Expanded(child: picker),
                                if (badge != null) ...[
                                  const SizedBox(width: HoomiSpacing.md),
                                  badge,
                                ],
                              ],
                            );
                          },
                        ),
                      ],
                    ),

                    _buildSection(
                      title: l10n.subTrackerBillingDetails,
                      description: l10n.subTrackerBillingDetailsDescription,
                      children: [
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final amountField = TextFormField(
                              controller: _amountController,
                              decoration: _buildInputDecoration(
                                context,
                                l10n.subTrackerAmount,
                              ),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              textInputAction: TextInputAction.next,
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return l10n.subTrackerErrorRequired;
                                }
                                final amount = double.tryParse(v.trim());
                                if (amount == null ||
                                    !amount.isFinite ||
                                    amount <= 0) {
                                  return l10n.subTrackerErrorInvalidNumber;
                                }
                                return null;
                              },
                            );
                            final currencyField = CurrencyPickerField(
                              value: _currency,
                              decoration: _buildInputDecoration(
                                context,
                                l10n.subTrackerCurrency,
                              ),
                              onChanged: (v) => setState(() => _currency = v),
                              validator: (v) => v == null
                                  ? l10n.subTrackerErrorRequired
                                  : null,
                            );
                            if (constraints.maxWidth < 520 ||
                                HoomiOneUi.isLargeText(context)) {
                              return Column(
                                children: [
                                  amountField,
                                  const SizedBox(height: HoomiSpacing.md),
                                  currencyField,
                                ],
                              );
                            }
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 2, child: amountField),
                                const SizedBox(width: HoomiSpacing.md),
                                Expanded(flex: 3, child: currencyField),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        DropdownButtonFormField<String>(
                          initialValue: _billingCycle,
                          decoration: _buildInputDecoration(
                            context,
                            l10n.subTrackerBillingCycle,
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
                          icon: const Icon(Icons.keyboard_arrow_down),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        Semantics(
                          label: l10n.subTrackerSelectNextBillingDate,
                          button: true,
                          child: InkWell(
                            onTap: _pickNextBillingDate,
                            borderRadius: BorderRadius.circular(12),
                            child: InputDecorator(
                              decoration: _buildInputDecoration(
                                context,
                                l10n.subTrackerNextBilling,
                                suffixIcon: Icon(
                                  Icons.calendar_today_outlined,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                              child: Text(
                                DateFormat.yMMMd(locale).format(_nextBilling),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        DropdownButtonFormField<String?>(
                          initialValue: _contractDuration,
                          decoration: _buildInputDecoration(
                            context,
                            l10n.subTrackerContractDurationOptional,
                          ),
                          items: _contractDurations
                              .map(
                                (d) => DropdownMenuItem<String?>(
                                  value: d,
                                  child: Text(_durationLabel(d, l10n)),
                                ),
                              )
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _contractDuration = v),
                          icon: const Icon(Icons.keyboard_arrow_down),
                        ),
                      ],
                    ),

                    _buildSection(
                      title: l10n.subTrackerAdditionalInfo,
                      description: l10n.subTrackerAdditionalInfoDescription,
                      children: [
                        TextFormField(
                          controller: _notesController,
                          decoration: _buildInputDecoration(
                            context,
                            l10n.subTrackerNotesOptional,
                          ),
                          maxLines: 3,
                          textInputAction: TextInputAction.done,
                        ),
                      ],
                    ),

                    const SizedBox(height: HoomiSpacing.xl),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
