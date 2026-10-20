import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_unit_dropdown.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/core/widgets/one_ui.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../data/food_categories_controller.dart';
import '../data/food_controller.dart';
import '../data/food_detail_controller.dart';
import '../data/food_repository.dart';
import '../models/food_models.dart';
import 'widgets/food_barcode_field.dart';
import 'widgets/food_category_picker_sheet.dart';
import 'widgets/food_icon_picker.dart';
import 'widgets/food_location_picker.dart';
import 'widgets/food_number_input.dart';

/// Create (no [itemId]) or edit (with [itemId]) a food item.
///
/// Edit sends a full PUT (the backend replaces every field, including
/// clearing category/location when null), so every field is hydrated from
/// the loaded detail before the form can be submitted.
class FoodItemCreateScreen extends ConsumerStatefulWidget {
  const FoodItemCreateScreen({super.key, this.itemId, this.showAppBar = true});

  final String? itemId;
  final bool showAppBar;

  bool get isEditMode => itemId != null;

  @override
  ConsumerState<FoodItemCreateScreen> createState() =>
      _FoodItemCreateScreenState();
}

class _FoodItemCreateScreenState extends ConsumerState<FoodItemCreateScreen> {
  static const double _contentMaxWidth = 1120;
  static const double _wideLayoutBreakpoint = 900;
  // Any OpenFoodFacts subdomain: lookups also return regional hosts
  // (de./uk.openfoodfacts.org) and the .net mirror.
  static const _scannerImageHosts = ['openfoodfacts.org', 'openfoodfacts.net'];

  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();
  final _nameFieldKey = GlobalKey<FormFieldState<String>>();
  final _thresholdFieldKey = GlobalKey<FormFieldState<String>>();
  final _batchQtyFieldKey = GlobalKey<FormFieldState<String>>();
  final _batchPriceFieldKey = GlobalKey<FormFieldState<String>>();

  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _barcodeCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _packageSizeCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _lowStockCtrl = TextEditingController(text: '0');
  final _batchQtyCtrl = TextEditingController();
  final _batchPriceCtrl = TextEditingController();
  final _batchNumberCtrl = TextEditingController();
  final _batchLotCtrl = TextEditingController();
  final _batchManufacturerCtrl = TextEditingController();
  final _batchNotesCtrl = TextEditingController();

  PantryUnit _selectedUnit = PantryUnit.piece;
  String? _selectedCategoryId;
  String? _selectedLocationId;
  String _icon = '';
  String _imageURL = '';

  /// Brand / package size as loaded for edit: unchanged values are left out
  /// of the PUT so the server keeps them (FB3), even if this copy was stale.
  String _loadedBrand = '';
  String _loadedPackageSize = '';

  /// Facts from the last barcode lookup (FB3). Null = none scanned, so an
  /// edit leaves the stored values alone.
  List<String>? _scannedAllergens;
  String? _scannedNutriScore;
  FoodNutriments? _scannedNutriments;
  DateTime? _batchExpiryDate;
  DateTime? _batchPurchaseDate;
  bool _batchExpanded = false;
  bool _didHydrateEditForm = false;
  bool _submitting = false;
  bool _dirty = false;
  String _pristine = '';

  List<TextEditingController> get _textControllers => [
    _nameCtrl,
    _descCtrl,
    _barcodeCtrl,
    _brandCtrl,
    _packageSizeCtrl,
    _notesCtrl,
    _lowStockCtrl,
    _batchQtyCtrl,
    _batchPriceCtrl,
    _batchNumberCtrl,
    _batchLotCtrl,
    _batchManufacturerCtrl,
    _batchNotesCtrl,
  ];

