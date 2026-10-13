import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/subscription_tiers_controller.dart';
import '../../models/admin_models.dart';
import 'admin_feedback.dart';
import 'tier_list_tile.dart'
    show adminBillingIntervalLabel, adminBillingIntervals;

/// Opens the create/edit tier form: full screen on phones, a sized dialog on
/// larger windows. Resolves true when the tier was saved.
Future<bool> showAdminTierForm(
  BuildContext context, {
  AdminSubscriptionTier? existing,
}) async {
  final compact = MediaQuery.sizeOf(context).width < 600;
  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final form = AdminTierForm(existing: existing);
      if (compact) return Dialog.fullscreen(child: form);
      final size = MediaQuery.sizeOf(ctx);
      return Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 640,
            maxHeight: math.max(320, size.height * 0.85),
          ),
          child: form,
        ),
      );
    },
  );
  return saved ?? false;
}

/// Parses a user-typed decimal. Accepts Arabic-Indic digits and either
/// `.` or `,` as the decimal mark (the last one wins), so "9,99", "9.99"
/// and "٩٫٩٩" all read as 9.99 whatever the app locale.
double? parseAdminDecimal(String raw) {
  const arabic = '٠١٢٣٤٥٦٧٨٩';
  const persian = '۰۱۲۳۴۵۶۷۸۹';
  var s = raw.trim();
  for (var i = 0; i < 10; i++) {
    s = s.replaceAll(arabic[i], '$i').replaceAll(persian[i], '$i');
  }
  s = s.replaceAll('٫', '.').replaceAll(RegExp(r'[\s  ٬]'), '');
  final sep = math.max(s.lastIndexOf('.'), s.lastIndexOf(','));
  if (sep >= 0) {
    final whole = s.substring(0, sep).replaceAll(RegExp('[.,]'), '');
    s = '$whole.${s.substring(sep + 1)}';
  }
  return double.tryParse(s);
}

/// Lowercase slug derived from [name]; empty when nothing usable remains.
String adminSlugify(String name) => name
    .toLowerCase()
    .replaceAll(RegExp('[^a-z0-9]+'), '-')
    .replaceAll(RegExp(r'^-+|-+$'), '');

final _slugPattern = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');
final _currencyPattern = RegExp(r'^[A-Za-z]{3}$');

class AdminTierForm extends ConsumerStatefulWidget {
  const AdminTierForm({super.key, this.existing});

  final AdminSubscriptionTier? existing;

  @override
  ConsumerState<AdminTierForm> createState() => _AdminTierFormState();
}

class _AdminTierFormState extends ConsumerState<AdminTierForm> {
  final _formKey = GlobalKey<FormState>();
  late final AdminSubscriptionTier _t =
      widget.existing ?? const AdminSubscriptionTier(id: '', name: '');
  late final _name = TextEditingController(text: _t.name);
  late final _slug = TextEditingController(text: _t.slug);
  late final _description = TextEditingController(text: _t.description);
  late final _currency = TextEditingController(
    text: (_t.currency.isEmpty ? 'usd' : _t.currency).toUpperCase(),
  );
  late final _stripeLink = TextEditingController(text: _t.stripeLink);
  TextEditingController? _priceCtrl;
  TextEditingController get _price => _priceCtrl!;
  late final Map<String, TextEditingController> _ints = {
    'maxCollections': _intCtrl(_t.maxCollections),
    'maxMembersPerCollection': _intCtrl(_t.maxMembersPerCollection),
    'maxGuestsPerCollection': _intCtrl(_t.maxGuestsPerCollection),
    'storageLimitMb': _intCtrl(_t.storageLimitMb),
    'aiCallsPerMonth': _intCtrl(_t.aiCallsPerMonth),
    'apiRequestsPerMinute': _intCtrl(_t.apiRequestsPerMinute),
    'apiRequestsPerHour': _intCtrl(_t.apiRequestsPerHour),
    'trialDurationDays': _intCtrl(_t.trialDurationDays),
    'sortOrder': _intCtrl(_t.sortOrder),
  };
  late String? _billingInterval = _t.billingInterval;
  late bool _isActive = _t.isActive;
  late bool _isDefault = _t.isDefault;
  late bool _isTrial = _t.isTrial;

