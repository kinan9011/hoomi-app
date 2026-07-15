// ─── DIVERGENCE GUARD #4 ────────────────────────────────────────────────────
// SuppliesItemUpdate silently ignores `quantity`, `expiryDate`, `price` on
// PUT /api/v1/supplies/items/{id}. The Go struct in
// backend/repo/repo_supplies_items.go:72-82 only writes metadata fields.
// Aggregate stock is derived from active batches server-side.
//
// To change stock:
//   - ADD stock: PATCH /supplies/items/{id}/restock (creates a new batch)
//   - REMOVE stock: delete a batch via batch sub-routes
//
// This screen MUST NOT send quantity/expiryDate/price in SupplyItemCreate.
// Stock data is collected on the detail screen after item creation.
// See _buildStockHint for the user-facing explanation.
// Reference: Hoomi-Test/hoomi/modules/pantry/docs/api/divergences.md (#4)
// ──────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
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
  const SupplyItemCreateScreen({super.key, this.initial});

  /// When provided, the screen renders in edit mode and submits via
  /// `SuppliesController.updateItem` instead of `createItem`.
  final SupplyItemOut? initial;

  @override
  ConsumerState<SupplyItemCreateScreen> createState() =>
      _SupplyItemCreateScreenState();
}

class _SupplyItemCreateScreenState
    extends ConsumerState<SupplyItemCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _notesCtrl;
  late final TextEditingController _lowStockCtrl;

  PantryUnit _selectedUnit = PantryUnit.piece;
  String? _selectedCategoryId;
  String? _selectedLocationId;
  String _icon = '';

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _nameCtrl = TextEditingController(text: initial?.name ?? '');
    _descCtrl = TextEditingController(text: initial?.description ?? '');
    _notesCtrl = TextEditingController(text: initial?.notes ?? '');
    _lowStockCtrl = TextEditingController(
      text: (initial?.lowStockThreshold ?? 0).toString(),
    );
    _selectedUnit = initial?.unit ?? PantryUnit.piece;
    _selectedCategoryId = initial?.categoryId;
    _selectedLocationId = initial?.location?.id;
    _icon = initial?.icon ?? '';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _notesCtrl.dispose();
    _lowStockCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final isEdit = widget.initial != null;

    // React only when this item's category name changes — keeps the form
    // from rebuilding on every unrelated category mutation.
    final categoryName = _selectedCategoryId == null
        ? l10n.pantrySuppliesTotalCategoryNone
        : ref
                .watch(
                  suppliesCategoriesControllerProvider.select((s) => s
                      .categories
                      .where((c) => c.id == _selectedCategoryId)
                      .firstOrNull
                      ?.name),
                ) ??
            l10n.pantrySuppliesTotalCategoryNone;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit
              ? l10n.pantrySuppliesEditItemTitle
              : l10n.pantrySuppliesCreateTitle,
        ),
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: l10n.commonClose,
          onPressed: () => context.pop(),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SectionLabel(label: l10n.pantrySuppliesNameLabel),
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SupplyIconPicker(
                        value: _icon,
                        onChanged: (v) => setState(() => _icon = v),
                      ),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(
                        child: TextFormField(
                          controller: _nameCtrl,
                          textCapitalization: TextCapitalization.sentences,
                          maxLength: 80,
                          decoration: InputDecoration(
                            labelText: l10n.pantrySuppliesNameLabel,
                            hintText: l10n.pantrySuppliesNameLabel,
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? l10n.pantrySuppliesNameRequired
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  _SectionLabel(
                    label: l10n.pantrySuppliesDescriptionLabel,
                    optional: true,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextFormField(
                    controller: _descCtrl,
                    textCapitalization: TextCapitalization.sentences,
                    minLines: 2,
                    maxLines: 4,
                    maxLength: 240,
                    decoration: InputDecoration(
                      labelText: l10n.pantrySuppliesDescriptionLabel,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  _SectionHeader(textTheme, colors, l10n.pantrySuppliesCategoryLabel),
                  const SizedBox(height: HoomiSpacing.sm),
                  Semantics(
                    label: l10n.semanticsSelectTag,
                    button: true,
                    child: InkWell(
                      onTap: _showCategoryPicker,
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusMd),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: l10n.pantrySuppliesCategoryLabel,
                          suffixIcon: const Icon(Icons.chevron_right),
                        ),
                        child: Text(
                          categoryName,
                          style: textTheme.bodyLarge?.copyWith(
                            color: _selectedCategoryId == null
                                ? colors.inkMuted
                                : colors.ink,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  _LocationField(
                    selectedLocationId: _selectedLocationId,
                    onChanged: (id) =>
                        setState(() => _selectedLocationId = id),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  _SectionHeader(textTheme, colors, l10n.pantrySuppliesUnitLabel),
                  const SizedBox(height: HoomiSpacing.sm),
                  if (context.isCompact) ...[
                    DropdownButtonFormField<PantryUnit>(
                      value: _selectedUnit,
                      isExpanded: true,
                      items: PantryUnit.values
                          .map(
                            (u) => DropdownMenuItem(
                              value: u,
                              child: Text(_localizedUnit(context, u)),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedUnit = v!),
                      decoration:
                          InputDecoration(labelText: l10n.pantrySuppliesUnitLabel),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _lowStockCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                      ],
                      decoration: InputDecoration(
                        labelText: l10n.pantrySuppliesLowStockThresholdLabel,
                        helperText: '0',
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return null;
                        final n = int.tryParse(v.trim());
                        if (n == null || n < 0) {
                          return l10n.pantrySuppliesLowStockThresholdInvalid;
                        }
                        return null;
                      },
                    ),
                  ] else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<PantryUnit>(
                            value: _selectedUnit,
                            isExpanded: true,
                            items: PantryUnit.values
                                .map(
                                  (u) => DropdownMenuItem(
                                    value: u,
                                    child: Text(_localizedUnit(context, u)),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) =>
                                setState(() => _selectedUnit = v!),
                            decoration: InputDecoration(
                              labelText: l10n.pantrySuppliesUnitLabel,
                            ),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Expanded(
                          child: TextFormField(
                            controller: _lowStockCtrl,
                            keyboardType:
                                const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9]'),
                              ),
                            ],
                            decoration: InputDecoration(
                              labelText:
                                  l10n.pantrySuppliesLowStockThresholdLabel,
                              helperText: '0',
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) return null;
                              final n = int.tryParse(v.trim());
                              if (n == null || n < 0) {
                                return l10n.pantrySuppliesLowStockThresholdInvalid;
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: HoomiSpacing.lg),
                  _SectionLabel(
                    label: l10n.pantrySuppliesNotesLabel,
                    optional: true,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextFormField(
                    controller: _notesCtrl,
                    minLines: 2,
                    maxLines: 5,
                    maxLength: 500,
                    decoration:
                        InputDecoration(labelText: l10n.pantrySuppliesNotesLabel),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  _buildStockHint(colors, textTheme, l10n),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Align(
          alignment: Alignment.center,
          heightFactor: 1.0,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: SizedBox(
                height: 56,
                child: Consumer(
                  builder: (context, ref, _) {
                    final isSubmitting = ref.watch(
                      suppliesControllerProvider.select(
                        (s) =>
                            s.createStatus ==
                            SuppliesMutationStatus.submitting,
                      ),
                    );
                    return FilledButton.icon(
                      onPressed: isSubmitting ? null : _doSubmit,
                      icon: isSubmitting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : Icon(
                              isEdit ? Icons.save_outlined : Icons.add,
                            ),
                      label: Text(
                        isEdit
                            ? l10n.commonSave
                            : l10n.pantrySuppliesCreateCta,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStockHint(
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    return SafeArea(
        child:Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.info.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.info.withValues(alpha: 0.30)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: colors.info,
            size: 20,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              l10n.pantrySuppliesCreateStockHint,
              style: textTheme.bodySmall?.copyWith(
                color: colors.inkSoft,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  void _showCategoryPicker() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => SuppliesCategoryPickerSheet(
        selectedCategoryId: _selectedCategoryId,
        onSelected: (id) => setState(() => _selectedCategoryId = id),
      ),
    );
  }

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    final isEdit = widget.initial != null;
    final ctrl = ref.read(suppliesControllerProvider.notifier);

    final threshold = int.tryParse(_lowStockCtrl.text.trim()) ?? 0;

    final bool ok;
    if (isEdit) {
      final request = SupplyItemUpdate(
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        categoryId: _selectedCategoryId,
        locationId: _selectedLocationId,
        unit: _selectedUnit,
        lowStockThreshold: threshold,
        notes: _notesCtrl.text.trim(),
        icon: _icon.isEmpty ? (widget.initial!.icon) : _icon,
      );
      ok = await ctrl.updateItem(widget.initial!.id, request);
    } else {
      final request = SupplyItemCreate(
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        categoryId: _selectedCategoryId,
        locationId: _selectedLocationId,
        unit: _selectedUnit,
        lowStockThreshold: threshold,
        notes: _notesCtrl.text.trim(),
        icon: _icon,
      );
      ok = await ctrl.createItem(request);
    }

    if (!mounted) return;

    if (!ok) {
      final state = ref.read(suppliesControllerProvider);
      final err = state.createError;
      final msg = err is AppException
          ? err.message
          : l10n.pantrySuppliesCreateError;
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

    if (!isEdit) {
      ctrl.refresh();
    } else {
      ref.invalidate(suppliesDetailControllerProvider(widget.initial!.id));
    }
    ctrl.clearCreateFeedback();
    if (!mounted) return;
    context.pop();
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            isEdit
                ? l10n.pantrySuppliesEditSuccess
                : l10n.pantrySuppliesCreateSuccess,
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  String _localizedUnit(BuildContext context, PantryUnit unit) {
    // ponytail: unit display name derived from the enum's toJson slug so the
    // backend-bound label stays meaningful even before a full i18n pass.
    final slug = unit.toJson();
    return _unitLabels[slug] ?? slug;
  }

  static const Map<String, String> _unitLabels = {
    'pieces': 'pieces',
    'grams': 'grams',
    'kg': 'kg',
    'mg': 'mg',
    'oz': 'oz',
    'lbs': 'lbs',
    'liters': 'liters',
    'ml': 'ml',
    'cup': 'cup',
    'tbsp': 'tbsp',
    'tsp': 'tsp',
    'fl_oz': 'fl oz',
    'can': 'can',
    'package': 'package',
    'bunch': 'bunch',
    'pinch': 'pinch',
    'dash': 'dash',
    'slice': 'slice',
    'clove': 'clove',
    'stick': 'stick',
    'handful': 'handful',
  };
}

// ─── Local Widgets ──────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label, this.optional = false});
  final String label;
  final bool optional;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(color: colors.ink, fontWeight: FontWeight.w600),
        ),
        if (optional) ...[
          const SizedBox(width: HoomiSpacing.xs),
          Text(
            '·',
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(color: colors.inkMuted),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          Text(
            l10n.commonOptional,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: colors.inkMuted),
          ),
        ],
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.textTheme, this.colors, this.label);
  final TextTheme textTheme;
  final HoomiColors colors;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: textTheme.titleSmall?.copyWith(
            color: colors.ink,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Container(
            height: 1,
            color: colors.hairlineSoft,
          ),
        ),
      ],
    );
  }
}

// ponytail: thin FutureBuilder wrapper — single fetch per mount.
// List is small (~tens of locations); reuse FoodLocationPicker to stay
// parity with food create flow and avoid duplicating the picker UI.
class _LocationField extends ConsumerStatefulWidget {
  const _LocationField({
    required this.selectedLocationId,
    required this.onChanged,
  });

  final String? selectedLocationId;
  final ValueChanged<String?> onChanged;

  @override
  ConsumerState<_LocationField> createState() => _LocationFieldState();
}

class _LocationFieldState extends ConsumerState<_LocationField> {
  late Future<List<LocationSummary>> _future;

  @override
  void initState() {
    super.initState();
    _future = ref.read(locationsRepositoryProvider).fetchLocations();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return FutureBuilder<List<LocationSummary>>(
      future: _future,
      builder: (context, snapshot) {
        final locations = snapshot.data ?? const <LocationSummary>[];
        final isLoading = snapshot.connectionState != ConnectionState.done;

        if (isLoading) {
          return InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.pantrySuppliesLocationLabel,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colors.inkMuted,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Text(
                  l10n.pantrySuppliesLocationsLoading,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              ],
            ),
          );
        }
        return FoodLocationPicker(
          locations: locations,
          selectedLocationId: widget.selectedLocationId,
          onSelected: widget.onChanged,
        );
      },
    );
  }
}
