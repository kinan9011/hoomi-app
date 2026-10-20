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
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../../food/ui/widgets/food_location_picker.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../../shell/widgets/glass_top_bar.dart';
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
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          if (showAppBar)
            const GlassTopBar(leading: TopBarLeading.back, actions: []),
          Expanded(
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
        ],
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
    final saveLabel = widget.isEditMode
        ? l10n.pantrySuppliesSaveChanges
        : l10n.pantrySuppliesCreateCta;
    final onSave = isSubmitting ? null : _submit;

    final details = _buildItemSection(context, l10n);
    final storage = _buildStorageSection(context, l10n, categoryName);
    final notes = _buildNotesSection(context, l10n);
    final stock = _buildStockInformation(context, l10n);

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmDiscard());
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: BackdropGroup(
          child: Column(
            children: [
              if (widget.showAppBar)
                _FormTopBar(
                  title: widget.isEditMode
                      ? l10n.pantrySuppliesEditItemTitle
                      : l10n.pantrySuppliesCreateTitle,
                  // Icon-only: the full-width Save below carries the label.
                  action: HIconButton(
                    icon: Icons.check_rounded,
                    label: saveLabel,
                    accent: true,
                    onPressed: onSave,
                  ),
                ),
              Expanded(
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide =
                          constraints.maxWidth >= _wideLayoutBreakpoint;
                      final side = constraints.maxWidth < 600 ? 16.0 : 24.0;
                      return Scrollbar(
                        controller: _scrollController,
                        thumbVisibility: isWide,
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: EdgeInsetsDirectional.fromSTEB(
                            side,
                            4,
                            side,
                            40 + MediaQuery.paddingOf(context).bottom,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: isWide ? _contentMaxWidth : 720,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (isWide)
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [details, notes],
                                          ),
                                        ),
                                        const SizedBox(width: 32),
                                        Expanded(
                                          flex: 5,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [storage, stock],
                                          ),
                                        ),
                                      ],
                                    )
                                  else
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        details,
                                        storage,
                                        notes,
                                        stock,
                                      ],
                                    ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 22),
                                    child: HButton(
                                      key: const ValueKey('supply-form-save'),
                                      full: true,
                                      icon: Icons.check_rounded,
                                      label: saveLabel,
                                      onPressed: onSave,
                                    ),
                                  ),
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
            ],
          ),
        ),
      ),
    );
  }

  /// A titled glass group of fields (`SecTitle` + card).
  Widget _group(String title, Widget child) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SecTitle(title: title),
      GlassCard(padding: const EdgeInsets.all(16), child: child),
    ],
  );

  Widget _buildItemSection(BuildContext context, AppLocalizations l10n) {
    return _group(
      l10n.pantrySuppliesCreateItemSectionTitle,
      Column(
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
                  const SizedBox(width: 14),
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
    return _group(
      l10n.pantrySuppliesCreateStorageSectionTitle,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            label: l10n.pantrySuppliesCategoryLabel,
            button: true,
            child: InkWell(
              onTap: _showCategoryPicker,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.category,
                  suffixIcon: const Icon(Icons.expand_more_rounded),
                ),
                child: Text(
                  categoryName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 16),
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
                  const SizedBox(width: 14),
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
    return _group(
      l10n.pantrySuppliesCreateNotesSectionTitle,
      TextFormField(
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
    final g = context.glass;
    if (!widget.isEditMode) {
      return _group(
        l10n.pantrySuppliesCreateStockSectionTitle,
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.pantrySuppliesInitialQuantityHelper,
              style: hText(context, 14, color: g.inkSoft),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _initialQuantityController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              // Supplies quantities are integers on the backend.
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l10n.pantrySuppliesInitialQuantityLabel,
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: GlassCard(
        flat: true,
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded, color: g.inkSoft),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.pantrySuppliesEditStockHint,
                style: hText(context, 14, color: g.inkSoft),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showCategoryPicker() async {
    await showGlassSheet<void>(
      context,
      title: AppLocalizations.of(context)!.pantrySuppliesCategoryLabel,
      builder: (_) => SuppliesCategoryPickerSheet(
        selectedCategoryId: _selectedCategoryId,
        onSelected: (id) => _change(() => _selectedCategoryId = id),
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

/// Form top bar (`TopBar left="close"`, `hoomi-screens1.jsx:134`): close,
/// centred title, small primary Save. Close pops through the form's
/// [PopScope], so unsaved changes still ask first.
class _FormTopBar extends StatelessWidget {
  const _FormTopBar({required this.title, required this.action});

  final String title;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    final desk = mq.size.width >= 900;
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
          action,
        ],
      ),
    );
  }
}
