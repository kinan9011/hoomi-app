import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../../locations/ui/widgets/taxonomy_picker_field.dart';
import '../../../tags/models/tag_models.dart';
import '../../data/item_form_controller.dart';
import 'item_parent_picker.dart';

class ItemFormFields extends ConsumerWidget {
  const ItemFormFields({
    super.key,
    required this.state,
    required this.onChanged,
  });

  final ItemFormState state;
  final void Function({
    String? name,
    String? locationId,
    String? quantityText,
    String? valueText,
    List<String>? tagIds,
    String? condition,
    String? description,
    String? barcode,
    String? serialNumber,
    String? modelNumber,
    String? manufacturer,
    String? itemType,
    String? lowStockThresholdText,
    String? assetId,
    String? parentId,
    String? parentName,
    bool? clearParent,
    bool? syncChildItemsLocations,
  })
  onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    // Phase 36 AuthFormShell input decoration pattern (mapped to worktree tokens)
    InputDecoration fieldDecoration({
      required String label,
      String? hint,
      String? errorText,
    }) {
      return InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        filled: true,
        fillColor: colors.surfaceVariant,
        constraints: const BoxConstraints(minHeight: 48),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.outlineVariant, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
        labelStyle: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w400,
          color: colors.onSurfaceVariant,
        ),
      );
    }

    // Locked parent: args.parentId is pre-filled — show banner, hide picker row.
    final isParentLocked = state.args.parentId != null;

    // Parent set in editable state (not locked from args).
    final hasEditableParent =
        !isParentLocked && state.parentId != null && state.parentId!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Locked parent banner (top of form)
        if (isParentLocked) ...[
          Semantics(
            label: l10n.itemFormLockedParentBanner(
              state.parentName ?? state.args.parentId ?? '',
            ),
            child: HoomiCard(
              style: HoomiCardStyle.flat,
              padding: const EdgeInsets.symmetric(
                vertical: HoomiSpacing.sm,
                horizontal: HoomiSpacing.md,
              ),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: Icon(
                      Icons.subdirectory_arrow_right,
                      size: 16,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Expanded(
                    child: Text(
                      l10n.itemFormLockedParentBanner(
                        state.parentName ?? state.args.parentId ?? '',
                      ),
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
        ],

        // Section: Basic Info
        const SectionHeader(label: 'Basic Info'),

        // Name
        TextFormField(
          initialValue: state.name,
          decoration: fieldDecoration(
            label: l10n.itemNameLabel,
            errorText: _errorText(l10n, state.validationErrors.name),
          ),
          onChanged: (value) => onChanged(name: value),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Asset ID
        TextFormField(
          initialValue: state.assetId,
          decoration: fieldDecoration(
            label: l10n.itemFormAssetIdLabel,
            hint: l10n.itemFormAssetIdHint,
          ),
          onChanged: (value) => onChanged(assetId: value),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Quantity + Value row
        Row(
          children: [
            Expanded(
              child: TextFormField(
                initialValue: state.quantityText,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: false,
                ),
                decoration: fieldDecoration(
                  label: l10n.itemFormQuantityLabel,
                  errorText: _errorText(l10n, state.validationErrors.quantity),
                ),
                onChanged: (value) => onChanged(quantityText: value),
              ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: TextFormField(
                initialValue: state.valueText,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: fieldDecoration(
                  label: l10n.itemFormValueLabel,
                  errorText: _errorText(l10n, state.validationErrors.value),
                ),
                onChanged: (value) => onChanged(valueText: value),
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Condition SegmentedButton
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
              child: Text(
                l10n.itemFormConditionLabel,
                style: theme.textTheme.bodySmall,
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<String>(
                showSelectedIcon: false,
                emptySelectionAllowed: true,
                multiSelectionEnabled: false,
                segments: [
                  ButtonSegment(
                    value: 'New',
                    label: Text(l10n.itemConditionNew),
                  ),
                  ButtonSegment(
                    value: 'Good',
                    label: Text(l10n.itemConditionGood),
                  ),
                  ButtonSegment(
                    value: 'Fair',
                    label: Text(l10n.itemConditionFair),
                  ),
                  ButtonSegment(
                    value: 'Poor',
                    label: Text(l10n.itemConditionPoor),
                  ),
                ],
                selected: state.condition.isEmpty
                    ? <String>{}
                    : {state.condition},
                onSelectionChanged: (Set<String> selection) {
                  onChanged(
                    condition: selection.isEmpty ? '' : selection.first,
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Description
        TextFormField(
          initialValue: state.description,
          decoration: fieldDecoration(label: l10n.itemFormDescriptionLabel),
          maxLines: 3,
          onChanged: (value) => onChanged(description: value),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Barcode
        TextFormField(
          initialValue: state.barcode,
          decoration: fieldDecoration(label: l10n.itemFormBarcodeLabel),
          onChanged: (value) => onChanged(barcode: value),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Serial Number
        TextFormField(
          initialValue: state.serialNumber,
          decoration: fieldDecoration(label: l10n.itemFormSerialNumberLabel),
          onChanged: (value) => onChanged(serialNumber: value),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Model Number
        TextFormField(
          initialValue: state.modelNumber,
          decoration: fieldDecoration(label: l10n.itemFormModelNumberLabel),
          onChanged: (value) => onChanged(modelNumber: value),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Manufacturer
        TextFormField(
          initialValue: state.manufacturer,
          decoration: fieldDecoration(label: l10n.itemFormManufacturerLabel),
          onChanged: (value) => onChanged(manufacturer: value),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Item Type
        DropdownButtonFormField<String>(
          initialValue: state.itemType,
          isExpanded: true,
          decoration: fieldDecoration(label: l10n.itemFormTypeLabel),
          items: [
            DropdownMenuItem<String>(
              value: 'durable',
              child: Text(l10n.itemFormTypeDurable),
            ),
            DropdownMenuItem<String>(
              value: 'consumable',
              child: Text(l10n.itemFormTypeConsumable),
            ),
          ],
          onChanged: (value) => onChanged(itemType: value ?? ''),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Low-Stock Threshold
        TextFormField(
          initialValue: state.lowStockThresholdText,
          keyboardType: const TextInputType.numberWithOptions(decimal: false),
          decoration: fieldDecoration(
            label: l10n.itemFormLowStockThresholdLabel,
          ),
          onChanged: (value) => onChanged(lowStockThresholdText: value),
        ),

        // Section: Location & Category
        const SizedBox(height: HoomiSpacing.lg),
        const SectionHeader(label: 'Location & Category'),

        // Location picker
        TaxonomyPickerField(
          label: l10n.itemFormLocationLabel,
          emptyLabel: l10n.itemFormNoLocationSelected,
          selectedItems: _selectedLocations(
            taxonomyState.locationTree,
            state.locationId,
          ),
          onOpenPicker: () => _showLocationPicker(context),
          onRemove: (_) => onChanged(locationId: ''),
        ),
        if (state.validationErrors.locationId != null) ...[
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            _errorText(l10n, state.validationErrors.locationId)!,
            style: TextStyle(color: theme.colorScheme.error),
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),

        // Tags picker
        TaxonomyPickerField(
          label: l10n.itemFormTagsLabel,
          emptyLabel: l10n.itemFormNoTagsSelected,
          selectedItems: _selectedTags(taxonomyState.tags, state.tagIds),
          onOpenPicker: () => _showTagPicker(context),
          onRemove: (id) => onChanged(
            tagIds: state.tagIds
                .where((value) => value != id)
                .toList(growable: false),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Parent item picker row (editable mode only)
        if (!isParentLocked) ...[
          Semantics(
            label:
                '${l10n.itemFormParentItemLabel}, '
                '${state.parentName ?? l10n.itemFormParentItemHint}, '
                '${l10n.itemFormParentItemTapHint}',
            child: InkWell(
              borderRadius: BorderRadius.circular(4),
              onTap: () => _showParentPicker(context),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: theme.colorScheme.outline,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm + 2,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.account_tree_outlined,
                      size: 20,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Text(
                        state.parentName ?? l10n.itemFormParentItemHint,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: state.parentId != null
                              ? null
                              : theme.colorScheme.outline,
                        ),
                      ),
                    ),
                    if (state.parentId != null)
                      Tooltip(
                        message: l10n.itemFormParentItemClearTooltip,
                        child: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => onChanged(clearParent: true),
                          iconSize: 20,
                        ),
                      )
                    else
                      Icon(
                        isRtl ? Icons.chevron_left : Icons.chevron_right,
                        size: 20,
                        color: theme.colorScheme.outline,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],

        // Sync child items locations toggle
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: hasEditableParent
              ? SwitchListTile(
                  key: const ValueKey('sync-toggle'),
                  title: Text(l10n.itemFormSyncChildLocationsLabel),
                  subtitle: Text(l10n.itemFormSyncChildLocationsSubtitle),
                  value: state.syncChildItemsLocations,
                  onChanged: (v) => onChanged(syncChildItemsLocations: v),
                )
              : const SizedBox.shrink(key: ValueKey('sync-hidden')),
        ),
      ],
    );
  }

  String? _errorText(AppLocalizations l10n, ItemFormValidationError? error) {
    switch (error) {
      case ItemFormValidationError.requiredName:
        return l10n.itemValidationNameRequired;
      case ItemFormValidationError.requiredLocation:
        return l10n.itemValidationLocationRequired;
      case ItemFormValidationError.requiredQuantity:
        return l10n.itemValidationQuantityRequired;
      case ItemFormValidationError.requiredValue:
        return l10n.itemValidationValueRequired;
      case null:
        return null;
    }
  }

  List<TaxonomyPickerSelection> _selectedLocations(
    List<LocationTreeNode> nodes,
    String locationId,
  ) {
    if (locationId.isEmpty) {
      return const <TaxonomyPickerSelection>[];
    }

    final labels = <String, String>{};
    void walk(List<LocationTreeNode> tree) {
      for (final node in tree) {
        labels[node.id] = node.name;
        walk(node.children);
      }
    }

    walk(nodes);

    return [
      TaxonomyPickerSelection(
        id: locationId,
        label: labels[locationId] ?? locationId,
        isStale: !labels.containsKey(locationId),
      ),
    ];
  }

  List<TaxonomyPickerSelection> _selectedTags(
    List<InventoryTag> tags,
    List<String> tagIds,
  ) {
    final labels = {for (final tag in tags) tag.id: tag.name};
    return tagIds
        .map(
          (id) => TaxonomyPickerSelection(
            id: id,
            label: labels[id] ?? id,
            isStale: !labels.containsKey(id),
          ),
        )
        .toList(growable: false);
  }

  Future<void> _showLocationPicker(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => LocationSingleSelectPicker(
        initialSelectedId: state.locationId.isEmpty ? null : state.locationId,
        onApply: (value) => onChanged(locationId: value ?? ''),
      ),
    );
  }

  Future<void> _showTagPicker(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => TagMultiSelectPicker(
        initialSelectedIds: state.tagIds,
        onApply: (value) => onChanged(tagIds: value),
      ),
    );
  }

  Future<void> _showParentPicker(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => ItemParentPicker(
        currentParentId: state.parentId,
        excludeItemId: state.itemId,
        onSelect: (id, name) => onChanged(parentId: id, parentName: name),
      ),
    );
  }
}
