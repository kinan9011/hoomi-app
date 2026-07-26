import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_unit_dropdown.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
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

class FoodItemCreateScreen extends ConsumerStatefulWidget {
  const FoodItemCreateScreen({super.key, this.itemId,
    this.showAppBar = true,});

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

  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _barcodeCtrl;
  late final TextEditingController _notesCtrl;
  late final TextEditingController _lowStockCtrl;

  late final TextEditingController _batchQtyCtrl;
  late final TextEditingController _batchPriceCtrl;
  late final TextEditingController _batchNumberCtrl;
  late final TextEditingController _batchLotCtrl;
  late final TextEditingController _batchManufacturerCtrl;
  late final TextEditingController _batchNotesCtrl;

  PantryUnit _selectedUnit = PantryUnit.piece;
  int _lowStockThreshold = 0;
  String? _selectedCategoryId;
  String? _selectedLocationId;
  String _icon = '';
  String _imageURL = '';
  DateTime? _batchExpiryDate;
  DateTime? _batchPurchaseDate;
  bool _batchExpanded = false;
  bool _didHydrateEditForm = false;
  bool _isEditSubmitting = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _descCtrl = TextEditingController();
    _barcodeCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
    _lowStockCtrl = TextEditingController(text: '0');
    _batchQtyCtrl = TextEditingController();
    _batchPriceCtrl = TextEditingController();
    _batchNumberCtrl = TextEditingController();
    _batchLotCtrl = TextEditingController();
    _batchManufacturerCtrl = TextEditingController();
    _batchNotesCtrl = TextEditingController();