  /// New tiers derive the slug from the name until the admin edits it.
  late bool _slugTouched = widget.existing != null;

  bool get _isEdit => widget.existing != null;

  TextEditingController _intCtrl(int value) =>
      TextEditingController(text: '$value');

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Needs the locale, so it can't be a field initializer.
    final locale = AppLocalizations.of(context)!.localeName;
    _priceCtrl ??= TextEditingController(
      text: _isEdit
          ? NumberFormat('0.00', locale).format(_t.priceCents / 100)
          : '',
    );
  }

  @override
  void dispose() {
    for (final c in [
      _name,
      _slug,
      _description,
      _currency,
      _stripeLink,
      ?_priceCtrl,
      ..._ints.values,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  int _int(String key) => parseAdminDecimal(_ints[key]!.text)?.round() ?? 0;

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final priceText = _price.text.trim();
    final input = SubscriptionTierInput(
      name: _name.text.trim(),
      slug: _slug.text.trim(),
      description: _description.text.trim(),
      sortOrder: _int('sortOrder'),
      isDefault: _isDefault,
      isTrial: _isTrial,
      isActive: _isActive,
      maxCollections: _int('maxCollections'),
      maxMembersPerCollection: _int('maxMembersPerCollection'),
      maxGuestsPerCollection: _int('maxGuestsPerCollection'),
      storageLimitMb: _int('storageLimitMb'),
      aiCallsPerMonth: _int('aiCallsPerMonth'),
      apiRequestsPerMinute: _int('apiRequestsPerMinute'),
      apiRequestsPerHour: _int('apiRequestsPerHour'),
      trialDurationDays: _int('trialDurationDays'),
      stripeLink: _stripeLink.text.trim(),
      billingInterval: _billingInterval,
      priceCents: priceText.isEmpty
          ? 0
          : ((parseAdminDecimal(priceText) ?? 0) * 100).round(),
      currency: _currency.text.trim().toLowerCase(),
    );
    final notifier = ref.read(subscriptionTiersControllerProvider.notifier);
    final ok = _isEdit
        ? await notifier.updateTier(widget.existing!.id, input)
        : await notifier.createTier(input);
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context, true);
    } else {
      showAdminSnackBar(context, l10n.adminTierActionError);
    }
  }

  String? _required(String? v) {
    final l10n = AppLocalizations.of(context)!;
    return (v == null || v.trim().isEmpty) ? l10n.requiredFieldError : null;
  }

  String? _wholeNumber(String? v) {
    final l10n = AppLocalizations.of(context)!;
    final value = parseAdminDecimal(v ?? '');
    if (value == null || value < 0 || value != value.roundToDouble()) {
      return l10n.adminWholeNumberError;
    }
    return null;
  }

  Widget _intField(String key, String label, {String? helper}) {
    return TextFormField(
      controller: _ints[key],
      decoration: InputDecoration(labelText: label, helperText: helper),
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      validator: _wholeNumber,
    );
  }

  /// One column on narrow forms, two side by side when there is room.
  Widget _grid(List<Widget> children) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 520 ? 2 : 1;
        const gap = HoomiSpacing.md;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }

  Widget _section(String title) => Padding(
    padding: const EdgeInsetsDirectional.only(
      top: HoomiSpacing.lg,
      bottom: HoomiSpacing.sm,
    ),
    child: Semantics(
      header: true,
      child: Text(title, style: Theme.of(context).textTheme.titleSmall),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSubmitting = ref.watch(
      subscriptionTiersControllerProvider.select((s) => s.isSubmitting),
    );

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: l10n.cancel,
          onPressed: isSubmitting ? null : () => Navigator.pop(context, false),
        ),
        title: Text(_isEdit ? l10n.adminEditTier : l10n.adminAddTier),
      ),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          children: [
            _grid([
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: l10n.adminTierName),
                textInputAction: TextInputAction.next,
                maxLength: 255,
                validator: _required,
                onChanged: (value) {
                  if (!_slugTouched) _slug.text = adminSlugify(value);
                },
              ),
              TextFormField(
                controller: _slug,
                decoration: InputDecoration(
                  labelText: l10n.adminTierSlug,
                  helperText: l10n.adminTierSlugHelper,
                  helperMaxLines: 2,
                ),
                textInputAction: TextInputAction.next,
                maxLength: 255,
                onChanged: (_) => _slugTouched = true,
                validator: (v) =>
                    _required(v) ??
                    (_slugPattern.hasMatch(v!.trim())
                        ? null
                        : l10n.adminTierSlugError),
              ),
            ]),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _description,
              decoration: InputDecoration(labelText: l10n.adminTierDescription),
              minLines: 1,
              maxLines: 3,
              maxLength: 1000,
            ),
            _section(l10n.adminTierSectionPricing),
            _grid([
              TextFormField(
                controller: _price,
                decoration: InputDecoration(labelText: l10n.adminTierPrice),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.next,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  final value = parseAdminDecimal(v);
                  return value == null || value < 0
                      ? l10n.nonNegativeNumberError
                      : null;
                },
              ),
              TextFormField(
                controller: _currency,
                decoration: InputDecoration(labelText: l10n.adminTierCurrency),
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.next,
                maxLength: 3,
                validator: (v) => _currencyPattern.hasMatch(v?.trim() ?? '')
                    ? null
                    : l10n.adminTierCurrencyError,
              ),
              DropdownButtonFormField<String?>(
                initialValue: _billingInterval,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.adminTierBillingInterval,
                ),
                items: [
                  for (final interval in <String?>[
                    null,
                    ...adminBillingIntervals,
                  ])
                    DropdownMenuItem<String?>(
                      value: interval,
                      child: Text(
                        adminBillingIntervalLabel(interval, l10n),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (value) => setState(() => _billingInterval = value),
              ),
              TextFormField(
                controller: _stripeLink,
                decoration: InputDecoration(
                  labelText: l10n.adminTierStripeLink,
                ),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return null;
                  final uri = Uri.tryParse(v);
                  return uri == null ||
                          uri.host.isEmpty ||
                          !uri.isScheme('https')
                      ? l10n.validHttpsUrlError
                      : null;
                },
              ),
            ]),
            _section(l10n.adminTierSectionLimits),
            Text(
              l10n.adminTierLimitsHelper,
              style: HoomiOneUi.subList(context)?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _grid([
              _intField('maxCollections', l10n.adminTierLimitCollections),
              _intField('maxMembersPerCollection', l10n.adminTierLimitMembers),
              _intField('maxGuestsPerCollection', l10n.adminTierLimitGuests),
              _intField('storageLimitMb', l10n.adminTierLimitStorageMb),
              _intField('aiCallsPerMonth', l10n.adminTierLimitAiCalls),
              _intField(
                'apiRequestsPerMinute',
                l10n.adminTierLimitApiPerMinute,
              ),
              _intField('apiRequestsPerHour', l10n.adminTierLimitApiPerHour),
              _intField('trialDurationDays', l10n.adminTierTrialDays),
            ]),
            _section(l10n.adminTierSectionOptions),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.adminTierActive),
              subtitle: Text(l10n.adminTierActiveHelper),
              value: _isActive,
              onChanged: (v) => setState(() => _isActive = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.adminTierDefault),
              subtitle: Text(l10n.adminTierDefaultHelper),
              value: _isDefault,
              onChanged: (v) => setState(() => _isDefault = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.adminTierTrial),
              subtitle: Text(l10n.adminTierTrialHelper),
              value: _isTrial,
              onChanged: (v) => setState(() => _isTrial = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _intField('sortOrder', l10n.adminTierSortOrder),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: OverflowBar(
            alignment: MainAxisAlignment.end,
            overflowAlignment: OverflowBarAlignment.end,
            spacing: HoomiSpacing.sm,
            overflowSpacing: HoomiSpacing.sm,
            children: [
              TextButton(
                onPressed: isSubmitting
                    ? null
                    : () => Navigator.pop(context, false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: isSubmitting ? null : _save,
                child: isSubmitting
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.adminSaveChanges),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
