// Stock quantity, expiry, and price are derived from server-side batches.
// This form intentionally updates item metadata only. Stock is added from the
// detail screen through the existing restock and batch contracts.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_unit_dropdown.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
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

class SupplyItemCreateScreen extends ConsumerStatefulWidget {
  const SupplyItemCreateScreen({
    super.key,
    this.initial,
    this.showAppBar = true,
  });

  final SupplyItemOut? initial;
  final bool showAppBar;

  bool get isEditMode => initial != null;

  @override
  ConsumerState<SupplyItemCreateScreen> createState() =>
      _SupplyItemCreateScreenState();
}

class _SupplyItemCreateScreenState
    extends ConsumerState<SupplyItemCreateScreen> {
  static const double _contentMaxWidth = 1120;
  static const double _wideLayoutBreakpoint = 900;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final ScrollController _scrollController = ScrollController();

  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _notesController;
  late final TextEditingController _lowStockController;

  PantryUnit _selectedUnit = PantryUnit.piece;
  String? _selectedCategoryId;
  String? _selectedLocationId;
  String _icon = '';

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
    _selectedCategoryId = initial?.categoryId;
    _selectedLocationId = initial?.location?.id;
    _icon = initial?.icon ?? '';
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    _lowStockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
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

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(l10n) : null,
      body: SafeArea(
        top: !widget.showAppBar,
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
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: _SubmitBar(
        isSubmitting: isSubmitting,
        submitLabel: widget.isEditMode
            ? l10n.pantrySuppliesSaveChanges
            : l10n.pantrySuppliesCreateCta,
        cancelLabel: l10n.cancel,
        onCancel: isSubmitting ? null : () => context.pop(),
        onSubmit: isSubmitting ? null : _submit,
        colorScheme: theme.colorScheme,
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

  Widget _buildItemSection(
      BuildContext context,
      AppLocalizations l10n,
      ) {
    return _FormSection(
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
                onChanged: (value) => setState(() => _icon = value),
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
                  const SizedBox(width: HoomiSpacing.md),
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
    return _FormSection(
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

  Widget _buildStockInformation(
      BuildContext context,
      AppLocalizations l10n,
      ) {
    final colorScheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.info_outline,
              color: colorScheme.onPrimaryContainer,
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.pantrySuppliesCreateStockSectionTitle,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    l10n.pantrySuppliesCreateStockHint,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showCategoryPicker() async {
    final isWide = MediaQuery.sizeOf(context).width >= 720;
    if (isWide) {
      await showDialog<void>(
        context: context,
        builder: (_) => Dialog(
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            width: 560,
            height: 620,
            child: SuppliesCategoryPickerSheet(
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
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.78,
        child: SuppliesCategoryPickerSheet(
          selectedCategoryId: _selectedCategoryId,
          onSelected: (id) => setState(() => _selectedCategoryId = id),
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

    if (widget.isEditMode) {
      ref.invalidate(
        suppliesDetailControllerProvider(widget.initial!.id),
      );
    } else {
      await controller.refresh();
    }
    controller.clearCreateFeedback();
    if (!mounted) return;

    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            widget.isEditMode
                ? l10n.pantrySuppliesEditSuccess
                : l10n.pantrySuppliesCreateSuccess,
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    context.pop();
  }
}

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
          return _InlineLoadError(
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