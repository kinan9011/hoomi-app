// Stock quantity, expiry, and price are derived from server-side batches.
// Create can open with a first batch (`firstBatch`); edits change item
// metadata only. Stock changes happen on the detail screen.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_unit_dropdown.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/core/widgets/one_ui.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../../food/ui/widgets/food_location_picker.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../data/supplies_categories_controller.dart';
import '../data/supplies_controller.dart';
import '../data/supplies_detail_controller.dart';
import '../models/supplies_models.dart';
import 'widgets/supplies_category_picker_sheet.dart';
import 'widgets/supply_icon_picker.dart';

/// Create (no id) or edit (id) a supply. The edit route passes the item as
/// `extra`, which is gone after a reload or deep link, so the item is then
/// loaded by [itemId] instead of opening an empty create form.
class SupplyItemCreateScreen extends ConsumerWidget {
  const SupplyItemCreateScreen({
    super.key,
    this.itemId,
    this.initial,
    this.showAppBar = true,
  });

  final String? itemId;
  final SupplyItemOut? initial;
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = itemId;
    if (initial != null || id == null) {
      return _SupplyItemForm(initial: initial, showAppBar: showAppBar);
    }

    final provider = suppliesDetailControllerProvider(id);
    final state = ref.watch(provider);
    final detail = state.detail;
    if (detail != null) {
      return _SupplyItemForm(
        key: ValueKey<String>(id),
        initial: detail,
        showAppBar: showAppBar,
      );
    }

    final l10n = AppLocalizations.of(context)!;
    final failed =
        state.status == SuppliesDetailStatus.failure ||
        state.status == SuppliesDetailStatus.notFound;
    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              leading: const BackButton(),
              title: Text(l10n.pantrySuppliesEditItemTitle),
            )
          : null,
      body: SafeArea(
        top: !showAppBar,
        child: failed
            ? ErrorView(
                message: state.status == SuppliesDetailStatus.notFound
                    ? l10n.pantrySuppliesDetailNotFound
                    : l10n.pantrySuppliesDetailError,
                retryLabel: l10n.retry,
                onRetry: ref.read(provider.notifier).retry,
              )
            : LoadingView(
                message: l10n.pantrySuppliesDetailLoading,
                semanticsLabel: l10n.pantrySuppliesDetailLoading,
              ),
      ),
    );
  }
}

class _SupplyItemForm extends ConsumerStatefulWidget {
  const _SupplyItemForm({
    super.key,
    required this.initial,
    required this.showAppBar,
  });

  final SupplyItemOut? initial;
  final bool showAppBar;

  bool get isEditMode => initial != null;

  @override
  ConsumerState<_SupplyItemForm> createState() => _SupplyItemFormState();
}

class _SupplyItemFormState extends ConsumerState<_SupplyItemForm> {
  static const double _contentMaxWidth = 1120;
  static const double _wideLayoutBreakpoint = 900;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final ScrollController _scrollController = ScrollController();

  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _notesController;
  late final TextEditingController _lowStockController;
  final TextEditingController _initialQuantityController =
      TextEditingController();

  PantryUnit _selectedUnit = PantryUnit.piece;
  String? _selectedCategoryId;
  String? _selectedLocationId;
  String _icon = '';