    if (!widget.isEditMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefillFromScanner());
    }
  }

  void _prefillFromScanner() {
    if (!mounted) return;
    final params = GoRouterState.of(context).uri.queryParameters;
    if (params.isEmpty) return;

    _nameCtrl.text = params['name'] ?? _nameCtrl.text;
    _barcodeCtrl.text = params['barcode'] ?? _barcodeCtrl.text;
    _descCtrl.text = params['description'] ?? _descCtrl.text;

    final imageURLParam = params['imageUrl'];
    if (imageURLParam != null && _isAllowedScannerImageHost(imageURLParam)) {
      setState(() => _imageURL = imageURLParam);
    }

    if ((params['barcode'] != null || params['name'] != null) &&
        _batchQtyCtrl.text.isEmpty) {
      _batchQtyCtrl.text = '1';
    }
  }

  bool _isAllowedScannerImageHost(String url) {
    const allowed = [
      'world.openfoodfacts.org',
      'images.openfoodfacts.org',
      'static.openfoodfacts.org',
      'fr.openfoodfacts.org',
    ];
    try {
      final parsed = Uri.parse(url);
      if (parsed.scheme != 'https') return false;
      return allowed.any(
            (host) => parsed.host == host || parsed.host.endsWith('.$host'),
      );
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _barcodeCtrl.dispose();
    _notesCtrl.dispose();
    _lowStockCtrl.dispose();
    _batchQtyCtrl.dispose();
    _batchPriceCtrl.dispose();
    _batchNumberCtrl.dispose();
    _batchLotCtrl.dispose();
    _batchManufacturerCtrl.dispose();
    _batchNotesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final categories = ref.watch(foodCategoriesControllerProvider).categories;
    final createSubmitting = ref.watch(
      foodControllerProvider.select(
            (state) => state.createStatus == FoodMutationStatus.submitting,
      ),
    );

    if (widget.isEditMode) {
      final detail = ref
          .watch(foodDetailControllerProvider(widget.itemId!))
          .detail;
      if (detail != null && !_didHydrateEditForm) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || _didHydrateEditForm) return;
          _didHydrateEditForm = true;
          setState(() {
            _nameCtrl.text = detail.name;
            _descCtrl.text = detail.description;
            _barcodeCtrl.text = detail.barcode;
            _notesCtrl.text = detail.notes;
            _selectedUnit = detail.unit;
            _selectedCategoryId = detail.category?.id;
            _selectedLocationId = detail.location?.id;
            _lowStockThreshold = detail.lowStockThreshold;
            _lowStockCtrl.text = '${detail.lowStockThreshold}';
            _icon = detail.icon;
            _imageURL = detail.imageURL;
          });
        });
      }
    }

    final categoryName = _selectedCategoryId == null
        ? l10n.foodCategoryNone
        : categories
        .where((category) => category.id == _selectedCategoryId)
        .firstOrNull
        ?.name ??
        l10n.foodCategoryNone;
    final isSubmitting = widget.isEditMode
        ? _isEditSubmitting
        : createSubmitting;

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context, widget.isEditMode, l10n) : null,
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= _wideLayoutBreakpoint;
              final pagePadding = isWide ? HoomiSpacing.lg : HoomiSpacing.md;

              return Scrollbar(
                controller: _scrollController,
                thumbVisibility: isWide,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(
                    pagePadding,
                    HoomiSpacing.md,
                    pagePadding,
                    HoomiSpacing.xl2,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: _contentMaxWidth,
                      ),
                      child: isWide
                          ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 6,
                            child: Column(
                              children: [
                                _buildProductSection(context, l10n),
                                const SizedBox(height: HoomiSpacing.md),
                                _buildNotesSection(context, l10n),
                              ],
                            ),
                          ),
                          const SizedBox(width: HoomiSpacing.lg),
                          Expanded(
                            flex: 5,
                            child: Column(
                              children: [
                                _buildStorageSection(
                                  context,
                                  l10n,
                                  categoryName,
                                ),
                                if (!widget.isEditMode) ...[
                                  const SizedBox(
                                    height: HoomiSpacing.md,
                                  ),
                                  _buildBatchSection(context, l10n),
                                ],
                              ],
                            ),
                          ),
                        ],
                      )
                          : Column(
                        children: [
                          _buildProductSection(context, l10n),
                          const SizedBox(height: HoomiSpacing.md),
                          _buildStorageSection(
                            context,
                            l10n,
                            categoryName,
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          _buildNotesSection(context, l10n),
                          if (!widget.isEditMode) ...[
                            const SizedBox(height: HoomiSpacing.md),
                            _buildBatchSection(context, l10n),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: _SubmitBar(
        isSubmitting: isSubmitting,
        submitLabel: widget.isEditMode
            ? l10n.foodSaveChanges
            : l10n.foodCreateCta,
        cancelLabel: l10n.cancel,
        onCancel: isSubmitting ? null : () => context.pop(),
        onSubmit: isSubmitting ? null : _doSubmit,
        colorScheme: theme.colorScheme,
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isEditMode, AppLocalizations l10n) {
    return AppBar(leading: const BackButton(),
      title: Text(
        isEditMode ? l10n.foodEditTitle : l10n.foodCreateTitle,
      ),
    );
  }

  Widget _buildProductSection(
      BuildContext context,
      AppLocalizations l10n,
      ) {
    return _FormSection(
      title: l10n.foodCreateProductSectionTitle,
      description: l10n.foodCreateProductSectionBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _imageURL.isEmpty
                ? const SizedBox.shrink()
                : Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: _ImagePreviewCard(
                imageURL: _imageURL,
                nameListenable: _nameCtrl,
                fallbackName: l10n.foodScannedProduct,
                removeTooltip: l10n.foodImageRemoveTooltip,
                onClear: () => setState(() => _imageURL = ''),
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FoodIconPicker(
                value: _icon,
                onChanged: (value) => setState(() => _icon = value),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: TextFormField(
                  controller: _nameCtrl,
                  textInputAction: TextInputAction.next,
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
          TextFormField(
            controller: _descCtrl,
            textInputAction: TextInputAction.newline,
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

  Widget _buildStorageSection(
      BuildContext context,
      AppLocalizations l10n,
      String categoryName,
      ) {
    return _FormSection(
      title: l10n.foodCreateStorageSectionTitle,
      description: l10n.foodCreateStorageSectionBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            label: l10n.foodSelectCategory,
            button: true,
            child: InkWell(
              onTap: _showCategoryPicker,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.category,
                  suffixIcon: const Icon(Icons.expand_more),
                ),
                child: Text(
                  categoryName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          _LocationSelector(
            selectedLocationId: _selectedLocationId,
            onChanged: (id) => setState(() => _selectedLocationId = id),
          ),
          const SizedBox(height: HoomiSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final useRow = constraints.maxWidth >= 520;
              final unitField = PantryUnitDropdown(
                value: _selectedUnit,
                onChanged: (value) => setState(
                      () => _selectedUnit = value ?? _selectedUnit,
                ),
                decoration: InputDecoration(labelText: l10n.foodUnitLabel),
              );
              final thresholdField = TextFormField(
                controller: _lowStockCtrl,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l10n.foodLowStockThresholdLabel,
                ),
                validator: (value) {
                  final parsed = int.tryParse(value?.trim() ?? '');
                  return parsed == null || parsed < 0
                      ? l10n.foodLowStockThresholdInvalid
                      : null;
                },
                onChanged: (value) {
                  _lowStockThreshold = int.tryParse(value) ?? 0;
                },
              );

              if (!useRow) {
                return Column(
                  children: [
                    unitField,
                    const SizedBox(height: HoomiSpacing.md),
                    thresholdField,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: unitField),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(child: thresholdField),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection(
      BuildContext context,
      AppLocalizations l10n,
      ) {
    return _FormSection(
      title: l10n.foodCreateNotesSectionTitle,
      description: l10n.foodCreateNotesSectionBody,
      child: TextFormField(
        controller: _notesCtrl,
        textInputAction: TextInputAction.newline,
        minLines: 3,
        maxLines: 6,
        decoration: InputDecoration(
          labelText: l10n.foodNotesLabel,
          alignLabelWithHint: true,
        ),
      ),
    );
  }

  Widget _buildBatchSection(
      BuildContext context,
      AppLocalizations l10n,
      ) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: ExpansionTile(
        initiallyExpanded: _batchExpanded,
        maintainState: true,
        tilePadding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        title: Text(
          l10n.foodCreateBatchSection,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(l10n.foodCreateBatchSectionBody),
        onExpansionChanged: (value) => setState(() => _batchExpanded = value),
        children: [_buildBatchFields(context, l10n)],
      ),
    );
  }

  Widget _buildBatchFields(BuildContext context, AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final useRow = constraints.maxWidth >= 520;
            final quantityField = TextFormField(
              controller: _batchQtyCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.next,
              inputFormatters: [_decimalInputFormatter],
              decoration: InputDecoration(
                labelText: l10n.foodBatchQuantityLabel,
              ),
              validator: (value) {
                if (!_hasBatchInput) return null;
                final quantity = _parseDecimal(value);
                return quantity == null || quantity <= 0
                    ? l10n.foodBatchQuantityInvalid
                    : null;
              },
            );
            final priceField = TextFormField(
              controller: _batchPriceCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.next,
              inputFormatters: [_decimalInputFormatter],
              decoration: InputDecoration(labelText: l10n.foodBatchPriceLabel),
              validator: (value) {
                if (value == null || value.trim().isEmpty) return null;
                final price = _parseDecimal(value);
                return price == null || price < 0
                    ? l10n.foodBatchPriceInvalid
                    : null;
              },
            );

            if (!useRow) {
              return Column(
                children: [
                  quantityField,
                  const SizedBox(height: HoomiSpacing.md),
                  priceField,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: quantityField),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(child: priceField),
              ],
            );
          },
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          controller: _batchNumberCtrl,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(labelText: l10n.foodBatchNumberLabel),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          controller: _batchLotCtrl,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(labelText: l10n.foodBatchLotLabel),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          controller: _batchManufacturerCtrl,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l10n.foodBatchManufacturerLabel,
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        LayoutBuilder(
          builder: (context, constraints) {
            final useRow = constraints.maxWidth >= 520;
            final expiryField = _DatePickerField(
              label: l10n.foodBatchExpiryLabel,
              value: _batchExpiryDate,
              emptyLabel: l10n.foodDateNotSet,
              clearTooltip: l10n.foodClearDate,
              locale: locale,
              onTap: _pickExpiryDate,
              onClear: _batchExpiryDate == null
                  ? null
                  : () => setState(() => _batchExpiryDate = null),
            );
            final purchaseField = _DatePickerField(
              label: l10n.foodBatchPurchaseDateLabel,
              value: _batchPurchaseDate,
              emptyLabel: l10n.foodDateNotSet,
              clearTooltip: l10n.foodClearDate,
              locale: locale,
              onTap: _pickPurchaseDate,
              onClear: _batchPurchaseDate == null
                  ? null
                  : () => setState(() => _batchPurchaseDate = null),
            );

            if (!useRow) {
              return Column(
                children: [
                  expiryField,
                  const SizedBox(height: HoomiSpacing.md),
                  purchaseField,
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: expiryField),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(child: purchaseField),
              ],
            );
          },
        ),
        const SizedBox(height: HoomiSpacing.md),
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

  Future<void> _pickExpiryDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _batchExpiryDate ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) {
      setState(() => _batchExpiryDate = picked);
    }
  }

  Future<void> _pickPurchaseDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _batchPurchaseDate ?? now,
      firstDate: DateTime(2000),
      lastDate: now,
    );
    if (picked != null && mounted) {
      setState(() => _batchPurchaseDate = picked);
    }
  }

  Future<void> _onBarcodeScanned(String barcode) async {
    _barcodeCtrl.text = barcode;
    try {
      final result = await ref
          .read(foodRepositoryProvider)
          .lookupBarcode(barcode);
      if (!mounted) return;
      _nameCtrl.text = result.name;
      _descCtrl.text = result.description;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.foodBarcodeFilled)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.foodBarcodeManualEntry),
            duration: const Duration(seconds: 2),
          ),
        );
    }
  }

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  Future<void> _showCategoryPicker() async {
    final isWide = MediaQuery.sizeOf(context).width >= 720;
    if (isWide) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => Dialog(
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            width: 560,
            height: 620,
            child: FoodCategoryPickerSheet(
              selectedCategoryId: _selectedCategoryId,
              showDragHandle: false,
              onSelected: (id) => setState(() => _selectedCategoryId = id),
            ),
          ),
        ),
      );
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.78,
        child: FoodCategoryPickerSheet(
          selectedCategoryId: _selectedCategoryId,
          onSelected: (id) => setState(() => _selectedCategoryId = id),
        ),
      ),
    );
  }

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

  num? _parseDecimal(String? raw) {
    final normalized = raw?.trim().replaceAll(',', '.');
    if (normalized == null || normalized.isEmpty) return null;
    return num.tryParse(normalized);
  }

  Future<void> _doSubmit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);

    if (widget.isEditMode) {
      setState(() => _isEditSubmitting = true);
      try {
        final update = FoodItemUpdate(
          name: _nameCtrl.text.trim(),
          description: _descCtrl.text.trim(),
          categoryId: _selectedCategoryId,
          locationId: _selectedLocationId,
          unit: _selectedUnit,
          lowStockThreshold: _lowStockThreshold,
          barcode: _barcodeCtrl.text.trim(),
          notes: _notesCtrl.text.trim(),
          icon: _icon,
          imageURL: _imageURL,
        );
        await ref
            .read(foodRepositoryProvider)
            .updateFoodItem(widget.itemId!, update);
        if (!mounted) return;

        ref.invalidate(foodDetailControllerProvider(widget.itemId!));
        ref.invalidate(foodControllerProvider);
        messenger
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.foodUpdateSuccess)));
        context.pop();
      } catch (error) {
        if (!mounted) return;
        setState(() => _isEditSubmitting = false);
        final message = error is AppException
            ? error.message
            : l10n.foodUpdateError;
        messenger
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(message),
              behavior: SnackBarBehavior.floating,
            ),
          );
      }
      return;
    }

    final quantity = _parseDecimal(_batchQtyCtrl.text);
    final firstBatch = _hasBatchInput && quantity != null && quantity > 0
        ? FoodItemBatchCreate(
      quantity: quantity,
      expiryDate: _batchExpiryDate,
      price: _parseDecimal(_batchPriceCtrl.text),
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

    final request = FoodItemCreate(
      name: _nameCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      categoryId: _selectedCategoryId,
      locationId: _selectedLocationId,
      unit: _selectedUnit,
      lowStockThreshold: _lowStockThreshold,
      barcode: _barcodeCtrl.text.trim(),
      notes: _notesCtrl.text.trim(),
      icon: _icon,
      imageURL: _imageURL,
      firstBatch: firstBatch,
    );

    await ref.read(foodControllerProvider.notifier).createItem(request);
    if (!mounted) return;

    final stateAfterCreate = ref.read(foodControllerProvider);
    if (stateAfterCreate.createStatus == FoodMutationStatus.failure) {
      final error = stateAfterCreate.createError;
      final message = error is AppException
          ? error.message
          : l10n.foodCreateError;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(message),
            behavior: SnackBarBehavior.floating,
          ),
        );
      return;
    }

    final warnings = stateAfterCreate.lastCreatedItem?.warnings ?? const [];
    await ref.read(foodControllerProvider.notifier).refresh();
    if (!mounted) return;
    ref.read(foodControllerProvider.notifier).clearCreateFeedback();

    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            warnings.isEmpty
                ? l10n.foodCreateSuccess
                : l10n.foodCreateSuccessWithWarnings(warnings.length),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    context.pop();
  }
}

