import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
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
  const FoodItemCreateScreen({super.key, this.itemId});

  final String? itemId;

  bool get isEditMode => itemId != null;

  @override
  ConsumerState<FoodItemCreateScreen> createState() =>
      _FoodItemCreateScreenState();
}

class _FoodItemCreateScreenState extends ConsumerState<FoodItemCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _barcodeCtrl;
  late final TextEditingController _notesCtrl;

  // Batch fields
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

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _descCtrl = TextEditingController();
    _barcodeCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
    _batchQtyCtrl = TextEditingController();
    _batchPriceCtrl = TextEditingController();
    _batchNumberCtrl = TextEditingController();
    _batchLotCtrl = TextEditingController();
    _batchManufacturerCtrl = TextEditingController();
    _batchNotesCtrl = TextEditingController();

    if (widget.isEditMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final detail =
            ref.read(foodDetailControllerProvider(widget.itemId!)).detail;
        if (detail != null && mounted) {
          setState(() {
            _nameCtrl.text = detail.name;
            _descCtrl.text = detail.description;
            _barcodeCtrl.text = detail.barcode;
            _notesCtrl.text = detail.notes;
            _selectedUnit = detail.unit;
            _selectedCategoryId = detail.category?.id;
            _lowStockThreshold = detail.lowStockThreshold;
            _icon = detail.icon;
            _imageURL = detail.imageURL;
          });
        }
      });
    } else {
      // Prefill from scanner query params (matches Vue create.vue onMounted).
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final params = GoRouterState.of(context).uri.queryParameters;
        if (params.isEmpty) return;
        final updates = <String, String>{
          if (params['name'] != null) 'name': params['name']!,
          if (params['barcode'] != null) 'barcode': params['barcode']!,
          if (params['description'] != null) 'description': params['description']!,
        };
        if (updates.containsKey('name')) _nameCtrl.text = updates['name']!;
        if (updates.containsKey('barcode')) _barcodeCtrl.text = updates['barcode']!;
        if (updates.containsKey('description')) _descCtrl.text = updates['description']!;

        final imageURLParam = params['imageUrl'];
        if (imageURLParam != null && _isAllowedScannerImageHost(imageURLParam)) {
          setState(() => _imageURL = imageURLParam);
        }

        // Vue parity: if a scanner prefilled name/barcode, seed first batch qty=1.
        if (params['barcode'] != null || params['name'] != null) {
          if (_batchQtyCtrl.text.isEmpty) {
            _batchQtyCtrl.text = '1';
          }
        }
      });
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
        (h) => parsed.host == h || parsed.host.endsWith('.$h'),
      );
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _barcodeCtrl.dispose();
    _notesCtrl.dispose();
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

    // Category name lookup for display
    final categoryName = _selectedCategoryId == null
        ? 'None'
        : (ref
                .watch(foodCategoriesControllerProvider)
                .categories
                .where((c) => c.id == _selectedCategoryId)
                .firstOrNull
                ?.name ??
            'None');

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditMode ? 'Edit Item' : l10n.foodCreateTitle),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_imageURL.isNotEmpty) ...[
                _ImagePreviewCard(
                  imageURL: _imageURL,
                  name: _nameCtrl.text,
                  onClear: () => setState(() => _imageURL = ''),
                ),
                const SizedBox(height: HoomiSpacing.md),
              ],
              FoodBarcodeField(
                controller: _barcodeCtrl,
                onScanned: _onBarcodeScanned,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FoodIconPicker(
                    value: _icon,
                    onChanged: (v) => setState(() => _icon = v),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: TextFormField(
                      controller: _nameCtrl,
                      decoration:
                          InputDecoration(labelText: l10n.foodNameLabel),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Name is required'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _descCtrl,
                decoration:
                    InputDecoration(labelText: l10n.foodDescriptionLabel),
                maxLines: 2,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Semantics(
                label: l10n.semanticsSelectTag,
                button: true,
                child: InkWell(
                  onTap: _showCategoryPicker,
                  child: InputDecorator(
                    decoration: const InputDecoration(labelText: 'Category'),
                    child: Text(
                      categoryName,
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
              DropdownButtonFormField<PantryUnit>(
                value: _selectedUnit,
                items: PantryUnit.values
                    .map(
                      (u) => DropdownMenuItem(
                        value: u,
                        child: Text(u.name),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _selectedUnit = v!),
                decoration: InputDecoration(labelText: l10n.foodUnitLabel),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                key: ValueKey(_lowStockThreshold),
                initialValue: '$_lowStockThreshold',
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.foodLowStockThresholdLabel,
                ),
                onChanged: (v) =>
                    _lowStockThreshold = int.tryParse(v) ?? 0,
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _notesCtrl,
                decoration: InputDecoration(labelText: l10n.foodNotesLabel),
                maxLines: 3,
              ),
              if (!widget.isEditMode) ...[
                const SizedBox(height: HoomiSpacing.lg),
                ExpansionTile(
                  title: Text(l10n.foodCreateBatchSection),
                  initiallyExpanded: _batchExpanded,
                  onExpansionChanged: (v) =>
                      setState(() => _batchExpanded = v),
                  children: [_buildBatchFields(context, l10n)],
                ),
              ],
              const SizedBox(height: HoomiSpacing.xl2),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: SizedBox(
          height: 64,
          child: _buildSubmitButton(l10n),
        ),
      ),
    );
  }

  Widget _buildBatchFields(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _batchQtyCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Quantity'),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _batchPriceCtrl,
            keyboardType: TextInputType.number,
            decoration:
                InputDecoration(labelText: l10n.foodBatchPriceLabel),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _batchNumberCtrl,
            decoration:
                InputDecoration(labelText: l10n.foodBatchNumberLabel),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _batchLotCtrl,
            decoration: InputDecoration(labelText: l10n.foodBatchLotLabel),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _batchManufacturerCtrl,
            decoration:
                InputDecoration(labelText: l10n.foodBatchManufacturerLabel),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _batchNotesCtrl,
            decoration:
                InputDecoration(labelText: l10n.foodBatchNotesLabel),
            maxLines: 2,
          ),
          const SizedBox(height: HoomiSpacing.md),
          ListTile(
            title: Text(l10n.foodBatchExpiryLabel),
            subtitle: Text(
              _batchExpiryDate == null
                  ? 'Not set'
                  : DateFormat('MMM d, y').format(_batchExpiryDate!),
            ),
            trailing: const Icon(Icons.calendar_month_outlined),
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2100),
              );
              if (d != null) setState(() => _batchExpiryDate = d);
            },
          ),
          ListTile(
            title: Text(l10n.foodBatchPurchaseDateLabel),
            subtitle: Text(
              _batchPurchaseDate == null
                  ? 'Not set'
                  : DateFormat('MMM d, y').format(_batchPurchaseDate!),
            ),
            trailing: const Icon(Icons.calendar_month_outlined),
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime.now(),
              );
              if (d != null) setState(() => _batchPurchaseDate = d);
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
        ],
      ),
    );
  }

  Future<void> _onBarcodeScanned(String barcode) async {
    _barcodeCtrl.text = barcode;
    try {
      final result =
          await ref.read(foodRepositoryProvider).lookupBarcode(barcode);
      if (!mounted) return;
      _nameCtrl.text = result.name;
      _descCtrl.text = result.description;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.foodBarcodeFilled)),
        );
    } catch (_) {
      // Auto-fill failed — barcode is already set; show a non-blocking hint
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(
            content: Text(AppLocalizations.of(context)!.foodBarcodeManualEntry),
            duration: const Duration(seconds: 2),
          ));
      }
    }
  }

  void _showCategoryPicker() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => FoodCategoryPickerSheet(
        selectedCategoryId: _selectedCategoryId,
        onSelected: (id) => setState(() => _selectedCategoryId = id),
      ),
    );
  }

  Widget _buildSubmitButton(AppLocalizations l10n) {
    if (widget.isEditMode) {
      return StatefulBuilder(
        builder: (context, setInner) {
          return FilledButton(
            onPressed: _isEditSubmitting ? null : _doSubmit,
            child: _isEditSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save Changes'),
          );
        },
      );
    }
    return Consumer(
      builder: (context, ref, _) {
        final isSubmitting = ref.watch(
          foodControllerProvider.select(
            (s) => s.createStatus == FoodMutationStatus.submitting,
          ),
        );
        return FilledButton(
          onPressed: isSubmitting ? null : _doSubmit,
          child: isSubmitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.foodCreateCta),
        );
      },
    );
  }

  bool _isEditSubmitting = false;

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;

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
        context.pop();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(const SnackBar(content: Text('Item updated')));
      } catch (error) {
        if (!mounted) return;
        setState(() => _isEditSubmitting = false);
        final msg = error is AppException ? error.message : l10n.foodCreateError;
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(msg),
              behavior: SnackBarBehavior.floating,
            ),
          );
      }
      return;
    }

    // GAP-03: ALWAYS construct firstBatch — never null — use safe defaults when skipped
    final firstBatch =
        _batchExpanded && _batchQtyCtrl.text.isNotEmpty
            ? FoodItemBatchCreate(
                quantity: num.tryParse(_batchQtyCtrl.text) ?? 0,
                expiryDate: _batchExpiryDate,
                price: num.tryParse(_batchPriceCtrl.text),
                batchNumber: _batchNumberCtrl.text,
                lotNumber: _batchLotCtrl.text,
                manufacturer: _batchManufacturerCtrl.text,
                purchaseDate: _batchPurchaseDate,
                notes: _batchNotesCtrl.text,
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

    final state = ref.read(foodControllerProvider);
    if (state.createStatus == FoodMutationStatus.failure) {
      final err = state.createError;
      final msg = err is AppException ? err.message : l10n.foodCreateError;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(msg),
            behavior: SnackBarBehavior.floating,
          ),
        );
      return;
    }

    // PITFALL-04: refresh list so new item appears
    await ref.read(foodControllerProvider.notifier).refresh();
    if (!mounted) return;
    final warnings = state.lastCreatedItem?.warnings ?? const [];
    ref.read(foodControllerProvider.notifier).clearCreateFeedback();
    if (!mounted) return;
    context.pop();
    ScaffoldMessenger.of(context)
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
  }
}

class _ImagePreviewCard extends StatelessWidget {
  const _ImagePreviewCard({
    required this.imageURL,
    required this.name,
    required this.onClear,
  });

  final String imageURL;
  final String name;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
            child: Container(
              color: Colors.white,
              child: Image.network(
                imageURL,
                width: 64,
                height: 64,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const SizedBox(
                  width: 64,
                  height: 64,
                  child: Icon(Icons.image_not_supported_outlined),
                ),
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Text(
              name.isEmpty ? 'Scanned product' : name,
              style: Theme.of(context).textTheme.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            tooltip: 'Remove image',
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
    _future = ref.read(locationsRepositoryProvider).fetchLocations();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<LocationSummary>>(
      future: _future,
      builder: (context, snapshot) {
        final locations = snapshot.data ?? const <LocationSummary>[];
        return FoodLocationPicker(
          locations: locations,
          selectedLocationId: widget.selectedLocationId,
          onSelected: widget.onChanged,
        );
      },
    );
  }
}
