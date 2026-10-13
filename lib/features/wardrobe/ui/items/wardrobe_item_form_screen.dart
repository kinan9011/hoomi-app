// Wardrobe item create/edit form — built from the item write contract
// (items.md, verified against itemsvc/service.go + handlers/wardrobe_items.go):
//  - `wardrobe_type` is immutable after create (locked in edit mode).
//  - category/pattern/size_system/fit/usage_frequency are closed enums; the
//    "other" choice needs a companion text (category_other, pattern_other,
//    fit_other, usage_other — max 100 chars).
//  - PUT replaces every `attributes` sub-field when the object is sent, and
//    a sent `purchase` fully replaces the stored one (WR14/WR15): an empty
//    amount or date clears it. The form therefore round-trips the fields it
//    doesn't edit (payment method, return status, discount/tax/shipping/
//    refund) from the loaded item, so saving never wipes them.
//  - "Remove purchase" sends `clear_purchase: true` (WR15).

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_item_detail_controller.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../models/wardrobe_core_models.dart';
import 'wardrobe_item_detail_screen.dart' show refreshWardrobeListSources;
import 'wardrobe_item_format.dart';

/// The one per-type `long_tail` key the backend accepts (itemsvc
/// `longTailFields`); other types have no extra field.
const Map<String, String> kWardrobeLongTailKeyByType = <String, String>{
  'perfume': 'fragrance_concentration',
  'watch': 'watch_movement',
  'bag': 'bag_capacity_liters',
};

final RegExp _currencyPattern = RegExp(r'^[A-Z]{3}$');

class WardrobeItemFormScreen extends ConsumerStatefulWidget {
  const WardrobeItemFormScreen({super.key, this.itemId, this.prefill});

  final String? itemId;

  /// field_key -> value from a staged import's accepted fields (Wave 6).
  /// Backend `apply` only persists `ean`/`sku` to the item (see
  /// CONTRACT.md's Wave 6 blockers) — every other accepted field arrives
  /// here so the user can review and actually save it. Applied on top of
  /// the fetched item once, after hydration.
  final Map<String, String>? prefill;

  bool get isEditMode => itemId != null;

  @override
  ConsumerState<WardrobeItemFormScreen> createState() =>
      _WardrobeItemFormScreenState();
}

