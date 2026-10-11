// Wardrobe item create/edit form (Phase 3, task 3) — built from the frozen
// request contract (items.md): required identity/type fields, categorized
// attributes, optional purchase/warranty, date-only input, localized
// minor-unit money, and field-level backend errors. `wardrobe_type` is
// immutable after create (items.md) — the type field is locked in edit mode.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_item_detail_controller.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../models/wardrobe_core_models.dart';
import 'wardrobe_item_format.dart';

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

  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _primaryColorCtrl;
  late final TextEditingController _secondaryColorsCtrl;
  late final TextEditingController _patternCtrl;
  late final TextEditingController _materialsCtrl;
  late final TextEditingController _sizeLabelCtrl;
  late final TextEditingController _sizeSystemCtrl;
  late final TextEditingController _fitCtrl;
  late final TextEditingController _usageFrequencyCtrl;
  late final TextEditingController _seasonsCtrl;
  late final TextEditingController _occasionsCtrl;
  late final TextEditingController _styleTagsCtrl;

  late final TextEditingController _priceCtrl;
  late final TextEditingController _currencyCtrl;
  late final TextEditingController _storeCtrl;
  late final TextEditingController _orderNumberCtrl;

  String _wardrobeType = kWardrobeTypes.first;
  DateTime? _purchaseDate;
  DateTime? _returnDeadline;
  DateTime? _warrantyExpires;
  bool _hydrated = false;
  bool _prefillApplied = false;
  bool _submitting = false;
  Map<String, List<String>> _fieldErrors = const {};

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _descCtrl = TextEditingController();
    _categoryCtrl = TextEditingController();
    _primaryColorCtrl = TextEditingController();
    _secondaryColorsCtrl = TextEditingController();
    _patternCtrl = TextEditingController();
    _materialsCtrl = TextEditingController();
    _sizeLabelCtrl = TextEditingController();
    _sizeSystemCtrl = TextEditingController();
    _fitCtrl = TextEditingController();
    _usageFrequencyCtrl = TextEditingController();
    _seasonsCtrl = TextEditingController();
    _occasionsCtrl = TextEditingController();
    _styleTagsCtrl = TextEditingController();
    _priceCtrl = TextEditingController();
    _currencyCtrl = TextEditingController();
    _storeCtrl = TextEditingController();
    _orderNumberCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _categoryCtrl.dispose();
    _primaryColorCtrl.dispose();
    _secondaryColorsCtrl.dispose();
    _patternCtrl.dispose();
    _materialsCtrl.dispose();
    _sizeLabelCtrl.dispose();
    _sizeSystemCtrl.dispose();
    _fitCtrl.dispose();
    _usageFrequencyCtrl.dispose();
    _seasonsCtrl.dispose();
    _occasionsCtrl.dispose();
    _styleTagsCtrl.dispose();
    _priceCtrl.dispose();
    _currencyCtrl.dispose();
    _storeCtrl.dispose();
    _orderNumberCtrl.dispose();
    super.dispose();
  }

  List<String> _splitCsv(String raw) => raw
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList(growable: false);

  void _hydrateFrom(WardrobeItem item) {
    _wardrobeType = item.attributes.wardrobeType;
    _nameCtrl.text = item.name;
    _descCtrl.text = item.description ?? '';
    _categoryCtrl.text = item.attributes.category ?? '';
    _primaryColorCtrl.text = item.attributes.primaryColor ?? '';
    _secondaryColorsCtrl.text = item.attributes.secondaryColors.join(', ');
    _patternCtrl.text = item.attributes.pattern ?? '';
    _materialsCtrl.text = item.attributes.materials.join(', ');
    _sizeLabelCtrl.text = item.attributes.sizeLabel ?? '';
    _sizeSystemCtrl.text = item.attributes.sizeSystem ?? '';
    _fitCtrl.text = item.attributes.fit ?? '';
    _usageFrequencyCtrl.text = item.attributes.usageFrequency ?? '';
    _seasonsCtrl.text = item.attributes.seasons.join(', ');
    _occasionsCtrl.text = item.attributes.occasions.join(', ');
    _styleTagsCtrl.text = item.attributes.styleTags.join(', ');

    final purchase = item.purchase;
    if (purchase != null) {
      if (purchase.priceMinor != null) {
        _priceCtrl.text = (purchase.priceMinor! / 100).toStringAsFixed(2);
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
    void set(TextEditingController controller, String key) {
      final value = prefill[key];
      if (value != null && value.trim().isNotEmpty) controller.text = value;
    }

    set(_nameCtrl, 'name');
    set(_descCtrl, 'description');
    set(_categoryCtrl, 'category');
    set(_primaryColorCtrl, 'color');
    set(_patternCtrl, 'pattern');
    set(_materialsCtrl, 'material');
    set(_sizeLabelCtrl, 'size');
    set(_sizeSystemCtrl, 'size_system');
    set(_fitCtrl, 'fit');
    set(_storeCtrl, 'store');
    set(_currencyCtrl, 'currency');

    final priceMinor = int.tryParse(prefill['price'] ?? '');
    if (priceMinor != null) {
      _priceCtrl.text = (priceMinor / 100).toStringAsFixed(2);
    }
    final purchaseDate = DateTime.tryParse(prefill['purchase_date'] ?? '');
    if (purchaseDate != null) _purchaseDate = purchaseDate;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (widget.isEditMode && !_hydrated) {
      final detail = ref.watch(
        wardrobeItemDetailControllerProvider(widget.itemId!),
      );
      if (detail.item != null) {
        _hydrated = true;
        _hydrateFrom(detail.item!);
        final prefill = widget.prefill;
        if (prefill != null && !_prefillApplied) {
          _prefillApplied = true;
          _applyPrefill(prefill);
        }
      } else if (detail.status == WardrobeItemDetailStatus.loading) {
        return Scaffold(
          appBar: AppBar(title: Text(l10n.wardrobeEditItemTitle)),
          body: const LoadingView(),
        );
      }
    }

    return Scaffold(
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
                      controller: _nameCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeFormNameLabel,
                        errorText: _fieldErrors['name']?.join(' '),
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? l10n.wardrobeFormNameRequired
                          : null,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    DropdownButtonFormField<String>(
                      initialValue: _wardrobeType,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeFormTypeLabel,
                        errorText: _fieldErrors['wardrobe_type']?.join(' '),
                      ),
                      items: [
                        for (final type in kWardrobeTypes)
                          DropdownMenuItem(
                            value: type,
                            child: Text(wardrobeTypeLabel(l10n, type)),
                          ),
                      ],
                      onChanged: widget.isEditMode
                          ? null
                          : (value) => setState(
                              () => _wardrobeType = value ?? _wardrobeType,
                            ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _descCtrl,
                      minLines: 2,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeFormDescriptionLabel,
                        alignLabelWithHint: true,
                      ),
                    ),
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
                    _textField(
                      _categoryCtrl,
                      l10n.wardrobeFormCategoryLabel,
                      key: 'category',
                    ),
                    _spacer,
                    _textField(
                      _primaryColorCtrl,
                      l10n.wardrobeFormPrimaryColorLabel,
                      key: 'primary_color',
                    ),
                    _spacer,
                    _textField(
                      _secondaryColorsCtrl,
                      l10n.wardrobeFormSecondaryColorsLabel,
                    ),
                    _spacer,
                    _textField(
                      _patternCtrl,
                      l10n.wardrobeFormPatternLabel,
                      key: 'pattern',
                    ),
                    _spacer,
                    _textField(_materialsCtrl, l10n.wardrobeFormMaterialsLabel),
                    _spacer,
                    _textField(_sizeLabelCtrl, l10n.wardrobeFormSizeLabelLabel),
                    _spacer,
                    _textField(
                      _sizeSystemCtrl,
                      l10n.wardrobeFormSizeSystemLabel,
                      key: 'size_system',
                    ),
                    _spacer,
                    _textField(_fitCtrl, l10n.wardrobeFormFitLabel, key: 'fit'),
                    _spacer,
                    _textField(
                      _usageFrequencyCtrl,
                      l10n.wardrobeFormUsageFrequencyLabel,
                      key: 'usage_frequency',
                    ),
                    _spacer,
                    _textField(_seasonsCtrl, l10n.wardrobeFormSeasonsLabel),
                    _spacer,
                    _textField(_occasionsCtrl, l10n.wardrobeFormOccasionsLabel),
                    _spacer,
                    _textField(_styleTagsCtrl, l10n.wardrobeFormStyleTagsLabel),
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              HoomiOneUiFormSection(
                title: l10n.wardrobeFormPurchaseSectionTitle,
                description: l10n.wardrobeFormPurchaseSectionBody,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _datePickerField(
                      label: l10n.wardrobeFormPurchaseDateLabel,
                      value: _purchaseDate,
                      onPick: (d) => setState(() => _purchaseDate = d),
                      onClear: () => setState(() => _purchaseDate = null),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: TextFormField(
                            controller: _priceCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: InputDecoration(
                              labelText: l10n.wardrobeFormPriceLabel,
                              errorText: _fieldErrors['price_minor']?.join(' '),
                            ),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Expanded(
                          child: TextFormField(
                            controller: _currencyCtrl,
                            textCapitalization: TextCapitalization.characters,
                            decoration: InputDecoration(
                              labelText: l10n.wardrobeFormCurrencyLabel,
                              errorText: _fieldErrors['currency']?.join(' '),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    _textField(
                      _storeCtrl,
                      l10n.wardrobeFormStoreLabel,
                      key: 'store',
                    ),
                    _spacer,
                    _textField(
                      _orderNumberCtrl,
                      l10n.wardrobeFormOrderNumberLabel,
                      key: 'order_number',
                    ),
                    _spacer,
                    _datePickerField(
                      label: l10n.wardrobeFormReturnDeadlineLabel,
                      value: _returnDeadline,
                      onPick: (d) => setState(() => _returnDeadline = d),
                      onClear: () => setState(() => _returnDeadline = null),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    _datePickerField(
                      label: l10n.wardrobeFormWarrantyExpiresLabel,
                      value: _warrantyExpires,
                      onPick: (d) => setState(() => _warrantyExpires = d),
                      onClear: () => setState(() => _warrantyExpires = null),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _submitting,
        submitLabel: widget.isEditMode
            ? l10n.wardrobeSaveChanges
            : l10n.wardrobeCreateSubmit,
        cancelLabel: l10n.cancel,
        onCancel: _submitting ? null : () => context.pop(),
        onSubmit: _submitting ? null : _submit,
      ),
    );
  }

  Widget get _spacer => const SizedBox(height: HoomiSpacing.md);

  Widget _textField(
    TextEditingController controller,
    String label, {
    String? key,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        errorText: key == null ? null : _fieldErrors[key]?.join(' '),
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

  Future<void> _submit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;

    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);

    final attributes = WardrobeItemAttributesInput(
      category: _categoryCtrl.text.trim().isEmpty
          ? null
          : _categoryCtrl.text.trim(),
      primaryColor: _primaryColorCtrl.text.trim().isEmpty
          ? null
          : _primaryColorCtrl.text.trim(),
      secondaryColors: _splitCsv(_secondaryColorsCtrl.text),
      pattern: _patternCtrl.text.trim().isEmpty
          ? null
          : _patternCtrl.text.trim(),
      materials: _splitCsv(_materialsCtrl.text),
      sizeLabel: _sizeLabelCtrl.text.trim().isEmpty
          ? null
          : _sizeLabelCtrl.text.trim(),
      sizeSystem: _sizeSystemCtrl.text.trim().isEmpty
          ? null
          : _sizeSystemCtrl.text.trim(),
      fit: _fitCtrl.text.trim().isEmpty ? null : _fitCtrl.text.trim(),
      usageFrequency: _usageFrequencyCtrl.text.trim().isEmpty
          ? null
          : _usageFrequencyCtrl.text.trim(),
      seasons: _splitCsv(_seasonsCtrl.text),
      occasions: _splitCsv(_occasionsCtrl.text),
      styleTags: _splitCsv(_styleTagsCtrl.text),
    );

    final priceMinor = parseWardrobeMoneyMinor(_priceCtrl.text, locale);
    final hasPurchaseInput =
        priceMinor != null ||
        _currencyCtrl.text.trim().isNotEmpty ||
        _storeCtrl.text.trim().isNotEmpty ||
        _orderNumberCtrl.text.trim().isNotEmpty ||
        _purchaseDate != null ||
        _returnDeadline != null ||
        _warrantyExpires != null;

    final purchase = hasPurchaseInput
        ? WardrobeItemPurchaseInput(
            purchaseDate: _purchaseDate,
            priceMinor: priceMinor,
            currency: _currencyCtrl.text.trim().isEmpty
                ? null
                : _currencyCtrl.text.trim().toUpperCase(),
            store: _storeCtrl.text.trim().isEmpty
                ? null
                : _storeCtrl.text.trim(),
            orderNumber: _orderNumberCtrl.text.trim().isEmpty
                ? null
                : _orderNumberCtrl.text.trim(),
            returnDeadline: _returnDeadline,
            warrantyExpires: _warrantyExpires,
          )
        : null;

    final request = WardrobeItemWriteRequest(
      name: _nameCtrl.text.trim(),
      description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      wardrobeType: _wardrobeType,
      attributes: attributes,
      purchase: purchase,
    );

    setState(() {
      _submitting = true;
      _fieldErrors = const {};
    });

    if (widget.isEditMode) {
      final controller = ref.read(
        wardrobeItemDetailControllerProvider(widget.itemId!).notifier,
      );
      final ok = await controller.updateItem(request);
      if (!mounted) return;
      setState(() => _submitting = false);
      if (!ok) {
        final error = ref
            .read(wardrobeItemDetailControllerProvider(widget.itemId!))
            .updateError;
        _handleWriteError(error, messenger, l10n);
        return;
      }
      ref.invalidate(wardrobeItemsControllerProvider);
      messenger
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.wardrobeUpdateSuccess)));
      context.pop();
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
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.wardrobeCreateSuccess)));
    context.pop();
  }

  void _handleWriteError(
    Object? error,
    ScaffoldMessengerState messenger,
    AppLocalizations l10n,
  ) {
    if (error is ValidationException && error.fieldErrors.isNotEmpty) {
      setState(() => _fieldErrors = error.fieldErrors);
    }
    final message = error is AppException
        ? error.message
        : (widget.isEditMode
              ? l10n.wardrobeUpdateError
              : l10n.wardrobeCreateError);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }
}
