import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../../locations/ui/widgets/taxonomy_picker_field.dart';
import '../../../tags/models/tag_models.dart';
import '../../data/item_form_controller.dart';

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
  })
  onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final taxonomyState = ref.watch(taxonomyControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          initialValue: state.name,
          decoration: InputDecoration(
            labelText: l10n.itemNameLabel,
            errorText: _errorText(l10n, state.validationErrors.name),
          ),
          onChanged: (value) => onChanged(name: value),
        ),
        const SizedBox(height: HoomiSpacing.md),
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
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                initialValue: state.quantityText,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: false,
                ),
                decoration: InputDecoration(
                  labelText: l10n.itemFormQuantityLabel,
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
                decoration: InputDecoration(
                  labelText: l10n.itemFormValueLabel,
                  errorText: _errorText(l10n, state.validationErrors.value),
                ),
                onChanged: (value) => onChanged(valueText: value),
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),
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
        TextFormField(
          initialValue: state.condition,
          decoration: InputDecoration(labelText: l10n.itemFormConditionLabel),
          onChanged: (value) => onChanged(condition: value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          initialValue: state.description,
          decoration: InputDecoration(labelText: l10n.itemFormDescriptionLabel),
          maxLines: 3,
          onChanged: (value) => onChanged(description: value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          initialValue: state.barcode,
          decoration: InputDecoration(labelText: l10n.itemFormBarcodeLabel),
          onChanged: (value) => onChanged(barcode: value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          initialValue: state.serialNumber,
          decoration: InputDecoration(
            labelText: l10n.itemFormSerialNumberLabel,
          ),
          onChanged: (value) => onChanged(serialNumber: value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          initialValue: state.modelNumber,
          decoration: InputDecoration(labelText: l10n.itemFormModelNumberLabel),
          onChanged: (value) => onChanged(modelNumber: value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          initialValue: state.manufacturer,
          decoration: InputDecoration(
            labelText: l10n.itemFormManufacturerLabel,
          ),
          onChanged: (value) => onChanged(manufacturer: value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          initialValue: state.itemType,
          decoration: InputDecoration(labelText: l10n.itemFormTypeLabel),
          onChanged: (value) => onChanged(itemType: value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          initialValue: state.lowStockThresholdText,
          keyboardType: const TextInputType.numberWithOptions(decimal: false),
          decoration: InputDecoration(
            labelText: l10n.itemFormLowStockThresholdLabel,
          ),
          onChanged: (value) => onChanged(lowStockThresholdText: value),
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
}