  String get _locale => Localizations.localeOf(context).toString();

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    _pristine = _snapshot();
    if (widget.isEditMode) {
      final detail = ref
          .read(foodDetailControllerProvider(widget.itemId!))
          .detail;
      if (detail != null) _hydrate(detail);
    } else {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _prefillFromScanner(),
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    for (final controller in _textControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // ─── Dirty tracking ─────────────────────────────────────────────────────

  String _snapshot() => [
    for (final controller in _textControllers) controller.text,
    _selectedUnit.name,
    _selectedCategoryId,
    _selectedLocationId,
    _icon,
    _imageURL,
    _batchExpiryDate,
    _batchPurchaseDate,
  ].join('\u0000');

  void _updateDirty() {
    final dirty = _snapshot() != _pristine;
    if (dirty != _dirty && mounted) setState(() => _dirty = dirty);
  }

  void _change(VoidCallback update) {
    setState(update);
    _updateDirty();
  }

  void _hydrate(FoodItemOut detail) {
    _didHydrateEditForm = true;
    _nameCtrl.text = detail.name;
    _descCtrl.text = detail.description;
    _barcodeCtrl.text = detail.barcode;
    _brandCtrl.text = _loadedBrand = detail.brand;
    _packageSizeCtrl.text = _loadedPackageSize = detail.packageSize;
    _notesCtrl.text = detail.notes;
    _selectedUnit = detail.unit;
    _selectedCategoryId = detail.category?.id;
    _selectedLocationId = detail.location?.id;
    _lowStockCtrl.text = '${detail.lowStockThreshold}';
    _icon = detail.icon;
    _imageURL = detail.imageURL;
    _pristine = _snapshot();
    _dirty = false;
  }

  void _prefillFromScanner() {
    if (!mounted) return;
    final params = GoRouterState.of(context).uri.queryParameters;
    if (params.isEmpty) return;

    setState(() {
      _nameCtrl.text = params['name'] ?? _nameCtrl.text;
      _barcodeCtrl.text = params['barcode'] ?? _barcodeCtrl.text;
      _descCtrl.text = params['description'] ?? _descCtrl.text;
      final imageURL = _scannerImageURL(params['imageUrl']);
      if (imageURL != null) _imageURL = imageURL;
      if ((params['barcode'] != null || params['name'] != null) &&
          _batchQtyCtrl.text.isEmpty) {
        _batchQtyCtrl.text = '1';
        _batchExpanded = true;
      }
    });
    // Leaving now would throw away a scan: treat the prefill as a change.
    _updateDirty();
  }

  /// The lookup image as an https URL, or null when it is not an
  /// OpenFoodFacts image. Some products still carry http:// URLs, which
  /// Android/iOS refuse to load, so they are upgraded.
  String? _scannerImageURL(String? url) {
    final parsed = Uri.tryParse(url?.trim() ?? '');
    if (parsed == null ||
        (parsed.scheme != 'https' && parsed.scheme != 'http')) {
      return null;
    }
    final host = parsed.host.toLowerCase();
    final allowed = _scannerImageHosts.any(
      (root) => host == root || host.endsWith('.$root'),
    );
    return allowed ? parsed.replace(scheme: 'https').toString() : null;
  }

  // ─── Build ──────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = widget.isEditMode ? l10n.foodEditTitle : l10n.foodCreateTitle;

    if (widget.isEditMode) {
      final provider = foodDetailControllerProvider(widget.itemId!);
      ref.listen(provider.select((state) => state.detail), (previous, next) {
        if (next != null && !_didHydrateEditForm) {
          setState(() => _hydrate(next));
        }
      });
      final detailState = ref.watch(provider);
      if (!_didHydrateEditForm) {
        final failed =
            detailState.status == FoodDetailStatus.failure ||
            detailState.status == FoodDetailStatus.notFound;
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: widget.showAppBar
              ? _FormTopBar(
                  title: title,
                  desk: MediaQuery.sizeOf(context).width >= 900,
                )
              : null,
          body: SafeArea(
            top: !widget.showAppBar,
            child: failed
                ? ErrorView(
                    message: detailState.status == FoodDetailStatus.notFound
                        ? l10n.foodDetailNotFound
                        : l10n.foodDetailError,
                    retryLabel: l10n.commonRetry,
                    onRetry: ref.read(provider.notifier).retry,
                  )
                : LoadingView(
                    message: l10n.foodDetailLoading,
                    semanticsLabel: l10n.foodDetailLoading,
                  ),
          ),
        );
      }
    }

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmDiscard());
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: widget.showAppBar
            ? _FormTopBar(
                title: title,
                desk: MediaQuery.sizeOf(context).width >= 900,
                action: _TopSave(
                  label: l10n.commonSave,
                  onPressed: _submitting ? null : _doSubmit,
                ),
              )
            : null,
        body: SafeArea(
          top: !widget.showAppBar,
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            onChanged: _updateDirty,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= _wideLayoutBreakpoint;
                final product = _buildProductSection(l10n);
                final storage = _buildStorageSection(l10n);
                final notes = _buildNotesSection(l10n);
                final batch = widget.isEditMode
                    ? null
                    : _buildBatchSection(l10n);
                const gap = SizedBox(height: HoomiSpacing.md);
                return Scrollbar(
                  controller: _scrollController,
                  thumbVisibility: isWide,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.only(
                      top: HoomiOneUi.sectionSpacing,
                      bottom: HoomiOneUi.largeSectionSpacing,
                    ),
                    child: HoomiOneUiResponsiveContent(
                      maxWidth: _contentMaxWidth,
                      child: isWide
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: Column(
                                    children: [product, gap, notes],
                                  ),
                                ),
                                const SizedBox(width: HoomiSpacing.lg),
                                Expanded(
                                  flex: 5,
                                  child: Column(
                                    children: [
                                      storage,
                                      if (batch != null) ...[gap, batch],
                                    ],
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                product,
                                gap,
                                storage,
                                gap,
                                notes,
                                if (batch != null) ...[gap, batch],
                              ],
                            ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        bottomNavigationBar: _FoodFormSubmitBar(
          isSubmitting: _submitting,
          submitLabel: widget.isEditMode
              ? l10n.foodSaveChanges
              : l10n.foodCreateCta,
          cancelLabel: l10n.cancel,
          onCancel: () => Navigator.of(context).maybePop(),
          onSubmit: _doSubmit,
        ),
      ),
    );
  }