final _decimalInputFormatter = FilteringTextInputFormatter.allow(
  RegExp(r'[0-9,.]'),
);

class _FormSection extends StatelessWidget {
  const _FormSection({
    required this.title,
    required this.description,
    required this.child,
  });

  final String title;
  final String description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              description,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            child,
          ],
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
    required this.locale,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final DateTime? value;
  final String emptyLabel;
  final String clearTooltip;
  final String locale;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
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
            value == null ? emptyLabel : DateFormat.yMMMd(locale).format(value!),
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
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
            child: ColoredBox(
              color: colorScheme.surface,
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
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          IconButton(
            tooltip: removeTooltip,
            icon: const Icon(Icons.close),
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
  late Future<List<LocationSummary>> _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = ref.read(locationsRepositoryProvider).fetchLocations();
  }

  void _retry() {
    setState(_load);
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
                Expanded(child: Text(l10n.locationsLoading)),
              ],
            ),
          );
        }

        if (snapshot.hasError) {
          return _InlineLoadError(
            message: l10n.locationsLoadError,
            retryLabel: l10n.locationsReloadAction,
            onRetry: _retry,
          );
        }

        return FoodLocationPicker(
          locations: snapshot.data ?? const <LocationSummary>[],
          selectedLocationId: widget.selectedLocationId,
          onSelected: widget.onChanged,
        );
      },
    );
  }
}

