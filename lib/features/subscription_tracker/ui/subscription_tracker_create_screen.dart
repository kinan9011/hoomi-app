import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/utils/subscription_http_url.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/currencies/currency_picker_field.dart';
import '../data/subscription_tracker_detail_controller.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_stats_provider.dart';
import '../models/subscription_tracker_models.dart';
import '../../shell/widgets/glass_top_bar.dart';
import 'widgets/billing_cycle_badge.dart';
import 'widgets/category_badge.dart';
import 'widgets/subscription_form_utils.dart';
import 'widgets/subscription_list_enums.dart';
import 'widgets/subscription_row.dart';

const _contractDurations = <String?>[
  null,
  'monthly',
  'quarterly',
  'yearly',
  '2yr',
  '3yr',
];

/// Create and edit form (`/subscription-tracker/create`,
/// `/subscription-tracker/:id/edit`).
///
/// The backend applies PATCH semantics to `PUT /subscriptions/{id}`, so edit
/// only sends the fields this form shows (visibility is left untouched) and
/// uses the `clear*` flags to empty optional fields.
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

  final _nameController = TextEditingController();
  final _providerController = TextEditingController();
  final _amountController = TextEditingController();
  final _customDaysController = TextEditingController();
  final _urlController = TextEditingController();
  final _paymentController = TextEditingController();
  final _notesController = TextEditingController();
  final _iconController = TextEditingController();
  final _tagController = TextEditingController();
  List<String> _tags = [];

  String? _currency;
  String _billingCycle = 'monthly';
  String? _category;
  String? _contractDuration;
  late DateTime _nextBilling;
  late DateTime _startedAt;
  DateTime? _cancelBy;
  bool _autoRenew = true;
  bool _detailsExpanded = false;

  bool _isSubmitting = false;
  bool _leaving = false;
  bool _populated = false;
  bool _listening = false;
  bool _built = false;
  String _initialSnapshot = '';
  TrackedSubscriptionOut? _original;

  bool get _isEditing => widget.subscriptionId != null;

  AutoDisposeStateNotifierProvider<
    SubscriptionTrackerDetailController,
    SubscriptionTrackerDetailState
  >
  get _detailProvider =>
      subscriptionTrackerDetailControllerProvider(widget.subscriptionId!);

  @override
  void initState() {
    super.initState();
    final today = calendarDateLocal(DateTime.now());
    _startedAt = today;
    _nextBilling = DateTime(today.year, today.month + 1, today.day);
    if (!_isEditing) _initialSnapshot = _snapshot();
  }

  // Not initState: a detail already cached by the detail screen fires the
  // listener immediately, and _applyDetail reads Localizations from context.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isEditing || _listening) return;
    _listening = true;
    ref.listenManual<SubscriptionTrackerDetailState>(_detailProvider, (
      _,
      next,
    ) {
      final detail = next.detail;
      if (detail == null || _populated) return;
      _applyDetail(detail);
      if (_built && mounted) setState(() {});
    }, fireImmediately: true);
  }

  void _applyDetail(TrackedSubscriptionOut d) {
    _populated = true;
    _original = d;
    final locale = Localizations.maybeLocaleOf(context)?.toString() ?? 'en';
    _nameController.text = d.name;
    _providerController.text = d.provider;
    _amountController.text = formatEditableAmount(d.amount, locale);
    _customDaysController.text = d.customDays?.toString() ?? '';
    _urlController.text = d.url ?? '';
    _paymentController.text = d.paymentMethod ?? '';
    _notesController.text = d.notes;
    _iconController.text = d.icon ?? '';
    _tags = [...d.tags];
    _currency = d.currency.toUpperCase();
    _billingCycle = subscriptionBillingCycles.contains(d.billingCycle)
        ? d.billingCycle
        : 'monthly';
    _category = d.category.isEmpty ? 'other' : d.category;
    _contractDuration = _contractDurations.contains(d.contractDuration)
        ? (d.contractDuration.isEmpty ? null : d.contractDuration)
        : null;
    _nextBilling = calendarDateLocal(d.nextBilling);
    _startedAt = calendarDateLocal(d.startedAt);
    _cancelBy = d.cancelBy == null ? null : calendarDateLocal(d.cancelBy!);
    _autoRenew = d.autoRenew;
    _detailsExpanded =
        d.provider.isNotEmpty ||
        (d.url?.isNotEmpty ?? false) ||
        (d.paymentMethod?.isNotEmpty ?? false) ||
        d.contractDuration.isNotEmpty ||
        d.cancelBy != null ||
        d.notes.isNotEmpty ||
        (d.icon?.isNotEmpty ?? false) ||
        d.tags.isNotEmpty ||
        !d.autoRenew;
    _initialSnapshot = _snapshot();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _providerController.dispose();
    _amountController.dispose();
    _customDaysController.dispose();
    _urlController.dispose();
    _paymentController.dispose();
    _notesController.dispose();
    _iconController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  // ─── Dirty tracking ──────────────────────────────────────────────────────────

  String _snapshot() => [
    _nameController.text.trim(),
    _providerController.text.trim(),
    _amountController.text.trim(),
    _customDaysController.text.trim(),
    _urlController.text.trim(),
    _paymentController.text.trim(),
    _notesController.text.trim(),
    _iconController.text.trim(),
    _tags.join('\u0002'),
    _tagController.text.trim(),
    _currency,
    _billingCycle,
    _category,
    _contractDuration,
    _nextBilling.toIso8601String(),
    _startedAt.toIso8601String(),
    _cancelBy?.toIso8601String(),
    _autoRenew,
  ].join('\u0001');

  bool get _isDirty =>
      !_leaving &&
      (!_isEditing || _populated) &&
      _snapshot() != _initialSnapshot;

  Future<void> _leave() async {
    setState(() => _leaving = true);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(
        _isEditing
            ? Routes.subscriptionTrackerDetail_(id: widget.subscriptionId!)
            : Routes.subscriptionTrackerAll_,
      );
    }
  }

  Future<void> _requestLeave() async {
    if (_isSubmitting) return;
    if (!_isDirty) {
      await _leave();
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final discard = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.stFormDiscardTitle),
        content: Text(l10n.stFormDiscardBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.stFormKeepEditing),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.stFormDiscard),
          ),
        ],
      ),
    );
    if (discard == true && mounted) await _leave();
  }

  // ─── Validation ──────────────────────────────────────────────────────────────

  String get _locale => Localizations.localeOf(context).toString();

  double? get _amount =>
      parseLocalizedAmount(_amountController.text, locale: _locale);

  int? get _customDays => int.tryParse(_customDaysController.text.trim());

  String? _validateAmount(String? v, AppLocalizations l10n) {
    if (v == null || v.trim().isEmpty) return l10n.subTrackerErrorRequired;
    final amount = parseLocalizedAmount(v, locale: _locale);
    if (amount == null || amount <= 0 || amount >= 1e10) {
      return l10n.stFormAmountInvalid;
    }
    return null;
  }

  String? _validateCustomDays(String? v, AppLocalizations l10n) {
    final days = int.tryParse(v?.trim() ?? '');
    if (days == null || days < 1 || days > 3650) {
      return l10n.stFormCustomDaysInvalid;
    }
    return null;
  }

  String? _urlError(AppLocalizations l10n) {
    final url = normalizeWebsiteUrl(_urlController.text);
    if (url.isEmpty) return null;
    return SubscriptionHttpUrl.isValid(url) ? null : l10n.subTrackerUrlInvalid;
  }

  String? _iconError(AppLocalizations l10n) {
    final url = normalizeWebsiteUrl(_iconController.text);
    if (url.isEmpty) return null;
    return SubscriptionHttpUrl.isValid(url) ? null : l10n.subTrackerUrlInvalid;
  }

  /// Commits the text in the tag field (comma separated) to [_tags].
  void _commitTag() {
    final added = _tagController.text
        .split(RegExp('[,،]'))
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty);
    final seen = _tags.map((t) => t.toLowerCase()).toSet();
    setState(() {
      for (final t in added) {
        if (seen.add(t.toLowerCase())) _tags.add(t);
      }
      _tagController.clear();
    });
  }

  String? _nextBillingError(AppLocalizations l10n) =>
      _nextBilling.isBefore(_startedAt) ? l10n.stFormNextBeforeStart : null;

  // ─── Pickers ─────────────────────────────────────────────────────────────────

  Future<DateTime?> _pickDate(DateTime initial, String helpText) {
    return showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
      helpText: helpText,
    );
  }

  // ─── Submit ──────────────────────────────────────────────────────────────────

  Future<void> _submit() async {
    if (_isSubmitting) return;
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    // A tag typed but not yet confirmed would be lost on save.
    if (_tagController.text.trim().isNotEmpty) _commitTag();
    final detailsInvalid = _urlError(l10n) != null || _iconError(l10n) != null;
    final valid = _formKey.currentState!.validate();
    if (!valid || detailsInvalid) {
      if (detailsInvalid && !_detailsExpanded) {
        setState(() => _detailsExpanded = true);
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _formKey.currentState?.validate(),
        );
      }
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      if (_isEditing) {
        await _submitEdit(l10n);
      } else {
        await _submitCreate(l10n);
      }
    } finally {
      if (mounted && !_leaving) setState(() => _isSubmitting = false);
    }
  }

  String? _nullIfEmpty(String v) => v.trim().isEmpty ? null : v.trim();

  Future<void> _submitCreate(AppLocalizations l10n) async {
    final notifier = ref.read(
      subscriptionTrackerListControllerProvider.notifier,
    );
    final created = await notifier.createSubscription(
      TrackedSubscriptionCreate(
        name: _nameController.text.trim(),
        provider: _providerController.text.trim(),
        url: _nullIfEmpty(normalizeWebsiteUrl(_urlController.text)),
        icon: _nullIfEmpty(normalizeWebsiteUrl(_iconController.text)),
        tags: _tags,
        category: _category ?? 'other',
        amount: _amount!,
        currency: (_currency ?? 'USD').toUpperCase(),
        billingCycle: _billingCycle,
        customDays: _billingCycle == 'custom' ? _customDays : null,
        nextBilling: _nextBilling,
        startedAt: _startedAt,
        autoRenew: _autoRenew,
        paymentMethod: _nullIfEmpty(_paymentController.text),
        contractDuration: _contractDuration ?? '',
        cancelBy: _cancelBy,
        notes: _notesController.text.trim(),
      ),
    );
    if (!mounted) return;
    if (created == null) {
      final error = ref
          .read(subscriptionTrackerListControllerProvider)
          .createError;
      notifier.clearCreateFeedback();
      _showError(l10n, error);
      return;
    }
    notifier.clearCreateFeedback();
    _showMessage(l10n.subTrackerSavedCreate);
    setState(() => _leaving = true);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    // Replace the form with the new subscription so Back returns to where
    // the user started, not to an empty form.
    context.pushReplacement(Routes.subscriptionTrackerDetail_(id: created.id));
  }

  Future<void> _submitEdit(AppLocalizations l10n) async {
    final o = _original;
    if (o == null) return;
    final url = normalizeWebsiteUrl(_urlController.text);
    final payment = _paymentController.text.trim();
    final icon = normalizeWebsiteUrl(_iconController.text);
    final hadIcon = o.icon?.isNotEmpty ?? false;
    final hadUrl = o.url?.isNotEmpty ?? false;
    final hadPayment = o.paymentMethod?.isNotEmpty ?? false;
    final custom = _billingCycle == 'custom';

    final notifier = ref.read(_detailProvider.notifier);
    final ok = await notifier.update(
      TrackedSubscriptionUpdate(
        name: _nameController.text.trim(),
        provider: _providerController.text.trim(),
        url: url.isEmpty ? null : url,
        clearUrl: url.isEmpty && hadUrl ? true : null,
        icon: icon.isEmpty ? null : icon,
        clearIcon: icon.isEmpty && hadIcon ? true : null,
        tags: _tags,
        category: _category ?? 'other',
        amount: _amount,
        currency: (_currency ?? o.currency).toUpperCase(),
        billingCycle: _billingCycle,
        customDays: custom ? _customDays : null,
        clearCustomDays: !custom && o.customDays != null ? true : null,
        nextBilling: isSameCalendarDay(o.nextBilling, _nextBilling)
            ? null
            : _nextBilling,
        startedAt: isSameCalendarDay(o.startedAt, _startedAt)
            ? null
            : _startedAt,
        autoRenew: _autoRenew,
        paymentMethod: payment.isEmpty ? null : payment,
        clearPaymentMethod: payment.isEmpty && hadPayment ? true : null,
        contractDuration: _contractDuration ?? '',
        cancelBy: _cancelBy == null || isSameCalendarDay(o.cancelBy, _cancelBy)
            ? null
            : _cancelBy,
        clearCancelBy: _cancelBy == null && o.cancelBy != null ? true : null,
        notes: _notesController.text.trim(),
      ),
    );
    if (!mounted) return;
    final error = ref.read(_detailProvider).error;
    notifier.clearMutationFeedback();
    if (!ok) {
      _showError(l10n, error);
      return;
    }
    _showMessage(l10n.subTrackerSavedEdit);
    await _leave();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _showError(AppLocalizations l10n, Object? error) {
    _showMessage(
      subscriptionWriteErrorMessage(l10n, error, l10n.subTrackerSaveError),
    );
  }

  // ─── UI ──────────────────────────────────────────────────────────────────────

  InputDecoration _decoration(
    BuildContext context,
    String label, {
    String? hint,
    Widget? suffixIcon,
    Widget? prefixIcon,
    String? errorText,
  }) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(HoomiSpacing.radiusMd);
    return InputDecoration(
      labelText: label,
      hintText: hint,
      errorText: errorText,
      errorMaxLines: 3,
      suffixIcon: suffixIcon,
      prefixIcon: prefixIcon,
      filled: true,
      fillColor: context.glass.field,
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: theme.colorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: theme.colorScheme.error, width: 2),
      ),
    );
  }

  Widget _dateField({
    required BuildContext context,
    required String label,
    required DateTime? value,
    required ValueChanged<DateTime> onPicked,
    VoidCallback? onClear,
    String? errorText,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final text = value == null
        ? l10n.stFormNotSet
        : formatSubscriptionDate(context, value);
    return Semantics(
      button: true,
      label: l10n.stFormSelectDate(label),
      value: text,
      excludeSemantics: onClear == null,
      child: InkWell(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        onTap: _isSubmitting
            ? null
            : () async {
                final picked = await _pickDate(value ?? _nextBilling, label);
                if (picked != null && mounted) onPicked(picked);
              },
        child: InputDecorator(
          isEmpty: false,
          decoration: _decoration(
            context,
            label,
            errorText: errorText,
            suffixIcon: onClear != null && value != null
                ? IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: l10n.stFormClearDate,
                    onPressed: _isSubmitting ? null : onClear,
                  )
                : Icon(
                    Icons.calendar_today_outlined,
                    color: theme.colorScheme.primary,
                  ),
          ),
          child: Text(
            text,
            style: value == null
                ? theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  )
                : theme.textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }

  Widget _gap() => const SizedBox(height: HoomiSpacing.md);

  /// Two fields side by side on wide screens, stacked on phones and with large
  /// text so labels never squeeze into one-letter-per-line columns.
  Widget _pair(Widget a, Widget b, {int flexA = 1, int flexB = 1}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 520 || HoomiOneUi.isLargeText(context)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [a, _gap(), b],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: flexA, child: a),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(flex: flexB, child: b),
          ],
        );
      },
    );
  }

  List<String> _categories() {
    final async = ref.watch(subscriptionTrackerManagedCategoriesProvider);
    final names = <String>[
      ...kSubscriptionDefaultCategories,
      ...?async.valueOrNull?.map((c) => c.name),
    ];
    if (_category != null) names.add(_category!);
    final seen = <String>{};
    return [
      for (final n in names)
        if (n.trim().isNotEmpty && seen.add(n.toLowerCase())) n,
    ];
  }

  String _durationLabel(String? duration, AppLocalizations l10n) {
    return switch (duration) {
      null => l10n.stFormContractNone,
      'monthly' => l10n.subTrackerCycleMonthly,
      'quarterly' => l10n.subTrackerCycleQuarterly,
      'yearly' => l10n.subTrackerCycleYearly,
      '2yr' => l10n.subTrackerContract2yr,
      '3yr' => l10n.subTrackerContract3yr,
      _ => duration,
    };
  }

  /// Close + title form bar (the shared [GlassFormTopBar]: no shell
  /// search, bell or Add on a form).
  PreferredSizeWidget _appBar(AppLocalizations l10n) {
    return GlassFormTopBar(
      title: _isEditing ? l10n.subTrackerEditTitle : l10n.subTrackerCreateTitle,
      closeLabel: MaterialLocalizations.of(context).closeButtonTooltip,
      onClose: _requestLeave,
    );
  }

  @override
  Widget build(BuildContext context) {
    _built = true;
    final l10n = AppLocalizations.of(context)!;

    if (_isEditing && !_populated) {
      final detailState = ref.watch(_detailProvider);
      final failed =
          detailState.status == SubscriptionTrackerDetailStatus.failure ||
          detailState.status == SubscriptionTrackerDetailStatus.notFound;
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _appBar(l10n),
        body: HoomiFoldAwarePane(
          child: SafeArea(
            child: failed
                ? ErrorView(
                    message:
                        detailState.status ==
                            SubscriptionTrackerDetailStatus.notFound
                        ? l10n.stFormNotFoundTitle
                        : l10n.subTrackerErrorDetail,
                    retryLabel: l10n.retry,
                    onRetry: () => ref.read(_detailProvider.notifier).load(),
                  )
                : LoadingView(message: l10n.subTrackerLoadingDetail),
          ),
        ),
      );
    }

    final categories = _categories();

    return PopScope(
      canPop: !_isDirty && !_isSubmitting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _requestLeave();
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _appBar(l10n),
        bottomNavigationBar: HoomiFoldAwarePane(
          child: HoomiOneUiSubmitBar(
            isSubmitting: _isSubmitting,
            submitLabel: l10n.subTrackerSaveSubscription,
            cancelLabel: l10n.subTrackerDismiss,
            onCancel: _isSubmitting ? null : _requestLeave,
            onSubmit: _isSubmitting ? null : _submit,
          ),
        ),
        body: HoomiFoldAwarePane(
          child: SafeArea(
            child: HoomiOneUiResponsiveContent(
              maxWidth: HoomiOneUi.formMaxContentWidth,
              child: Form(
                key: _formKey,
                onChanged: () => setState(() {}),
                child: AutofillGroup(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.md,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _essentials(context, l10n, categories),
                        _details(context, l10n),
                        const SizedBox(height: HoomiSpacing.xl),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _essentials(
    BuildContext context,
    AppLocalizations l10n,
    List<String> categories,
  ) {
    return HoomiOneUiFormSection(
      title: l10n.stFormEssentials,
      description: l10n.stFormEssentialsDescription,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            key: const ValueKey('stForm.name'),
            controller: _nameController,
            enabled: !_isSubmitting,
            decoration: _decoration(
              context,
              l10n.stFormRequiredMark(l10n.subTrackerNameLabel),
              hint: l10n.subTrackerNameHint,
            ),
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
            maxLength: 255,
            buildCounter:
                (_, {required currentLength, required isFocused, maxLength}) =>
                    null,
            validator: (v) {
              final value = v?.trim() ?? '';
              if (value.isEmpty) return l10n.subTrackerErrorRequired;
              if (value.length > 255) return l10n.stFormNameTooLong;
              return null;
            },
          ),
          _gap(),
          _pair(
            TextFormField(
              key: const ValueKey('stForm.amount'),
              controller: _amountController,
              enabled: !_isSubmitting,
              decoration: _decoration(
                context,
                l10n.stFormRequiredMark(l10n.subTrackerAmount),
                hint: formatEditableAmount(9.99, _locale),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9٠-٩۰-۹.,٫٬ ]')),
              ],
              textInputAction: TextInputAction.next,
              validator: (v) => _validateAmount(v, l10n),
            ),
            CurrencyPickerField(
              value: _currency,
              decoration: _decoration(
                context,
                l10n.stFormRequiredMark(l10n.subTrackerCurrency),
              ),
              onChanged: (v) => setState(() => _currency = v),
              validator: (v) => v == null ? l10n.subTrackerErrorRequired : null,
            ),
            flexA: 2,
            flexB: 3,
          ),
          _gap(),
          DropdownButtonFormField<String>(
            key: const ValueKey('stForm.cycle'),
            initialValue: _billingCycle,
            isExpanded: true,
            decoration: _decoration(context, l10n.subTrackerBillingCycle),
            items: [
              for (final c in subscriptionBillingCycles)
                DropdownMenuItem(
                  value: c,
                  child: Text(
                    subscriptionCycleLabel(l10n, c),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: _isSubmitting
                ? null
                : (v) => setState(() => _billingCycle = v ?? 'monthly'),
            icon: const Icon(Icons.keyboard_arrow_down),
          ),
          if (_billingCycle == 'custom') ...[
            _gap(),
            TextFormField(
              key: const ValueKey('stForm.customDays'),
              controller: _customDaysController,
              enabled: !_isSubmitting,
              decoration: _decoration(
                context,
                l10n.stFormRequiredMark(l10n.stFormCustomDays),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textInputAction: TextInputAction.next,
              validator: (v) => _validateCustomDays(v, l10n),
            ),
          ],
          _gap(),
          _dateField(
            context: context,
            label: l10n.subTrackerNextBilling,
            value: _nextBilling,
            errorText: _nextBillingError(l10n),
            onPicked: (d) => setState(() => _nextBilling = d),
          ),
          _gap(),
          _categoryField(context, l10n, categories),
        ],
      ),
    );
  }

  Widget _categoryField(
    BuildContext context,
    AppLocalizations l10n,
    List<String> categories,
  ) {
    final picker = DropdownButtonFormField<String>(
      key: const ValueKey('stForm.category'),
      initialValue: _category,
      isExpanded: true,
      decoration: _decoration(
        context,
        l10n.stFormRequiredMark(l10n.subTrackerCategory),
      ),
      items: [
        for (final c in categories)
          DropdownMenuItem(
            value: c,
            child: Text(
              subscriptionCategoryLabel(l10n, c),
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: _isSubmitting ? null : (v) => setState(() => _category = v),
      validator: (v) => v == null ? l10n.subTrackerErrorRequired : null,
      icon: const Icon(Icons.keyboard_arrow_down),
    );
    if (_category == null) return picker;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        picker,
        const SizedBox(height: HoomiSpacing.sm),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: CategoryBadge(category: _category!),
        ),
      ],
    );
  }

  Widget _details(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final header = Semantics(
      button: true,
      expanded: _detailsExpanded,
      child: InkWell(
        key: const ValueKey('stForm.moreDetails'),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        onTap: () => setState(() => _detailsExpanded = !_detailsExpanded),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.stFormMoreDetails,
                        style: HoomiOneUi.title(context),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.stFormMoreDetailsDescription,
                        style: HoomiOneUi.subList(
                          context,
                        )?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                AnimatedRotation(
                  turns: _detailsExpanded ? 0.5 : 0,
                  duration: HoomiOneUi.motionDuration(
                    context,
                    const Duration(milliseconds: 180),
                  ),
                  child: const Icon(Icons.expand_more),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiOneUi.internalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          if (_detailsExpanded) ...[
            const SizedBox(height: HoomiOneUi.sectionSpacing),
            TextFormField(
              controller: _providerController,
              enabled: !_isSubmitting,
              decoration: _decoration(
                context,
                l10n.subTrackerProvider,
                hint: l10n.subTrackerProviderHint,
              ),
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
            ),
            _gap(),
            TextFormField(
              key: const ValueKey('stForm.url'),
              controller: _urlController,
              enabled: !_isSubmitting,
              decoration: _decoration(
                context,
                l10n.subTrackerUrl,
                hint: l10n.stFormUrlHint,
                prefixIcon: const Icon(Icons.link),
              ),
              keyboardType: TextInputType.url,
              autofillHints: const [AutofillHints.url],
              autocorrect: false,
              textInputAction: TextInputAction.next,
              validator: (_) => _urlError(l10n),
            ),
            _gap(),
            TextFormField(
              key: const ValueKey('stForm.icon'),
              controller: _iconController,
              enabled: !_isSubmitting,
              decoration: _decoration(
                context,
                l10n.stFormIconUrl,
                hint: l10n.stFormIconUrlHint,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8),
                  child: SubscriptionThumb(
                    icon: normalizeWebsiteUrl(_iconController.text),
                    category: _category ?? 'other',
                    size: 32,
                  ),
                ),
              ),
              keyboardType: TextInputType.url,
              autocorrect: false,
              textInputAction: TextInputAction.next,
              validator: (_) => _iconError(l10n),
            ),
            _gap(),
            _pair(
              _dateField(
                context: context,
                label: l10n.stFormStartDate,
                value: _startedAt,
                onPicked: (d) => setState(() => _startedAt = d),
              ),
              _dateField(
                context: context,
                label: l10n.subTrackerCancelBy,
                value: _cancelBy,
                onPicked: (d) => setState(() => _cancelBy = d),
                onClear: () => setState(() => _cancelBy = null),
              ),
            ),
            _gap(),
            // The switch says the title, the help text is the hint.
            MergeSemantics(
              child: Semantics(
                hint: l10n.stFormAutoRenewSubtitle,
                child: HRow(
                  title: ExcludeSemantics(
                    child: Text(l10n.subTrackerAutoRenew),
                  ),
                  subtitle: ExcludeSemantics(
                    child: Text(l10n.stFormAutoRenewSubtitle),
                  ),
                  onTap: _isSubmitting
                      ? null
                      : () => setState(() => _autoRenew = !_autoRenew),
                  trailing: HToggle(
                    value: _autoRenew,
                    semanticLabel: l10n.subTrackerAutoRenew,
                    enabled: !_isSubmitting,
                    onChanged: (v) => setState(() => _autoRenew = v),
                  ),
                ),
              ),
            ),
            _gap(),
            TextFormField(
              controller: _paymentController,
              enabled: !_isSubmitting,
              decoration: _decoration(
                context,
                l10n.subTrackerPaymentMethod,
                hint: l10n.stFormPaymentMethodHint,
                prefixIcon: const Icon(Icons.credit_card_outlined),
              ),
              textInputAction: TextInputAction.next,
            ),
            _gap(),
            DropdownButtonFormField<String?>(
              initialValue: _contractDuration,
              isExpanded: true,
              decoration: _decoration(context, l10n.subTrackerContractDuration),
              items: [
                for (final d in _contractDurations)
                  DropdownMenuItem<String?>(
                    value: d,
                    child: Text(
                      _durationLabel(d, l10n),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: _isSubmitting
                  ? null
                  : (v) => setState(() => _contractDuration = v),
              icon: const Icon(Icons.keyboard_arrow_down),
            ),
            _gap(),
            TextFormField(
              controller: _notesController,
              enabled: !_isSubmitting,
              decoration: _decoration(context, l10n.subTrackerNotes),
              minLines: 2,
              maxLines: 5,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
            ),
            _gap(),
            TextField(
              key: const ValueKey('stForm.tags'),
              controller: _tagController,
              enabled: !_isSubmitting,
              decoration: _decoration(
                context,
                l10n.stFormTags,
                hint: l10n.stFormTagsHint,
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _commitTag(),
              onChanged: (v) {
                if (v.contains(',') || v.contains('،')) _commitTag();
              },
            ),
            if (_tags.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.sm,
                children: [
                  for (final t in _tags)
                    InputChip(
                      label: Text(t),
                      deleteButtonTooltipMessage: l10n.stFormRemoveTag(t),
                      onDeleted: _isSubmitting
                          ? null
                          : () => setState(() => _tags.remove(t)),
                    ),
                ],
              ),
            ],
          ],
        ],
      ),
    );
  }
}
