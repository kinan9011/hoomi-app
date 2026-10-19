import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../../locations/ui/widgets/taxonomy_picker_field.dart'
    show TaxonomyPickerSelection;
import '../../../tags/models/tag_models.dart';
import '../../data/item_form_controller.dart';
import 'item_parent_picker.dart';

/// Localized inline message for a form validation error.
String? itemFormErrorText(
  AppLocalizations l10n,
  ItemFormValidationError? error,
) {
  return switch (error) {
    ItemFormValidationError.requiredName => l10n.itemValidationNameRequired,
    ItemFormValidationError.requiredLocation =>
      l10n.itemValidationLocationRequired,
    ItemFormValidationError.requiredQuantity =>
      l10n.itemValidationQuantityRequired,
    ItemFormValidationError.invalidWholeNumber => l10n.nonNegativeIntegerError,
    ItemFormValidationError.invalidNumber => l10n.itemFormInvalidNumber,
    ItemFormValidationError.invalidAssetId => l10n.itemFormInvalidAssetId,
    ItemFormValidationError.dateBeforePurchase =>
      l10n.itemFormDateBeforePurchase,
    ItemFormValidationError.dateBeforeStart => l10n.itemFormDateBeforeStart,
    null => null,
  };
}

/// Accepts ASCII, Arabic-Indic and Persian digits plus decimal/grouping
/// separators, so de ("12,50") and ar ("١٢٫٥") keyboards can type amounts.
final itemFormAmountFormatter = FilteringTextInputFormatter.allow(
  RegExp('[0-9٠-٩۰-۹.,٫٬]'),
);

/// Whole numbers only (quantity, thresholds).
final itemFormWholeNumberFormatter = FilteringTextInputFormatter.allow(
  RegExp('[0-9٠-٩۰-۹]'),
);

/// Wraps [child] in a [KeyedSubtree] so the form can scroll to [field] when
/// it has the first validation error.
Widget itemFormAnchor(
  Map<ItemFormField, GlobalKey>? anchors,
  ItemFormField field,
  Widget child,
) {
  final key = anchors?[field];
  return key == null ? child : KeyedSubtree(key: key, child: child);
}

class ItemFormFields extends ConsumerStatefulWidget {
  const ItemFormFields({
    super.key,
    required this.state,
    required this.onChanged,
    this.errorAnchors,
  });

  final ItemFormState state;
  final Map<ItemFormField, GlobalKey>? errorAnchors;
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
  ConsumerState<ItemFormFields> createState() => _ItemFormFieldsState();
}