  /// Form contents when opened (or last saved); leaving with anything else
  /// asks first.
  late String _pristine;
  bool _dirty = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _nameController = TextEditingController(text: initial?.name ?? '');
    _descriptionController = TextEditingController(
      text: initial?.description ?? '',
    );
    _notesController = TextEditingController(text: initial?.notes ?? '');
    _lowStockController = TextEditingController(
      text: (initial?.lowStockThreshold ?? 0).toString(),
    );
    _selectedUnit = initial?.unit ?? PantryUnit.piece;
    // The API returns the category object only (no `categoryId`); reading
    // the missing field made every edit clear the category.
    _selectedCategoryId = initial?.category?.id ?? initial?.categoryId;
    _selectedLocationId = initial?.location?.id;
    _icon = initial?.icon ?? '';
    _pristine = _snapshot();
    for (final controller in _textControllers) {
      controller.addListener(_updateDirty);
    }
  }

  List<TextEditingController> get _textControllers => [
    _nameController,
    _descriptionController,
    _notesController,
    _lowStockController,
    _initialQuantityController,
  ];

  String _snapshot() => [
    for (final controller in _textControllers) controller.text,
    _selectedUnit.name,
    _selectedCategoryId,
    _selectedLocationId,
    _icon,
  ].join('\u0000');

  void _updateDirty() {
    final dirty = _snapshot() != _pristine;
    if (dirty != _dirty && mounted) setState(() => _dirty = dirty);
  }

  void _change(VoidCallback update) {
    setState(update);
    _updateDirty();
  }

  Future<void> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context)!;
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.pantrySuppliesDiscardChangesTitle),
        content: Text(l10n.pantrySuppliesDiscardChangesBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.pantrySuppliesKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.pantrySuppliesDiscardAction),
          ),
        ],
      ),
    );
    if (discard == true && mounted) {
      setState(() => _dirty = false);
      context.pop();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    _lowStockController.dispose();
    _initialQuantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final categories = ref.watch(
      suppliesCategoriesControllerProvider.select((state) => state.categories),
    );
    final isSubmitting = ref.watch(
      suppliesControllerProvider.select(
        (state) => state.createStatus == SuppliesMutationStatus.submitting,
      ),
    );
    final categoryName = _selectedCategoryId == null
        ? l10n.pantrySuppliesTotalCategoryNone
        : categories
                  .where((category) => category.id == _selectedCategoryId)
                  .firstOrNull
                  ?.name ??
              l10n.pantrySuppliesTotalCategoryNone;

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmDiscard());
      },
      child: Scaffold(
        appBar: widget.showAppBar ? _buildAppBar(l10n) : null,
        body: SafeArea(
          top: !widget.showAppBar,
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= _wideLayoutBreakpoint;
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
                                    children: [
                                      _buildItemSection(context, l10n),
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
                                      const SizedBox(height: HoomiSpacing.md),
                                      _buildStockInformation(context, l10n),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                _buildItemSection(context, l10n),
                                const SizedBox(height: HoomiSpacing.md),
                                _buildStorageSection(
                                  context,
                                  l10n,
                                  categoryName,
                                ),
                                const SizedBox(height: HoomiSpacing.md),
                                _buildNotesSection(context, l10n),
                                const SizedBox(height: HoomiSpacing.md),
                                _buildStockInformation(context, l10n),
                              ],
                            ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        bottomNavigationBar: HoomiOneUiSubmitBar(
          isSubmitting: isSubmitting,
          submitLabel: widget.isEditMode
              ? l10n.pantrySuppliesSaveChanges
              : l10n.pantrySuppliesCreateCta,
          cancelLabel: l10n.cancel,
          onCancel: isSubmitting
              ? null
              : () => Navigator.of(context).maybePop(),
          onSubmit: isSubmitting ? null : _submit,
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(AppLocalizations l10n) {
    return AppBar(
      leading: const BackButton(),
      title: Text(
        widget.isEditMode
            ? l10n.pantrySuppliesEditItemTitle
            : l10n.pantrySuppliesCreateTitle,
      ),
    );
  }

  Widget _buildItemSection(BuildContext context, AppLocalizations l10n) {
    return HoomiOneUiFormSection(
      focus: true,
      title: l10n.pantrySuppliesCreateItemSectionTitle,
      description: l10n.pantrySuppliesCreateItemSectionBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final stack = constraints.maxWidth < 360;
              final iconPicker = SupplyIconPicker(
                value: _icon,
                onChanged: (value) => _change(() => _icon = value),
              );
              final nameField = TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                maxLength: 80,
                decoration: InputDecoration(
                  labelText: l10n.pantrySuppliesNameLabel,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? l10n.pantrySuppliesNameRequired
                    : null,
              );

              if (stack) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: iconPicker,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    nameField,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  iconPicker,
                  const SizedBox(width: HoomiOneUi.sectionSpacing),
                  Expanded(child: nameField),
                ],
              );
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _descriptionController,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.newline,
            minLines: 2,
            maxLines: 4,
            maxLength: 240,
            decoration: InputDecoration(
              labelText: l10n.pantrySuppliesDescriptionLabel,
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
    return HoomiOneUiFormSection(
      focus: true,
      title: l10n.pantrySuppliesCreateStorageSectionTitle,
      description: l10n.pantrySuppliesCreateStorageSectionBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            label: l10n.semanticsSelectTag,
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
            onChanged: (id) => _change(() => _selectedLocationId = id),
          ),
          const SizedBox(height: HoomiSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final useRow = constraints.maxWidth >= 520;
              final unitField = PantryUnitDropdown(
                value: _selectedUnit,
                onChanged: (value) =>
                    _change(() => _selectedUnit = value ?? _selectedUnit),
                decoration: InputDecoration(
                  labelText: l10n.pantrySuppliesUnitLabel,
                ),
              );
              final thresholdField = TextFormField(
                controller: _lowStockController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l10n.pantrySuppliesLowStockThresholdLabel,
                ),
                validator: (value) {
                  final parsed = int.tryParse(value?.trim() ?? '');
                  return parsed == null || parsed < 0
                      ? l10n.pantrySuppliesLowStockThresholdInvalid
                      : null;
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
                  const SizedBox(width: HoomiOneUi.sectionSpacing),
                  Expanded(child: thresholdField),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection(BuildContext context, AppLocalizations l10n) {
    return HoomiOneUiFormSection(
      title: l10n.pantrySuppliesCreateNotesSectionTitle,
      description: l10n.pantrySuppliesCreateNotesSectionBody,
      child: TextFormField(
        controller: _notesController,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.newline,
        minLines: 3,
        maxLines: 6,
        maxLength: 500,
        decoration: InputDecoration(
          labelText: l10n.pantrySuppliesNotesLabel,
          alignLabelWithHint: true,
        ),
      ),
    );
  }

  Widget _buildStockInformation(BuildContext context, AppLocalizations l10n) {
    if (!widget.isEditMode) {
      return HoomiOneUiFormSection(
        title: l10n.pantrySuppliesCreateStockSectionTitle,
        description: l10n.pantrySuppliesInitialQuantityHelper,
        child: TextFormField(
          controller: _initialQuantityController,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          // Supplies quantities are integers on the backend.
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: l10n.pantrySuppliesInitialQuantityLabel,
          ),
        ),
      );
    }

    final colorScheme = Theme.of(context).colorScheme;
    return HoomiOneUiInteractionBlock(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              l10n.pantrySuppliesEditStockHint,
              style: HoomiOneUi.subList(
                context,
              )?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showCategoryPicker() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.78,
        ),
        child: SuppliesCategoryPickerSheet(
          selectedCategoryId: _selectedCategoryId,
          onSelected: (id) => _change(() => _selectedCategoryId = id),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(suppliesControllerProvider.notifier);
    final threshold = int.parse(_lowStockController.text.trim());
    final openingStock =
        int.tryParse(_initialQuantityController.text.trim()) ?? 0;

    final bool success;
    try {
      if (widget.isEditMode) {
        success = await controller.updateItem(
          widget.initial!.id,
          SupplyItemUpdate(
            name: _nameController.text.trim(),
            description: _descriptionController.text.trim(),
            categoryId: _selectedCategoryId,
            locationId: _selectedLocationId,
            unit: _selectedUnit,
            lowStockThreshold: threshold,
            barcode: widget.initial!.barcode,
            notes: _notesController.text.trim(),
            icon: _icon,
          ),
        );
      } else {
        success = await controller.createItem(
          SupplyItemCreate(
            name: _nameController.text.trim(),
            description: _descriptionController.text.trim(),
            categoryId: _selectedCategoryId,
            locationId: _selectedLocationId,
            unit: _selectedUnit,
            lowStockThreshold: threshold,
            notes: _notesController.text.trim(),
            icon: _icon,
            firstBatch: openingStock > 0
                ? SupplyItemBatchCreate(
                    quantity: openingStock,
                    batchNumber: '',
                    lotNumber: '',
                    manufacturer: '',
                    notes: '',
                  )
                : null,
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.pantrySuppliesCreateError),
            behavior: SnackBarBehavior.floating,
          ),
        );
      return;
    }

    if (!mounted) return;
    if (!success) {
      final error = ref.read(suppliesControllerProvider).createError;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            // 409: the name is unique per household.
            content: Text(
              error is ConflictException
                  ? l10n.pantrySuppliesNameTaken
                  : l10n.pantrySuppliesCreateError,
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      return;
    }

    // The controller reported the write; list and detail reload themselves.
    if (!widget.isEditMode) await controller.refresh();
    controller.clearCreateFeedback();
    if (!mounted) return;

    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            !widget.isEditMode
                ? l10n.pantrySuppliesCreateSuccess
                : controller.lastWriteQueued
                ? l10n.savedOfflineWillSync
                : l10n.pantrySuppliesEditSuccess,
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    setState(() => _dirty = false);
    context.pop();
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

  void _retry() => setState(_load);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FutureBuilder<List<LocationSummary>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.pantrySuppliesLocationLabel,
            ),
            child: Row(
              children: [
                const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(child: Text(l10n.pantrySuppliesLocationsLoading)),
              ],
            ),
          );
        }

        if (snapshot.hasError) {
          return HoomiInlineErrorBanner(
            message: l10n.pantrySuppliesLocationsError,
            retryLabel: l10n.retry,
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