class _WardrobeItemFormScreenState
    extends ConsumerState<WardrobeItemFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _categoryOtherCtrl = TextEditingController();
  final _primaryColorCtrl = TextEditingController();
  final _secondaryColorsCtrl = TextEditingController();
  final _patternOtherCtrl = TextEditingController();
  final _materialsCtrl = TextEditingController();
  final _sizeLabelCtrl = TextEditingController();
  final _fitOtherCtrl = TextEditingController();
  final _usageOtherCtrl = TextEditingController();
  final _seasonsCtrl = TextEditingController();
  final _occasionsCtrl = TextEditingController();
  final _styleTagsCtrl = TextEditingController();
  final _longTailCtrl = TextEditingController();

  final _priceCtrl = TextEditingController();
  final _currencyCtrl = TextEditingController();
  final _storeCtrl = TextEditingController();
  final _orderNumberCtrl = TextEditingController();

  String _wardrobeType = kWardrobeTypes.first;
  String? _category;
  String? _pattern;
  String? _sizeSystem;
  String? _fit;
  String? _usageFrequency;
  DateTime? _purchaseDate;
  DateTime? _returnDeadline;
  DateTime? _warrantyExpires;

  /// The item as loaded (edit mode) — the source of every purchase field
  /// this form doesn't show, so a save round-trips them unchanged.
  WardrobeItem? _original;
  bool _hydrated = false;
  bool _prefillApplied = false;
  bool _submitting = false;
  Map<String, List<String>> _fieldErrors = const {};

  /// "Remove purchase" was tapped: save sends `clear_purchase: true`.
  bool _removePurchase = false;

  /// The request as first shown — a pop with a different request asks
  /// before discarding the edits.
  String? _baseline;

  @override
  void initState() {
    super.initState();
    final prefill = widget.prefill;
    if (!widget.isEditMode && prefill != null) {
      _prefillApplied = true;
      _applyPrefill(prefill);
    }
  }

  @override
  void dispose() {
    for (final controller in [
      _nameCtrl,
      _descCtrl,
      _categoryOtherCtrl,
      _primaryColorCtrl,
      _secondaryColorsCtrl,
      _patternOtherCtrl,
      _materialsCtrl,
      _sizeLabelCtrl,
      _fitOtherCtrl,
      _usageOtherCtrl,
      _seasonsCtrl,
      _occasionsCtrl,
      _styleTagsCtrl,
      _longTailCtrl,
      _priceCtrl,
      _currencyCtrl,
      _storeCtrl,
      _orderNumberCtrl,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  List<String> _splitCsv(String raw) => raw
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList(growable: false);

  String? _blankToNull(String raw) {
    final trimmed = raw.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  String? _nonEmpty(String? value) =>
      (value == null || value.trim().isEmpty) ? null : value.trim();

  void _hydrateFrom(WardrobeItem item, String locale) {
    _original = item;
    final attrs = item.attributes;
    _wardrobeType = attrs.wardrobeType;
    _nameCtrl.text = item.name;
    _descCtrl.text = item.description ?? '';
    _category = _nonEmpty(attrs.category);
    _categoryOtherCtrl.text = attrs.categoryOther ?? '';
    _primaryColorCtrl.text = attrs.primaryColor ?? '';
    _secondaryColorsCtrl.text = attrs.secondaryColors.join(', ');
    _pattern = _nonEmpty(attrs.pattern);
    _patternOtherCtrl.text = attrs.patternOther ?? '';
    _materialsCtrl.text = attrs.materials.join(', ');
    _sizeLabelCtrl.text = attrs.sizeLabel ?? '';
    _sizeSystem = _nonEmpty(attrs.sizeSystem);
    _fit = _nonEmpty(attrs.fit);
    _fitOtherCtrl.text = attrs.fitOther ?? '';
    _usageFrequency = _nonEmpty(attrs.usageFrequency);
    _usageOtherCtrl.text = attrs.usageFrequencyOther ?? '';
    _seasonsCtrl.text = attrs.seasons.join(', ');
    _occasionsCtrl.text = attrs.occasions.join(', ');
    _styleTagsCtrl.text = attrs.styleTags.join(', ');
    final longTailKey = kWardrobeLongTailKeyByType[_wardrobeType];
    if (longTailKey != null) {
      final value = item.longTail[longTailKey];
      _longTailCtrl.text = value == null ? '' : '$value';
    }

    final purchase = item.purchase;
    if (purchase != null) {
      if (purchase.priceMinor != null) {
        _priceCtrl.text = formatWardrobeMoneyInput(
          purchase.priceMinor!,
          locale,
        );
      }
      _currencyCtrl.text = purchase.currency;
      _storeCtrl.text = purchase.store ?? '';
      _orderNumberCtrl.text = purchase.orderNumber ?? '';
      _purchaseDate = purchase.purchaseDate;
      _returnDeadline = purchase.returnDeadline;
      _warrantyExpires = purchase.warrantyExpires;
    }
  }

  void _applyPrefill(Map<String, String> prefill) {
    String? value(String key) => _nonEmpty(prefill[key]);
    void set(TextEditingController controller, String key) {
      final v = value(key);
      if (v != null) controller.text = v;
    }

    set(_nameCtrl, 'name');
    set(_descCtrl, 'description');
    set(_primaryColorCtrl, 'color');
    set(_materialsCtrl, 'material');
    set(_sizeLabelCtrl, 'size');
    set(_storeCtrl, 'store');
    final currency = value('currency');
    if (currency != null) _currencyCtrl.text = currency.toUpperCase();

    // Enum prefills are only taken when they are a value the backend
    // accepts — an arbitrary scraped string would just 422 on save.
    String? enumValue(String key, List<String> allowed) {
      final v = value(key)?.toLowerCase();
      return (v != null && allowed.contains(v)) ? v : null;
    }

    _category = enumValue('category', kWardrobeCategories) ?? _category;
    _pattern = enumValue('pattern', kWardrobePatterns) ?? _pattern;
    _sizeSystem = enumValue('size_system', kWardrobeSizeSystems) ?? _sizeSystem;
    _fit = enumValue('fit', kWardrobeFits) ?? _fit;

    final priceMinor = int.tryParse(prefill['price'] ?? '');
    if (priceMinor != null) {
      _priceCtrl.text = formatWardrobeMoneyInput(priceMinor, 'en');
    }
    final purchaseDate = DateTime.tryParse(prefill['purchase_date'] ?? '');
    if (purchaseDate != null) _purchaseDate = purchaseDate;
  }

  /// Backend field errors are keyed `name`, `wardrobe_type`,
  /// `attributes.<field>`, `purchase.<field>` or `long_tail.<key>`.
  String? _errorFor(List<String> keys) {
    final messages = <String>[for (final key in keys) ...?_fieldErrors[key]];
    return messages.isEmpty ? null : messages.join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (widget.isEditMode) {
      final provider = wardrobeItemDetailControllerProvider(widget.itemId!);
      // Watched for the form's lifetime: the controller is auto-disposed,
      // and save goes through it.
      final detail = ref.watch(provider);
      if (_hydrated) {
        // Already filled in; later detail changes don't reset the form.
      } else if (detail.item != null) {
        _hydrated = true;
        _hydrateFrom(detail.item!, Localizations.localeOf(context).toString());
        final prefill = widget.prefill;
        if (prefill != null && !_prefillApplied) {
          _prefillApplied = true;
          _applyPrefill(prefill);
        }
      } else {
        // Never show an empty edit form: saving it would overwrite the item
        // with blanks (PUT is a full replace).
        final Widget body = switch (detail.status) {
          WardrobeItemDetailStatus.notFound => EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.wardrobeDetailNotFoundTitle,
            subtitle: l10n.wardrobeDetailNotFoundBody,
          ),
          WardrobeItemDetailStatus.forbidden => EmptyStateView(
            icon: Icons.lock_outline,
            title: l10n.wardrobeDetailForbiddenTitle,
            subtitle: l10n.wardrobeDetailForbiddenBody,
          ),
          WardrobeItemDetailStatus.failure => ErrorView(
            message: l10n.wardrobeDetailErrorTitle,
            retryLabel: l10n.retry,
            onRetry: () => ref.read(provider.notifier).retry(),
          ),
          _ => const LoadingView(),
        };
        return Scaffold(
          appBar: AppBar(title: Text(l10n.wardrobeEditItemTitle)),
          body: body,
        );
      }
    }

    final longTailKey = kWardrobeLongTailKeyByType[_wardrobeType];
    _baseline ??= _snapshot();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (_snapshot() != _baseline && !await _confirmDiscard()) return;
        if (context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.isEditMode
                ? l10n.wardrobeEditItemTitle
                : l10n.wardrobeCreateTitle,
          ),
        ),
        body: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.xl2,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HoomiOneUiFormSection(
                      focus: true,
                      title: l10n.wardrobeFormNameLabel,
                      description: l10n.wardrobeFormIdentitySectionBody,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            key: const ValueKey('wardrobeFormName'),
                            controller: _nameCtrl,
                            maxLength: 255,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: InputDecoration(
                              labelText: l10n.wardrobeFormNameLabel,
                              counterText: '',
                              errorText: _errorFor(['name']),
                            ),
                            validator: (value) =>
                                (value == null || value.trim().isEmpty)
                                ? l10n.wardrobeFormNameRequired
                                : null,
                          ),
                          _spacer,
                          DropdownButtonFormField<String>(
                            key: const ValueKey('wardrobeFormType'),
                            initialValue: _wardrobeType,
                            isExpanded: true,
                            decoration: InputDecoration(
                              labelText: l10n.wardrobeFormTypeLabel,
                              errorText: _errorFor(['wardrobe_type']),
                            ),
                            items: [
                              for (final type in {
                                ...kWardrobeTypes,
                                _wardrobeType,
                              })
                                DropdownMenuItem(
                                  value: type,
                                  child: Text(
                                    wardrobeTypeLabel(l10n, type),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                            onChanged: widget.isEditMode
                                ? null
                                : (value) => setState(
                                    () =>
                                        _wardrobeType = value ?? _wardrobeType,
                                  ),
                          ),
                          _spacer,
                          TextFormField(
                            controller: _descCtrl,
                            minLines: 2,
                            maxLines: 4,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: InputDecoration(
                              labelText: l10n.wardrobeFormDescriptionLabel,
                              alignLabelWithHint: true,
                            ),
                          ),
                          if (longTailKey != null) ...[
                            _spacer,
                            TextFormField(
                              key: const ValueKey('wardrobeFormLongTail'),
                              controller: _longTailCtrl,
                              maxLength: 500,
                              keyboardType: longTailKey == 'bag_capacity_liters'
                                  ? const TextInputType.numberWithOptions(
                                      decimal: true,
                                    )
                                  : TextInputType.text,
                              decoration: InputDecoration(
                                labelText: wardrobeLongTailLabel(
                                  l10n,
                                  longTailKey,
                                ),
                                counterText: '',
                                errorText: _errorFor([
                                  'long_tail.$longTailKey',
                                ]),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    HoomiOneUiFormSection(
                      title: l10n.wardrobeFormAttributesSectionTitle,
                      description: l10n.wardrobeFormAttributesSectionBody,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ..._enumField(
                            fieldKey: 'category',
                            label: l10n.wardrobeFormCategoryLabel,
                            value: _category,
                            options: kWardrobeCategories,
                            labelOf: (v) => wardrobeCategoryLabel(l10n, v),
                            onChanged: (v) => setState(() => _category = v),
                            otherController: _categoryOtherCtrl,
                            otherErrorKey: 'attributes.category_other',
                          ),
                          _spacer,
                          _textField(
                            _primaryColorCtrl,
                            l10n.wardrobeFormPrimaryColorLabel,
                            errorKeys: const ['attributes.primary_color'],
                          ),
                          _spacer,
                          _textField(
                            _secondaryColorsCtrl,
                            l10n.wardrobeFormSecondaryColorsLabel,
                            errorKeys: const ['attributes.secondary_colors'],
                            helper: l10n.wardrobeFormListHint,
                          ),
                          _spacer,
                          ..._enumField(
                            fieldKey: 'pattern',
                            label: l10n.wardrobeFormPatternLabel,
                            value: _pattern,
                            options: kWardrobePatterns,
                            labelOf: (v) => wardrobePatternLabel(l10n, v),
                            onChanged: (v) => setState(() => _pattern = v),
                            otherController: _patternOtherCtrl,
                            otherErrorKey: 'attributes.pattern_other',
                          ),
                          _spacer,
                          _textField(
                            _materialsCtrl,
                            l10n.wardrobeFormMaterialsLabel,
                            errorKeys: const ['attributes.materials'],
                            helper: l10n.wardrobeFormListHint,
                          ),
                          _spacer,
                          _textField(
                            _sizeLabelCtrl,
                            l10n.wardrobeFormSizeLabelLabel,
                            errorKeys: const ['attributes.size_label'],
                          ),
                          _spacer,
                          ..._enumField(
                            fieldKey: 'size_system',
                            label: l10n.wardrobeFormSizeSystemLabel,
                            value: _sizeSystem,
                            options: kWardrobeSizeSystems,
                            labelOf: (v) => wardrobeSizeSystemLabel(l10n, v),
                            onChanged: (v) => setState(() => _sizeSystem = v),
                          ),
                          _spacer,
                          ..._enumField(
                            fieldKey: 'fit',
                            label: l10n.wardrobeFormFitLabel,
                            value: _fit,
                            options: kWardrobeFits,
                            labelOf: (v) => wardrobeFitLabel(l10n, v),
                            onChanged: (v) => setState(() => _fit = v),
                            otherController: _fitOtherCtrl,
                            otherErrorKey: 'attributes.fit_other',
                          ),
                          _spacer,
                          ..._enumField(
                            fieldKey: 'usage_frequency',
                            label: l10n.wardrobeFormUsageFrequencyLabel,
                            value: _usageFrequency,
                            options: kWardrobeUsageFrequencies,
                            labelOf: (v) =>
                                wardrobeUsageFrequencyLabel(l10n, v),
                            onChanged: (v) =>
                                setState(() => _usageFrequency = v),
                            otherController: _usageOtherCtrl,
                            otherErrorKey: 'attributes.usage_frequency_other',
                          ),
                          _spacer,
                          _textField(
                            _seasonsCtrl,
                            l10n.wardrobeFormSeasonsLabel,
                            errorKeys: const ['attributes.seasons'],
                            helper: l10n.wardrobeFormListHint,
                          ),
                          _spacer,
                          _textField(
                            _occasionsCtrl,
                            l10n.wardrobeFormOccasionsLabel,
                            errorKeys: const ['attributes.occasions'],
                            helper: l10n.wardrobeFormListHint,
                          ),
                          _spacer,
                          _textField(
                            _styleTagsCtrl,
                            l10n.wardrobeFormStyleTagsLabel,
                            errorKeys: const ['attributes.style_tags'],
                            helper: l10n.wardrobeFormListHint,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    HoomiOneUiFormSection(
                      title: l10n.wardrobeFormPurchaseSectionTitle,
                      description: l10n.wardrobeFormPurchaseSectionBody,
                      child: _purchaseFields(l10n),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: HoomiOneUiSubmitBar(
          isSubmitting: _submitting,
          submitLabel: widget.isEditMode
              ? l10n.wardrobeSaveChanges
              : l10n.wardrobeCreateSubmit,
          cancelLabel: l10n.cancel,
          onCancel: _submitting ? null : () => Navigator.of(context).maybePop(),
          onSubmit: _submitting ? null : _submit,
        ),
      ),
    );
  }

  String _snapshot() => jsonEncode(
    _buildRequest(Localizations.localeOf(context).toString()).toJson(),
  );

  Future<bool> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context)!;
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.itemFormDiscardTitle),
        content: Text(l10n.itemFormDiscardBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.itemFormKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.itemFormDiscardAction),
          ),
        ],
      ),
    );
    return discard ?? false;
  }

  void _clearPurchaseFields() {
    setState(() {
      _removePurchase = true;
      _priceCtrl.clear();
      _currencyCtrl.clear();
      _storeCtrl.clear();
      _orderNumberCtrl.clear();
      _purchaseDate = null;
      _returnDeadline = null;
      _warrantyExpires = null;
    });
  }

  Widget _purchaseFields(AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toString();
    final price = TextFormField(
      key: const ValueKey('wardrobeFormPrice'),
      controller: _priceCtrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
      decoration: InputDecoration(
        labelText: l10n.wardrobeFormPriceLabel,
        errorText: _errorFor(['purchase.price_minor', 'price_minor']),
      ),
      validator: (value) {
        final raw = value?.trim() ?? '';
        if (raw.isEmpty) return null;
        return parseWardrobeMoneyMinor(raw, locale) == null
            ? l10n.wardrobeFormPriceInvalid
            : null;
      },
    );
    final currency = TextFormField(
      key: const ValueKey('wardrobeFormCurrency'),
      controller: _currencyCtrl,
      maxLength: 3,
      textCapitalization: TextCapitalization.characters,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp('[a-zA-Z]')),
        TextInputFormatter.withFunction(
          (oldValue, newValue) =>
              newValue.copyWith(text: newValue.text.toUpperCase()),
        ),
      ],
      decoration: InputDecoration(
        labelText: l10n.wardrobeFormCurrencyLabel,
        hintText: l10n.wardrobeFormCurrencyHint,
        counterText: '',
        errorText: _errorFor(['purchase.currency', 'currency']),
      ),
      validator: (value) {
        final raw = value?.trim() ?? '';
        if (raw.isEmpty) return null;
        return _currencyPattern.hasMatch(raw.toUpperCase())
            ? null
            : l10n.wardrobeFormCurrencyInvalid;
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _datePickerField(
          label: l10n.wardrobeFormPurchaseDateLabel,
          value: _purchaseDate,
          onPick: (d) => setState(() => _purchaseDate = d),
          onClear: () => setState(() => _purchaseDate = null),
        ),
        _spacer,
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 360 ||
                MediaQuery.textScalerOf(context).scale(1) > 1.4) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [price, _spacer, currency],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: price),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(child: currency),
              ],
            );
          },
        ),
        _spacer,
        _textField(
          _storeCtrl,
          l10n.wardrobeFormStoreLabel,
          errorKeys: const ['purchase.store', 'store'],
        ),
        _spacer,
        _textField(
          _orderNumberCtrl,
          l10n.wardrobeFormOrderNumberLabel,
          errorKeys: const ['purchase.order_number', 'order_number'],
        ),
        _spacer,
        _datePickerField(
          label: l10n.wardrobeFormReturnDeadlineLabel,
          value: _returnDeadline,
          onPick: (d) => setState(() => _returnDeadline = d),
          onClear: () => setState(() => _returnDeadline = null),
        ),
        _spacer,
        _datePickerField(
          label: l10n.wardrobeFormWarrantyExpiresLabel,
          value: _warrantyExpires,
          onPick: (d) => setState(() => _warrantyExpires = d),
          onClear: () => setState(() => _warrantyExpires = null),
        ),
        if (_original?.purchase != null) ...[
          const SizedBox(height: HoomiSpacing.sm),
          if (_removePurchase)
            Text(
              l10n.wardrobeFormPurchaseRemovedNote,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            )
          else
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                key: const ValueKey('wardrobeFormRemovePurchase'),
                icon: const Icon(Icons.delete_outline, size: 18),
                label: Text(l10n.wardrobeFormRemovePurchase),
                onPressed: _clearPurchaseFields,
              ),
            ),
        ],
      ],
    );
  }

  Widget get _spacer => const SizedBox(height: HoomiSpacing.md);

  /// A closed-enum dropdown with a "Not set" entry, plus the companion
  /// "please specify" field when "other" is selected and the backend
  /// requires it ([otherController] non-null). A stored value the app
  /// doesn't know is kept as an extra option so editing never silently
  /// drops it.
  List<Widget> _enumField({
    required String fieldKey,
    required String label,
    required String? value,
    required List<String> options,
    required String Function(String) labelOf,
    required ValueChanged<String?> onChanged,
    TextEditingController? otherController,
    String? otherErrorKey,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final values = <String>{...options, ?value};
    return [
      DropdownButtonFormField<String?>(
        key: ValueKey('wardrobeFormEnum-$fieldKey'),
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          errorText: _errorFor(['attributes.$fieldKey', fieldKey]),
        ),
        items: [
          DropdownMenuItem<String?>(
            value: null,
            child: Text(l10n.wardrobeFormNotSetOption),
          ),
          for (final option in values)
            DropdownMenuItem<String?>(
              value: option,
              child: Text(labelOf(option), overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: onChanged,
      ),
      if (otherController != null && value == 'other') ...[
        const SizedBox(height: HoomiSpacing.sm),
        TextFormField(
          key: ValueKey('wardrobeFormOther-$fieldKey'),
          controller: otherController,
          maxLength: 100,
          decoration: InputDecoration(
            labelText: l10n.wardrobeFormOtherSpecifyLabel,
            errorText: otherErrorKey == null
                ? null
                : _errorFor([otherErrorKey]),
          ),
          validator: (v) => (v == null || v.trim().isEmpty)
              ? l10n.wardrobeFormOtherSpecifyRequired
              : null,
        ),
      ],
    ];
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    List<String> errorKeys = const [],
    String? helper,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        errorText: _errorFor(errorKeys),
      ),
    );
  }

  Widget _datePickerField({
    required String label,
    required DateTime? value,
    required ValueChanged<DateTime> onPick,
    required VoidCallback onClear,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: () async {
          final now = DateTime.now();
          final picked = await showDatePicker(
            context: context,
            initialDate: value ?? now,
            firstDate: DateTime(1970),
            lastDate: DateTime(2100),
          );
          if (picked != null) onPick(picked);
        },
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            suffixIcon: value == null
                ? const Icon(Icons.calendar_month_outlined)
                : IconButton(
                    tooltip: l10n.wardrobeFormClearDate,
                    icon: const Icon(Icons.close),
                    onPressed: onClear,
                  ),
          ),
          child: Text(
            value == null
                ? l10n.wardrobeFormDateNotSet
                : DateFormat.yMMMd(locale).format(value),
          ),
        ),
      ),
    );
  }

  /// Builds the write request. Exposed to the form only; see the file
  /// header for the round-trip rules.
  WardrobeItemWriteRequest _buildRequest(String locale) {
    String? otherText(String? value, TextEditingController controller) =>
        value == 'other' ? _blankToNull(controller.text) : null;

    final attributes = WardrobeItemAttributesInput(
      category: _category,
      categoryOther: otherText(_category, _categoryOtherCtrl),
      primaryColor: _blankToNull(_primaryColorCtrl.text),
      secondaryColors: _splitCsv(_secondaryColorsCtrl.text),
      pattern: _pattern,
      patternOther: otherText(_pattern, _patternOtherCtrl),
      materials: _splitCsv(_materialsCtrl.text),
      sizeLabel: _blankToNull(_sizeLabelCtrl.text),
      sizeSystem: _sizeSystem,
      fit: _fit,
      fitOther: otherText(_fit, _fitOtherCtrl),
      usageFrequency: _usageFrequency,
      usageFrequencyOther: otherText(_usageFrequency, _usageOtherCtrl),
      seasons: _splitCsv(_seasonsCtrl.text),
      occasions: _splitCsv(_occasionsCtrl.text),
      styleTags: _splitCsv(_styleTagsCtrl.text),
    );

    // After "Remove purchase" nothing is round-tripped: a new value typed
    // afterwards starts a fresh purchase record.
    final original = _removePurchase ? null : _original?.purchase;
    final priceMinor = parseWardrobeMoneyMinor(_priceCtrl.text, locale);
    final currency = _blankToNull(_currencyCtrl.text)?.toUpperCase();
    final hasPurchaseInput =
        original != null ||
        priceMinor != null ||
        currency != null ||
        _blankToNull(_storeCtrl.text) != null ||
        _blankToNull(_orderNumberCtrl.text) != null ||
        _purchaseDate != null ||
        _returnDeadline != null ||
        _warrantyExpires != null;

    final purchase = hasPurchaseInput
        ? WardrobeItemPurchaseInput(
            purchaseDate: _purchaseDate,
            priceMinor: priceMinor,
            // Never send an empty currency for an existing purchase: the
            // backend would reset it to EUR.
            currency: currency ?? original?.currency,
            store: _blankToNull(_storeCtrl.text),
            orderNumber: _blankToNull(_orderNumberCtrl.text),
            returnDeadline: _returnDeadline,
            warrantyExpires: _warrantyExpires,
            // Not editable here — round-tripped so PUT doesn't wipe them.
            discountMinor: original?.discountMinor,
            taxMinor: original?.taxMinor,
            shippingMinor: original?.shippingMinor,
            paymentMethod: original?.paymentMethod,
            returnStatus: original?.returnStatus,
            refundMinor: original?.refundMinor,
          )
        : null;

    final longTailKey = kWardrobeLongTailKeyByType[_wardrobeType];
    final longTailValue = _blankToNull(_longTailCtrl.text);

    return WardrobeItemWriteRequest(
      name: _nameCtrl.text.trim(),
      // Always sent: PUT replaces the description, and an empty string is
      // how a user clears it.
      description: _descCtrl.text.trim(),
      wardrobeType: _wardrobeType,
      attributes: attributes,
      longTail: (longTailKey != null && longTailValue != null)
          ? <String, dynamic>{longTailKey: longTailValue}
          : null,
      purchase: purchase,
      clearPurchase: _removePurchase ? true : null,
    );
  }

  Future<void> _submit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final formState = _formKey.currentState;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    if (formState == null || !formState.validate()) {
      messenger
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.wardrobeFormFixErrors)));
      return;
    }

    final locale = Localizations.localeOf(context).toString();
    final request = _buildRequest(locale);

    setState(() {
      _submitting = true;
      _fieldErrors = const {};
    });

    if (widget.isEditMode) {
      final provider = wardrobeItemDetailControllerProvider(widget.itemId!);
      final ok = await ref.read(provider.notifier).updateItem(request);
      if (!mounted) return;
      setState(() => _submitting = false);
      if (!ok) {
        _handleWriteError(ref.read(provider).updateError, messenger, l10n);
        return;
      }
      refreshWardrobeListSources(ref);
      messenger
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.wardrobeUpdateSuccess)));
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(Routes.wardrobeItemDetail_(id: widget.itemId!));
      }
      return;
    }

    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    final created = await controller.createItem(request);
    if (!mounted) return;
    setState(() => _submitting = false);
    if (created == null) {
      final error = ref.read(wardrobeItemsControllerProvider).createError;
      _handleWriteError(error, messenger, l10n);
      return;
    }
    controller.clearCreateFeedback();
    ref.invalidate(wardrobeItemsControllerProvider);
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.wardrobeCreateSuccess)));
    // Land on the new item so photos, location and care can be added
    // straight away.
    context.pushReplacement(Routes.wardrobeItemDetail_(id: created.id));
  }

  void _handleWriteError(
    Object? error,
    ScaffoldMessengerState messenger,
    AppLocalizations l10n,
  ) {
    final fallback = widget.isEditMode
        ? l10n.wardrobeUpdateError
        : l10n.wardrobeCreateError;
    String message;
    if (error is ValidationException && error.fieldErrors.isNotEmpty) {
      setState(() => _fieldErrors = error.fieldErrors);
      message = l10n.wardrobeFormFixErrors;
    } else if (error is NotFoundException) {
      // The item was deleted meanwhile (PUT → 404, WR16).
      message = l10n.wardrobeDetailNotFoundTitle;
    } else {
      message = error == null ? fallback : userErrorMessage(error, fallback);
    }
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }
}