  Widget _buildProductSection(AppLocalizations l10n) {
    return HoomiOneUiFormSection(
      focus: true,
      title: l10n.foodFormWhatIsIt,
      description: l10n.foodCreateProductSectionBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedSize(
            duration: HoomiOneUi.motionDuration(
              context,
              const Duration(milliseconds: 220),
            ),
            curve: Curves.easeOutCubic,
            alignment: AlignmentDirectional.topCenter,
            child: _imageURL.isEmpty
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    child: _ImagePreviewCard(
                      imageURL: _imageURL,
                      nameListenable: _nameCtrl,
                      fallbackName: l10n.foodScannedProduct,
                      removeTooltip: l10n.foodImageRemoveTooltip,
                      onClear: () => _change(() => _imageURL = ''),
                    ),
                  ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FoodIconPicker(
                value: _icon,
                onChanged: (value) => _change(() => _icon = value),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: TextFormField(
                  key: _nameFieldKey,
                  controller: _nameCtrl,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(labelText: l10n.foodNameLabel),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? l10n.foodNameRequired
                      : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          FoodBarcodeField(
            controller: _barcodeCtrl,
            onScanned: _onBarcodeScanned,
          ),
          const SizedBox(height: HoomiSpacing.md),
          _ResponsivePair(
            first: TextFormField(
              controller: _brandCtrl,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              inputFormatters: [LengthLimitingTextInputFormatter(200)],
              decoration: InputDecoration(labelText: l10n.foodBrandLabel),
            ),
            second: TextFormField(
              controller: _packageSizeCtrl,
              textInputAction: TextInputAction.next,
              inputFormatters: [LengthLimitingTextInputFormatter(100)],
              decoration: InputDecoration(
                labelText: l10n.foodPackageSizeLabel,
                hintText: l10n.foodPackageSizeHint,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _descCtrl,
            textInputAction: TextInputAction.newline,
            textCapitalization: TextCapitalization.sentences,
            minLines: 2,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: l10n.foodDescriptionLabel,
              alignLabelWithHint: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStorageSection(AppLocalizations l10n) {
    final categories = ref.watch(foodCategoriesControllerProvider).categories;
    final categoryName = _selectedCategoryId == null
        ? l10n.foodCategoryNone
        : categories
                  .where((category) => category.id == _selectedCategoryId)
                  .firstOrNull
                  ?.name ??
              l10n.foodCategoryNone;

    return HoomiOneUiFormSection(
      focus: true,
      title: l10n.foodFormWhereKept,
      description: l10n.foodCreateStorageSectionBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PickerField(
            label: l10n.category,
            semanticsLabel: l10n.foodSelectCategory,
            value: categoryName,
            onTap: () => FoodCategoryPickerSheet.show(
              context,
              selectedCategoryId: _selectedCategoryId,
              onSelected: (id) => _change(() => _selectedCategoryId = id),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          _LocationSelector(
            selectedLocationId: _selectedLocationId,
            onChanged: (id) => _change(() => _selectedLocationId = id),
          ),
          const SizedBox(height: HoomiSpacing.md),
          _ResponsivePair(
            first: PantryUnitDropdown(
              value: _selectedUnit,
              onChanged: (value) =>
                  _change(() => _selectedUnit = value ?? _selectedUnit),
              decoration: InputDecoration(labelText: l10n.foodUnitLabel),
            ),
            second: TextFormField(
              key: _thresholdFieldKey,
              controller: _lowStockCtrl,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              inputFormatters: const [FoodNumberInputFormatter()],
              decoration: InputDecoration(
                labelText: l10n.foodLowStockThresholdLabel,
              ),
              validator: (value) {
                final parsed = parseFoodWholeNumber(value, _locale);
                return parsed == null || parsed < 0
                    ? l10n.foodLowStockThresholdInvalid
                    : null;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection(AppLocalizations l10n) {
    return HoomiOneUiFormSection(
      title: l10n.foodFormAnythingElse,
      description: l10n.foodCreateNotesSectionBody,
      child: TextFormField(
        controller: _notesCtrl,
        textInputAction: TextInputAction.newline,
        textCapitalization: TextCapitalization.sentences,
        minLines: 3,
        maxLines: 6,
        decoration: InputDecoration(
          labelText: l10n.foodNotesLabel,
          alignLabelWithHint: true,
        ),
      ),
    );
  }

  /// Collapsible first-batch section. The fields stay mounted while
  /// collapsed so they still validate — an invalid quantity hidden in a
  /// collapsed tile used to drop the whole batch silently.
  Widget _buildBatchSection(AppLocalizations l10n) {
    final g = context.glass;

    return GlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: _batchExpanded,
            child: InkWell(
              onTap: () => setState(() => _batchExpanded = !_batchExpanded),
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.foodCreateBatchSection,
                            style: hText(
                              context,
                              14.5,
                              weight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.foodCreateBatchSectionBody,
                            style: hText(context, 14, color: g.inkSoft),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    AnimatedRotation(
                      turns: _batchExpanded ? 0.5 : 0,
                      duration: HoomiOneUi.motionDuration(
                        context,
                        const Duration(milliseconds: 200),
                      ),
                      child: Icon(Icons.expand_more_rounded, color: g.inkSoft),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Visibility(
            visible: _batchExpanded,
            maintainState: true,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                0,
                HoomiSpacing.md,
                HoomiSpacing.md,
              ),
              child: _buildBatchFields(l10n),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBatchFields(AppLocalizations l10n) {
    const gap = SizedBox(height: HoomiSpacing.md);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ResponsivePair(
          first: TextFormField(
            key: _batchQtyFieldKey,
            controller: _batchQtyCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            inputFormatters: const [FoodNumberInputFormatter()],
            decoration: InputDecoration(labelText: l10n.foodBatchQuantityLabel),
            validator: (value) {
              if (!_hasBatchInput) return null;
              final quantity = parseFoodNumber(value, _locale);
              return quantity == null || quantity <= 0
                  ? l10n.foodBatchQuantityInvalid
                  : null;
            },
          ),
          second: TextFormField(
            key: _batchPriceFieldKey,
            controller: _batchPriceCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            inputFormatters: const [FoodNumberInputFormatter()],
            decoration: InputDecoration(labelText: l10n.foodBatchPriceLabel),
            validator: (value) {
              if (value == null || value.trim().isEmpty) return null;
              final price = parseFoodNumber(value, _locale);
              return price == null || price < 0
                  ? l10n.foodBatchPriceInvalid
                  : null;
            },
          ),
        ),
        gap,
        TextFormField(
          controller: _batchNumberCtrl,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(labelText: l10n.foodBatchNumberLabel),
        ),
        gap,
        _ResponsivePair(
          first: TextFormField(
            controller: _batchLotCtrl,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(labelText: l10n.foodBatchLotLabel),
          ),
          second: TextFormField(
            controller: _batchManufacturerCtrl,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.foodBatchManufacturerLabel,
            ),
          ),
        ),
        gap,
        _ResponsivePair(
          first: _DatePickerField(
            label: l10n.foodBatchExpiryLabel,
            value: _batchExpiryDate,
            emptyLabel: l10n.foodDateNotSet,
            clearTooltip: l10n.foodClearDate,
            onTap: _pickExpiryDate,
            onClear: _batchExpiryDate == null
                ? null
                : () => _change(() => _batchExpiryDate = null),
          ),
          second: _DatePickerField(
            label: l10n.foodBatchPurchaseDateLabel,
            value: _batchPurchaseDate,
            emptyLabel: l10n.foodDateNotSet,
            clearTooltip: l10n.foodClearDate,
            onTap: _pickPurchaseDate,
            onClear: _batchPurchaseDate == null
                ? null
                : () => _change(() => _batchPurchaseDate = null),
          ),
        ),
        gap,
        TextFormField(
          controller: _batchNotesCtrl,
          textInputAction: TextInputAction.newline,
          minLines: 2,
          maxLines: 4,
          decoration: InputDecoration(
            labelText: l10n.foodBatchNotesLabel,
            alignLabelWithHint: true,
          ),
        ),
      ],
    );
  }

  // ─── Pickers + barcode ──────────────────────────────────────────────────

  Future<void> _pickExpiryDate() async {
    final first = DateTime(2000);
    final last = DateTime(2100);
    final picked = await showDatePicker(
      context: context,
      initialDate: _clampDate(_batchExpiryDate ?? DateTime.now(), first, last),
      firstDate: first,
      lastDate: last,
    );
    if (picked != null && mounted) _change(() => _batchExpiryDate = picked);
  }

  Future<void> _pickPurchaseDate() async {
    final first = DateTime(2000);
    final last = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _clampDate(_batchPurchaseDate ?? last, first, last),
      firstDate: first,
      lastDate: last,
    );
    if (picked != null && mounted) _change(() => _batchPurchaseDate = picked);
  }

  /// Fills only the fields the user has not typed into yet — a lookup used
  /// to overwrite a hand-typed name with the OpenFoodFacts one (or blank it).
  Future<void> _onBarcodeScanned(String barcode) async {
    _change(() => _barcodeCtrl.text = barcode);
    if (!isLookupableBarcode(barcode)) {
      _showSnackBar(l10n.foodBarcodeInvalidForLookup);
      return;
    }
    try {
      final result = await ref
          .read(foodRepositoryProvider)
          .lookupBarcode(barcode);
      if (!mounted) return;
      _change(() {
        if (_nameCtrl.text.trim().isEmpty) _nameCtrl.text = result.name;
        if (_descCtrl.text.trim().isEmpty) {
          _descCtrl.text = result.description;
        }
        if (_brandCtrl.text.trim().isEmpty) _brandCtrl.text = result.brand;
        // The label's package size ("400 g"), not the stock quantity.
        if (_packageSizeCtrl.text.trim().isEmpty) {
          _packageSizeCtrl.text = result.quantity;
        }
        final scannedImage = _scannerImageURL(result.imageURL);
        if (_imageURL.isEmpty && scannedImage != null) {
          _imageURL = scannedImage;
        }
        // Facts of the scanned product replace the old ones.
        _scannedAllergens = result.allergens;
        _scannedNutriScore = result.nutriScore;
        _scannedNutriments = result.nutrimentsPer100g;
      });
      _showSnackBar(l10n.foodBarcodeFilled);
    } on NotFoundException {
      if (mounted) _showSnackBar(l10n.foodBarcodeNotFound);
    } on ValidationException {
      if (mounted) _showSnackBar(l10n.foodBarcodeInvalidForLookup);
    } catch (_) {
      // 429 (rate limit), 502/503 (OpenFoodFacts failing or down) or offline.
      if (mounted) _showSnackBar(l10n.foodBarcodeLookupUnavailable);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  Future<void> _confirmDiscard() async {
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.foodDiscardChangesTitle),
        content: Text(l10n.foodDiscardChangesBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.foodKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.foodDiscardAction),
          ),
        ],
      ),
    );
    if (discard == true && mounted) Navigator.of(context).pop();
  }

  // ─── Submit ─────────────────────────────────────────────────────────────

  bool get _hasBatchInput {
    return _batchQtyCtrl.text.trim().isNotEmpty ||
        _batchPriceCtrl.text.trim().isNotEmpty ||
        _batchNumberCtrl.text.trim().isNotEmpty ||
        _batchLotCtrl.text.trim().isNotEmpty ||
        _batchManufacturerCtrl.text.trim().isNotEmpty ||
        _batchNotesCtrl.text.trim().isNotEmpty ||
        _batchExpiryDate != null ||
        _batchPurchaseDate != null;
  }

  /// Scrolls to (and, for batch fields, expands) the first invalid field —
  /// the sticky save bar is far from the name field on a phone.
  void _revealFirstError() {
    final keys = [
      _nameFieldKey,
      _thresholdFieldKey,
      _batchQtyFieldKey,
      _batchPriceFieldKey,
    ];
    final invalid = keys.where((key) => key.currentState?.hasError ?? false);
    if (invalid.isEmpty) return;
    final target = invalid.first;
    if (target == _batchQtyFieldKey || target == _batchPriceFieldKey) {
      setState(() => _batchExpanded = true);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final targetContext = target.currentContext;
      if (targetContext == null || !targetContext.mounted) return;
      Scrollable.ensureVisible(
        targetContext,
        alignment: 0.2,
        duration: HoomiOneUi.motionDuration(
          targetContext,
          const Duration(milliseconds: 250),
        ),
      );
    });
  }

  Future<void> _doSubmit() async {
    if (_submitting) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) {
      _revealFirstError();
      return;
    }

    setState(() => _submitting = true);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = this.l10n;
    try {
      final message = widget.isEditMode ? await _update() : await _create();
      if (!mounted || message == null) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
        );
      _dirty = false;
      context.pop();
    } catch (error) {
      if (!mounted) return;
      final fallback = widget.isEditMode
          ? l10n.foodUpdateError
          : l10n.foodCreateError;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              error is ConflictException
                  ? l10n.foodNameDuplicate
                  : error is AppException && error.message.trim().isNotEmpty
                  ? error.message
                  : fallback,
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  /// Returns the success message; throws on failure. The detail controller
  /// stores the saved copy and resyncs the other food screens.
  Future<String?> _update() async {
    await ref
        .read(foodDetailControllerProvider(widget.itemId!).notifier)
        .updateItem(
          FoodItemUpdate(
            name: _nameCtrl.text.trim(),
            description: _descCtrl.text.trim(),
            categoryId: _selectedCategoryId,
            locationId: _selectedLocationId,
            unit: _selectedUnit,
            lowStockThreshold: parseFoodWholeNumber(
              _lowStockCtrl.text,
              _locale,
            )!,
            barcode: _barcodeCtrl.text.trim(),
            notes: _notesCtrl.text.trim(),
            icon: _icon,
            imageURL: _imageURL,
            brand: _changedOrNull(_brandCtrl, _loadedBrand),
            packageSize: _changedOrNull(_packageSizeCtrl, _loadedPackageSize),
            allergens: _scannedAllergens,
            nutriScore: _scannedNutriScore,
            nutrimentsPer100g: _scannedNutriments,
          ),
        );
    return l10n.foodUpdateSuccess;
  }

  /// Returns the success message; throws on failure.
  Future<String?> _create() async {
    final quantity = parseFoodNumber(_batchQtyCtrl.text, _locale);
    final firstBatch = _hasBatchInput && quantity != null && quantity > 0
        ? FoodItemBatchCreate(
            quantity: quantity,
            expiryDate: _batchExpiryDate,
            price: parseFoodNumber(_batchPriceCtrl.text, _locale),
            batchNumber: _batchNumberCtrl.text.trim(),
            lotNumber: _batchLotCtrl.text.trim(),
            manufacturer: _batchManufacturerCtrl.text.trim(),
            purchaseDate: _batchPurchaseDate,
            notes: _batchNotesCtrl.text.trim(),
          )
        : const FoodItemBatchCreate(
            quantity: 0,
            batchNumber: '',
            lotNumber: '',
            manufacturer: '',
            notes: '',
          );

    final controller = ref.read(foodControllerProvider.notifier);
    await controller.createItem(
      FoodItemCreate(
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        categoryId: _selectedCategoryId,
        locationId: _selectedLocationId,
        unit: _selectedUnit,
        lowStockThreshold: parseFoodWholeNumber(_lowStockCtrl.text, _locale)!,
        barcode: _barcodeCtrl.text.trim(),
        notes: _notesCtrl.text.trim(),
        icon: _icon,
        imageURL: _imageURL,
        firstBatch: firstBatch,
        brand: _brandCtrl.text.trim(),
        packageSize: _packageSizeCtrl.text.trim(),
        allergens: _scannedAllergens ?? const [],
        nutriScore: _scannedNutriScore ?? '',
        nutrimentsPer100g: _scannedNutriments,
      ),
    );
    final state = ref.read(foodControllerProvider);
    if (state.createStatus == FoodMutationStatus.failure) {
      final error = state.createError;
      controller.clearCreateFeedback();
      throw error ?? StateError('create failed');
    }
    final warnings = state.lastCreatedItem?.warnings ?? const [];
    controller.clearCreateFeedback();
    return warnings.isEmpty
        ? l10n.foodCreateSuccess
        : l10n.foodCreateSuccessWithWarnings(warnings.length);
  }
}

/// The trimmed text, or null (left out: the server keeps it) when unchanged.
String? _changedOrNull(TextEditingController controller, String loaded) {
  final value = controller.text.trim();
  return value == loaded.trim() ? null : value;
}

DateTime _clampDate(DateTime value, DateTime first, DateTime last) =>
    value.isBefore(first) ? first : (value.isAfter(last) ? last : value);

/// Two fields side by side when there is room, stacked on phones and at
/// large text sizes.
class _ResponsivePair extends StatelessWidget {
  const _ResponsivePair({required this.first, required this.second});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 480 * scale) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              first,
              const SizedBox(height: HoomiSpacing.md),
              second,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: first),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(child: second),
          ],
        );
      },
    );
  }
}

/// Read-only field that opens a picker (category).
class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.semanticsLabel,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String semanticsLabel;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            suffixIcon: const Icon(Icons.expand_more),
          ),
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({
    required this.label,
    required this.value,
    required this.emptyLabel,
    required this.clearTooltip,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final DateTime? value;
  final String emptyLabel;
  final String clearTooltip;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            suffixIcon: onClear == null
                ? const Icon(Icons.calendar_month_outlined)
                : IconButton(
                    tooltip: clearTooltip,
                    onPressed: onClear,
                    icon: const Icon(Icons.close),
                  ),
          ),
          child: Text(
            value == null
                ? emptyLabel
                : DateFormat.yMMMd(locale).format(value!),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

class _ImagePreviewCard extends StatelessWidget {
  const _ImagePreviewCard({
    required this.imageURL,
    required this.nameListenable,
    required this.fallbackName,
    required this.removeTooltip,
    required this.onClear,
  });

  final String imageURL;
  final ValueListenable<TextEditingValue> nameListenable;
  final String fallbackName;
  final String removeTooltip;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
            child: ColoredBox(
              color: Colors.white,
              child: Image.network(
                imageURL,
                width: 72,
                height: 72,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const SizedBox(
                  width: 72,
                  height: 72,
                  child: Icon(Icons.image_not_supported_outlined),
                ),
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: nameListenable,
              builder: (context, value, _) => Text(
                value.text.trim().isEmpty ? fallbackName : value.text.trim(),
                style: hText(context, 15, weight: FontWeight.w700),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          HIconButton(
            icon: Icons.close_rounded,
            label: removeTooltip,
            onPressed: onClear,
          ),
        ],
      ),
    );
  }
}

class _LocationSelector extends ConsumerStatefulWidget {
  const _LocationSelector({
    required this.selectedLocationId,
    required this.onChanged,
  });

  final String? selectedLocationId;
  final ValueChanged<String?> onChanged;

  @override
  ConsumerState<_LocationSelector> createState() => _LocationSelectorState();
}

class _LocationSelectorState extends ConsumerState<_LocationSelector> {
  static const _maxStorageChips = 8;

  late Future<List<LocationSummary>> _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = ref.read(locationsRepositoryProvider).fetchLocations();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FutureBuilder<List<LocationSummary>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return InputDecorator(
            decoration: InputDecoration(labelText: l10n.location),
            child: Row(
              children: [
                const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.locationsLoading,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        }

        if (snapshot.hasError) {
          return HoomiInlineErrorBanner(
            message: l10n.locationsLoadError,
            retryLabel: l10n.locationsReloadAction,
            onRetry: () => setState(_load),
          );
        }

        final locations = snapshot.data ?? const <LocationSummary>[];
        final picker = FoodLocationPicker(
          locations: locations,
          selectedLocationId: widget.selectedLocationId,
          onSelected: widget.onChanged,
        );
        // Design "storage chips": quick picks when the household has only a
        // few places; the searchable picker stays for everything else.
        if (locations.isEmpty || locations.length > _maxStorageChips) {
          return picker;
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final location in locations)
                  HChip(
                    label: location.name,
                    icon: Icons.kitchen_rounded,
                    selected: location.id == widget.selectedLocationId,
                    onTap: () => widget.onChanged(
                      location.id == widget.selectedLocationId
                          ? null
                          : location.id,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            picker,
          ],
        );
      },
    );
  }
}

/// Sticky save bar. Unlike the shared HoomiOneUiSubmitBar it never squeezes
/// its labels: on narrow or large-text layouts it shows the save button
/// alone at full width (Back/Cancel stays in the app bar and system back).
class _FoodFormSubmitBar extends StatelessWidget {
  const _FoodFormSubmitBar({
    required this.isSubmitting,
    required this.submitLabel,
    required this.cancelLabel,
    required this.onCancel,
    required this.onSubmit,
  });

  final bool isSubmitting;
  final String submitLabel;
  final String cancelLabel;
  final VoidCallback onCancel;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);

    // Form pattern: full-width primary Save; a glass Cancel beside it.
    final submit = HButton(
      full: true,
      icon: Icons.check_rounded,
      label: submitLabel,
      loading: isSubmitting,
      onPressed: onSubmit,
    );
    final cancel = HButton.glass(
      label: cancelLabel,
      onPressed: isSubmitting ? null : onCancel,
    );

    return HoomiOneUiBottomActionBar(
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 300 * scale) {
            return SizedBox(width: double.infinity, child: submit);
          }
          if (constraints.maxWidth >= 720) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(child: cancel),
                const SizedBox(width: HoomiSpacing.md),
                SizedBox(width: 240, child: submit),
              ],
            );
          }
          return Row(
            children: [
              Flexible(child: cancel),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(flex: 2, child: submit),
            ],
          );
        },
      ),
    );
  }
}