class _ItemFormFieldsState extends ConsumerState<ItemFormFields> {
  // TextEditingControllers keep TextFormField in sync with state when state
  // is replaced by _stateFromDetail after async load (or OCR fills a value).
  // TextFormField ignores initialValue changes after the widget is mounted.
  late final TextEditingController _nameCtrl;
  late final TextEditingController _assetIdCtrl;
  late final TextEditingController _quantityCtrl;
  late final TextEditingController _valueCtrl;
  late final TextEditingController _descriptionCtrl;
  late final TextEditingController _barcodeCtrl;
  late final TextEditingController _serialCtrl;
  late final TextEditingController _modelCtrl;
  late final TextEditingController _manufacturerCtrl;
  late final TextEditingController _thresholdCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.state.name);
    _assetIdCtrl = TextEditingController(text: widget.state.assetId);
    _quantityCtrl = TextEditingController(text: widget.state.quantityText);
    _valueCtrl = TextEditingController(text: widget.state.valueText);
    _descriptionCtrl = TextEditingController(text: widget.state.description);
    _barcodeCtrl = TextEditingController(text: widget.state.barcode);
    _serialCtrl = TextEditingController(text: widget.state.serialNumber);
    _modelCtrl = TextEditingController(text: widget.state.modelNumber);
    _manufacturerCtrl = TextEditingController(text: widget.state.manufacturer);
    _thresholdCtrl = TextEditingController(
      text: widget.state.lowStockThresholdText,
    );
  }

  @override
  void didUpdateWidget(covariant ItemFormFields oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncIfChanged(_nameCtrl, widget.state.name);
    _syncIfChanged(_assetIdCtrl, widget.state.assetId);
    _syncIfChanged(_quantityCtrl, widget.state.quantityText);
    _syncIfChanged(_valueCtrl, widget.state.valueText);
    _syncIfChanged(_descriptionCtrl, widget.state.description);
    _syncIfChanged(_barcodeCtrl, widget.state.barcode);
    _syncIfChanged(_serialCtrl, widget.state.serialNumber);
    _syncIfChanged(_modelCtrl, widget.state.modelNumber);
    _syncIfChanged(_manufacturerCtrl, widget.state.manufacturer);
    _syncIfChanged(_thresholdCtrl, widget.state.lowStockThresholdText);
  }

  void _syncIfChanged(TextEditingController controller, String next) {
    if (controller.text != next) {
      controller.value = TextEditingValue(
        text: next,
        selection: TextSelection.collapsed(offset: next.length),
      );
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _assetIdCtrl.dispose();
    _quantityCtrl.dispose();
    _valueCtrl.dispose();
    _descriptionCtrl.dispose();
    _barcodeCtrl.dispose();
    _serialCtrl.dispose();
    _modelCtrl.dispose();
    _manufacturerCtrl.dispose();
    _thresholdCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final onChanged = widget.onChanged;
    final anchors = widget.errorAnchors;
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final errors = state.validationErrors;

    InputDecoration fieldDecoration({
      required String label,
      String? hint,
      ItemFormValidationError? error,
    }) {
      return InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: itemFormErrorText(l10n, error),
        errorMaxLines: 3,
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

    // Low-stock threshold is only meaningful for consumables.
    final isConsumable = state.itemType == 'consumable';

    final quantityField = itemFormAnchor(
      anchors,
      ItemFormField.quantity,
      TextFormField(
        controller: _quantityCtrl,
        keyboardType: const TextInputType.numberWithOptions(decimal: false),
        textInputAction: TextInputAction.next,
        inputFormatters: [itemFormWholeNumberFormatter],
        decoration: fieldDecoration(
          label: l10n.itemFormQuantityLabel,
          error: errors.quantity,
        ),
        onChanged: (value) => onChanged(quantityText: value),
      ),
    );

    final valueField = itemFormAnchor(
      anchors,
      ItemFormField.value,
      TextFormField(
        controller: _valueCtrl,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.next,
        inputFormatters: [itemFormAmountFormatter],
        decoration: fieldDecoration(
          label: l10n.itemFormPurchasePriceLabel,
          error: errors.value,
        ),
        onChanged: (value) => onChanged(valueText: value),
      ),
    );

    final hasIdentification =
        state.assetId.isNotEmpty ||
        state.barcode.isNotEmpty ||
        state.serialNumber.isNotEmpty ||
        state.modelNumber.isNotEmpty ||
        state.manufacturer.isNotEmpty;
    final identificationError = errors[ItemFormField.assetId] != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Locked parent banner (top of form)
        if (isParentLocked) ...[
          Semantics(
            label: l10n.itemFormLockedParentBanner(
              state.parentName ?? state.args.parentId ?? '',
            ),
            child: HoomiCard(
              style: HoomiCardStyle.solid,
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

        SectionHeader(label: l10n.itemFormSectionBasics),

        // Name
        itemFormAnchor(
          anchors,
          ItemFormField.name,
          TextFormField(
            controller: _nameCtrl,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
            // Backend: name max=255.
            inputFormatters: [LengthLimitingTextInputFormatter(255)],
            decoration: fieldDecoration(
              label: l10n.itemNameLabel,
              error: errors.name,
            ),
            onChanged: (value) => onChanged(name: value),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Quantity + purchase price: side by side only when both fit with
        // room for their labels and error text; stacked otherwise.
        LayoutBuilder(
          builder: (context, constraints) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            if (constraints.maxWidth / scale < 300) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  quantityField,
                  const SizedBox(height: HoomiSpacing.md),
                  valueField,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: quantityField),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(child: valueField),
              ],
            );
          },
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Condition: chips wrap onto new lines instead of squeezing four
        // segments into the row (one-letter-per-line at large text sizes).
        Text(l10n.itemFormConditionLabel, style: theme.textTheme.bodySmall),
        const SizedBox(height: HoomiSpacing.xs),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.xs,
          children: [
            for (final (value, label) in [
              ('new', l10n.itemConditionNew),
              ('good', l10n.itemConditionGood),
              ('fair', l10n.itemConditionFair),
              ('poor', l10n.itemConditionPoor),
            ])
              ChoiceChip(
                label: Text(label),
                selected: state.condition.toLowerCase() == value,
                onSelected: (selected) =>
                    onChanged(condition: selected ? value : ''),
              ),
          ],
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
              child: Text(
                l10n.itemFormTypeDurable,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            DropdownMenuItem<String>(
              value: 'consumable',
              child: Text(
                l10n.itemFormTypeConsumable,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
          onChanged: (value) => onChanged(itemType: value ?? ''),
        ),
        if (isConsumable) ...[
          const SizedBox(height: HoomiSpacing.md),
          itemFormAnchor(
            anchors,
            ItemFormField.lowStockThreshold,
            TextFormField(
              controller: _thresholdCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: false,
              ),
              textInputAction: TextInputAction.next,
              inputFormatters: [itemFormWholeNumberFormatter],
              decoration: fieldDecoration(
                label: l10n.itemFormLowStockThresholdLabel,
                error: errors[ItemFormField.lowStockThreshold],
              ),
              onChanged: (value) => onChanged(lowStockThresholdText: value),
            ),
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),

        // Description
        TextFormField(
          controller: _descriptionCtrl,
          decoration: fieldDecoration(label: l10n.itemFormDescriptionLabel),
          textCapitalization: TextCapitalization.sentences,
          // Backend: description max=1000.
          inputFormatters: [LengthLimitingTextInputFormatter(1000)],
          minLines: 1,
          maxLines: 4,
          onChanged: (value) => onChanged(description: value),
        ),

        const SizedBox(height: HoomiSpacing.lg),
        SectionHeader(label: l10n.itemFormSectionPlacement),

        // Location picker (whole field is the tap target; the error shows
        // inline like any other field).
        itemFormAnchor(
          anchors,
          ItemFormField.location,
          _PickerField(
            label: l10n.itemFormLocationLabel,
            emptyLabel: l10n.itemFormNoLocationSelected,
            icon: Icons.place_outlined,
            selections: _selectedLocations(
              taxonomyState.locationTree,
              state.locationId,
            ),
            decoration: fieldDecoration(
              label: l10n.itemFormLocationLabel,
              error: errors.locationId,
            ),
            onTap: () => _showLocationPicker(context),
            onRemove: (_) => onChanged(locationId: ''),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Tags picker
        _PickerField(
          label: l10n.itemFormTagsLabel,
          emptyLabel: l10n.itemFormNoTagsSelected,
          icon: Icons.sell_outlined,
          selections: _selectedTags(taxonomyState.tags, state.tagIds),
          decoration: fieldDecoration(label: l10n.itemFormTagsLabel),
          onTap: () => _showTagPicker(context),
          onRemove: (id) => onChanged(
            tagIds: state.tagIds
                .where((value) => value != id)
                .toList(growable: false),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Parent item picker row (editable mode only)
        if (!isParentLocked)
          Semantics(
            button: true,
            label:
                '${l10n.itemFormParentItemLabel}, '
                '${state.parentName ?? l10n.itemFormParentItemHint}, '
                '${l10n.itemFormParentItemTapHint}',
            child: InkWell(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              onTap: () => _showParentPicker(context),
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                decoration: BoxDecoration(
                  color: colors.surfaceVariant,
                  border: Border.all(color: colors.outlineVariant),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                padding: const EdgeInsetsDirectional.only(
                  start: HoomiSpacing.md,
                  end: HoomiSpacing.xs,
                ),
                child: Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        Icons.account_tree_outlined,
                        size: 20,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: HoomiSpacing.sm,
                        ),
                        child: ExcludeSemantics(
                          child: Text(
                            state.parentName ?? l10n.itemFormParentItemHint,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: state.parentId != null
                                  ? null
                                  : colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (state.parentId != null)
                      IconButton(
                        icon: const Icon(Icons.close),
                        tooltip: l10n.itemFormParentItemClearTooltip,
                        onPressed: () => onChanged(clearParent: true),
                        iconSize: 20,
                      )
                    else
                      const Padding(
                        padding: EdgeInsets.all(HoomiSpacing.sm),
                        child: Icon(Icons.chevron_right, size: 20),
                      ),
                  ],
                ),
              ),
            ),
          ),

        // Sync child items locations toggle
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: hasEditableParent
              ? SwitchListTile(
                  key: const ValueKey('sync-toggle'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.itemFormSyncChildLocationsLabel),
                  subtitle: Text(l10n.itemFormSyncChildLocationsSubtitle),
                  value: state.syncChildItemsLocations,
                  onChanged: (v) => onChanged(syncChildItemsLocations: v),
                )
              : const SizedBox.shrink(key: ValueKey('sync-hidden')),
        ),
        const SizedBox(height: HoomiSpacing.sm),

        // Identification: rarely needed, so collapsed unless filled in or
        // holding an error. The key flips on error so the tile re-opens.
        ExpansionTile(
          key: ValueKey('identification-$identificationError'),
          initiallyExpanded: hasIdentification || identificationError,
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
          shape: const Border(),
          collapsedShape: const Border(),
          leading: const Icon(Icons.qr_code_2_outlined),
          title: Text(l10n.itemFormSectionIdentification),
          children: [
            itemFormAnchor(
              anchors,
              ItemFormField.assetId,
              TextFormField(
                controller: _assetIdCtrl,
                textInputAction: TextInputAction.next,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp('[0-9٠-٩۰-۹-]')),
                ],
                decoration: fieldDecoration(
                  label: l10n.itemFormAssetIdLabel,
                  hint: l10n.itemFormAssetIdNumericHint,
                  error: errors[ItemFormField.assetId],
                ),
                onChanged: (value) => onChanged(assetId: value),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _barcodeCtrl,
              textInputAction: TextInputAction.next,
              inputFormatters: [LengthLimitingTextInputFormatter(255)],
              decoration: fieldDecoration(label: l10n.itemFormBarcodeLabel),
              onChanged: (value) => onChanged(barcode: value),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _serialCtrl,
              textInputAction: TextInputAction.next,
              decoration: fieldDecoration(
                label: l10n.itemFormSerialNumberLabel,
              ),
              onChanged: (value) => onChanged(serialNumber: value),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _modelCtrl,
              textInputAction: TextInputAction.next,
              decoration: fieldDecoration(label: l10n.itemFormModelNumberLabel),
              onChanged: (value) => onChanged(modelNumber: value),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _manufacturerCtrl,
              textInputAction: TextInputAction.done,
              decoration: fieldDecoration(
                label: l10n.itemFormManufacturerLabel,
              ),
              onChanged: (value) => onChanged(manufacturer: value),
            ),
          ],
        ),
      ],
    );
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
        initialSelectedId: widget.state.locationId.isEmpty
            ? null
            : widget.state.locationId,
        onApply: (value) => widget.onChanged(locationId: value ?? ''),
      ),
    );
  }

  Future<void> _showTagPicker(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => TagMultiSelectPicker(
        initialSelectedIds: widget.state.tagIds,
        onApply: (value) => widget.onChanged(tagIds: value),
      ),
    );
  }

  Future<void> _showParentPicker(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => ItemParentPicker(
        currentParentId: widget.state.parentId,
        excludeItemId: widget.state.itemId,
        onSelect: (id, name) =>
            widget.onChanged(parentId: id, parentName: name),
      ),
    );
  }
}

/// Tappable form field showing the current selection(s) as chips. Replaces
/// `TaxonomyPickerField`, whose label + "Select" button row squeezed the
/// label at narrow widths and large text sizes.
class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.emptyLabel,
    required this.icon,
    required this.selections,
    required this.decoration,
    required this.onTap,
    required this.onRemove,
  });

  final String label;
  final String emptyLabel;
  final IconData icon;
  final List<TaxonomyPickerSelection> selections;
  final InputDecoration decoration;
  final VoidCallback onTap;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: InputDecorator(
          isEmpty: false,
          decoration: decoration.copyWith(
            prefixIcon: Icon(icon),
            suffixIcon: const Icon(Icons.chevron_right),
          ),
          child: selections.isEmpty
              ? Text(
                  emptyLabel,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              : Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    for (final item in selections)
                      InputChip(
                        label: Text(item.label),
                        visualDensity: VisualDensity.compact,
                        onDeleted: () => onRemove(item.id),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}