class _InlineLoadError extends StatelessWidget {
  const _InlineLoadError({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: colorScheme.onErrorContainer),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: colorScheme.onErrorContainer),
            ),
          ),
          TextButton(onPressed: onRetry, child: Text(retryLabel)),
        ],
      ),
    );
  }
}

class _SubmitBar extends StatelessWidget {
  const _SubmitBar({
    required this.isSubmitting,
    required this.submitLabel,
    required this.cancelLabel,
    required this.onCancel,
    required this.onSubmit,
    required this.colorScheme,
  });

  final bool isSubmitting;
  final String submitLabel;
  final String cancelLabel;
  final VoidCallback? onCancel;
  final VoidCallback? onSubmit;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 720;
                  final cancelButton = OutlinedButton(
                    onPressed: onCancel,
                    child: Text(cancelLabel),
                  );
                  final submitButton = FilledButton(
                    onPressed: onSubmit,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      child: isSubmitting
                          ? SizedBox.square(
                        key: const ValueKey('progress'),
                        dimension: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.onPrimary,
                        ),
                      )
                          : Text(
                        submitLabel,
                        key: const ValueKey('label'),
                      ),
                    ),
                  );

                  if (isWide) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(width: 160, child: cancelButton),
                        const SizedBox(width: HoomiSpacing.md),
                        SizedBox(width: 240, child: submitButton),
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: cancelButton),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(flex: 2, child: submitButton),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      );
  }
}