/// Form top bar (`TopBar left="close"`, `hoomi-screens1.jsx:134`): close,
/// centred title, small primary Save. Close pops through the form's
/// [PopScope], so unsaved changes still ask first.
///
/// Not [GlassTopBar]: on desktop that one adds the shell's search, bell and
/// Add, which don't belong on a form.
class _FormTopBar extends StatelessWidget implements PreferredSizeWidget {
  const _FormTopBar({required this.title, required this.desk, this.action});

  final String title;
  final Widget? action;

  /// ≥ 900 px: the desktop paddings (22 + 44 + 14 = 80; phone 10 + 44 + 10).
  final bool desk;

  @override
  Size get preferredSize => Size.fromHeight(desk ? 80 : 64);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        desk ? 32 : 16,
        mq.padding.top + (desk ? 22 : 10),
        desk ? 32 : 16,
        desk ? 14 : 10,
      ),
      child: Row(
        children: [
          HIconButton(
            icon: Icons.close_rounded,
            label: l10n.commonClose,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: desk ? TextAlign.start : TextAlign.center,
                style: hText(
                  context,
                  desk ? 22 : 16,
                  weight: desk ? FontWeight.w800 : FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Keeps the title centred when there is no action.
          action ?? const SizedBox(width: 44),
        ],
      ),
    );
  }
}

/// Small primary Save; an accent check icon on narrow / large-text bars so
/// the title keeps its room.
class _TopSave extends StatelessWidget {
  const _TopSave({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    if (MediaQuery.sizeOf(context).width / scale < 400) {
      return HIconButton(
        icon: Icons.check_rounded,
        label: label,
        accent: true,
        onPressed: onPressed,
      );
    }
    // The small pill is 40; stretch it to the 44 px tap-target floor.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: HButton(small: true, label: label, onPressed: onPressed),
    );
  }
}
