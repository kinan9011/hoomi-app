import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../locations/ui/widgets/location_form_sheet.dart';
import '../../../locations/ui/widgets/location_permissions.dart';
import '../../../locations/ui/widgets/room_identity.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../../locations/ui/widgets/taxonomy_picker_field.dart'
    show TaxonomyPickerSelection;
import '../../../tags/models/tag_models.dart';
import '../../data/item_form_controller.dart';
import 'item_form_advanced_sections.dart';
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

/// Keeps a [TextEditingController] in step with form state that changed
/// outside the field (async load, receipt OCR, stepper buttons).
void _syncText(TextEditingController controller, String next) {
  if (controller.text != next) {
    controller.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: next.length),
    );
  }
}

/// "↳" that points into the content in both reading directions.
IconData _subPlaceIcon(BuildContext context) =>
    Directionality.of(context) == TextDirection.rtl
    ? Icons.subdirectory_arrow_left_rounded
    : Icons.subdirectory_arrow_right_rounded;

/// Question-style label (`ItemNew` `lbl`, `hoomi-screens1.jsx:132`).
class _Question extends StatelessWidget {
  const _Question(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(4, 22, 4, 8),
    child: Semantics(
      header: true,
      child: Text(text, style: hText(context, 14.5, weight: FontWeight.w800)),
    ),
  );
}

/// Danger text row with an error icon (`hoomi-screens1.jsx:142`).
class _ErrorRow extends StatelessWidget {
  const _ErrorRow(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final danger = context.glass.danger;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(6, 8, 6, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.error_rounded, size: 18, color: danger.fg),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                text,
                style: hText(
                  context,
                  14,
                  weight: FontWeight.w700,
                  color: danger.fg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pill decoration in the [HField] look for text fields that need
/// formatters / length limits HField doesn't take.
InputDecoration _pillDecoration(
  BuildContext context, {
  String? hint,
  Widget? prefix,
}) {
  final g = context.glass;
  final pill = OutlineInputBorder(
    borderRadius: BorderRadius.circular(999),
    borderSide: BorderSide(color: g.hair),
  );
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: g.field,
    constraints: const BoxConstraints(minHeight: 52),
    contentPadding: const EdgeInsetsDirectional.fromSTEB(18, 15, 18, 15),
    prefixIcon: prefix,
    prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
    border: pill,
    enabledBorder: pill,
    focusedBorder: pill.copyWith(
      borderSide: BorderSide(color: g.accent, width: 1.5),
    ),
  );
}

/// Banner "Sub-item of: {parent}" when the parent comes from the route.
class ItemFormParentBanner extends StatelessWidget {
  const ItemFormParentBanner({super.key, required this.state});
  final ItemFormState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = l10n.itemFormLockedParentBanner(
      state.parentName ?? state.args.parentId ?? '',
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 14, 10),
        child: Semantics(
          label: text,
          excludeSemantics: true,
          child: Row(
            children: [
              Icon(
                _subPlaceIcon(context),
                size: 18,
                color: context.glass.inkMuted,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  text,
                  style: hText(context, 14, weight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Signature shared by [ItemFormFields] and [ItemFormDetailFields].
typedef ItemFormFieldsChanged =
    void Function({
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
    });

/// The always-visible part of the form (`ItemNew`): name, room / spot chips,
/// quantity stepper and value.
class ItemFormFields extends ConsumerStatefulWidget {
  const ItemFormFields({
    super.key,
    required this.state,
    required this.onChanged,
    this.errorAnchors,
  });

  final ItemFormState state;
  final Map<ItemFormField, GlobalKey>? errorAnchors;
  final ItemFormFieldsChanged onChanged;

  @override
  ConsumerState<ItemFormFields> createState() => _ItemFormFieldsState();
}

class _ItemFormFieldsState extends ConsumerState<ItemFormFields> {
  // TextFormField ignores initialValue changes after it is mounted, so the
  // fields follow state through controllers.
  late final TextEditingController _nameCtrl;
  late final TextEditingController _quantityCtrl;
  late final TextEditingController _valueCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.state.name);
    _quantityCtrl = TextEditingController(text: widget.state.quantityText);
    _valueCtrl = TextEditingController(text: widget.state.valueText);
  }

  @override
  void didUpdateWidget(covariant ItemFormFields oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncText(_nameCtrl, widget.state.name);
    _syncText(_quantityCtrl, widget.state.quantityText);
    _syncText(_valueCtrl, widget.state.valueText);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _quantityCtrl.dispose();
    _valueCtrl.dispose();
    super.dispose();
  }

  Future<void> _showLocationPicker() {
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

  /// Creates a place inside [roomId] with the locations form and selects
  /// it. The sheet only reports success, so the new id is the child that
  /// wasn't there before.
  Future<void> _newSpot(String roomId) async {
    Set<String> childIds() {
      for (final room in ref.read(taxonomyControllerProvider).locationTree) {
        if (room.id == roomId) return {for (final c in room.children) c.id};
      }
      return const {};
    }

    final before = childIds();
    final created = await LocationFormSheet.show(
      context,
      initialParentId: roomId,
    );
    if (!created || !mounted) return;
    var added = childIds().difference(before);
    if (added.isEmpty) {
      await ref.read(taxonomyControllerProvider.notifier).refresh();
      if (!mounted) return;
      added = childIds().difference(before);
    }
    if (added.isNotEmpty) widget.onChanged(locationId: added.first);
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final onChanged = widget.onChanged;
    final anchors = widget.errorAnchors;
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final errors = state.validationErrors;
    final taxonomy = ref.watch(taxonomyControllerProvider);

    final nameError = switch (errors.name) {
      ItemFormValidationError.requiredName => l10n.itemFormNameRequired,
      final other => itemFormErrorText(l10n, other),
    };

    final quantity =
        parseItemFormWholeNumber(
          state.quantityText,
          Localizations.localeOf(context).toString(),
        ) ??
        0;
    final quantityField = itemFormAnchor(
      anchors,
      ItemFormField.quantity,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Question(l10n.itemFormHowMany),
          // HStepper look with a typeable number: counts like 500 screws
          // must not need 500 taps.
          Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: g.field,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: g.hair),
            ),
            child: Row(
              children: [
                HIconButton(
                  icon: Icons.remove_rounded,
                  label: l10n.decreaseQuantityTooltip,
                  size: 42,
                  onPressed: quantity <= 0
                      ? null
                      : () => onChanged(quantityText: '${quantity - 1}'),
                ),
                Expanded(
                  child: TextFormField(
                    controller: _quantityCtrl,
                    textAlign: TextAlign.center,
                    keyboardType: const TextInputType.numberWithOptions(),
                    textInputAction: TextInputAction.next,
                    inputFormatters: [itemFormWholeNumberFormatter],
                    style: hText(context, 18, weight: FontWeight.w800),
                    decoration: InputDecoration(
                      isDense: true,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      hintText: l10n.itemFormQuantityLabel,
                    ),
                    onChanged: (value) => onChanged(quantityText: value),
                  ),
                ),
                HIconButton(
                  icon: Icons.add_rounded,
                  label: l10n.increaseQuantityTooltip,
                  size: 42,
                  onPressed: () => onChanged(quantityText: '${quantity + 1}'),
                ),
              ],
            ),
          ),
          if (itemFormErrorText(l10n, errors.quantity) case final e?)
            _ErrorRow(e),
        ],
      ),
    );

    final symbol = NumberFormat.simpleCurrency(
      locale: Localizations.localeOf(context).toLanguageTag(),
    ).currencySymbol;
    final valueField = itemFormAnchor(
      anchors,
      ItemFormField.value,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Question(l10n.itemFormWorthOptional),
          TextFormField(
            controller: _valueCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            inputFormatters: [itemFormAmountFormatter],
            style: hText(context, 16),
            decoration: _pillDecoration(
              context,
              hint: l10n.itemFormPurchasePriceLabel,
              prefix: Padding(
                padding: const EdgeInsetsDirectional.only(start: 18, end: 4),
                child: Text(
                  symbol,
                  style: hText(
                    context,
                    16,
                    weight: FontWeight.w700,
                    color: g.inkMuted,
                  ),
                ),
              ),
            ),
            onChanged: (value) => onChanged(valueText: value),
          ),
          if (itemFormErrorText(l10n, errors.value) case final e?) _ErrorRow(e),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Question(l10n.itemFormWhatIsIt),
        itemFormAnchor(
          anchors,
          ItemFormField.name,
          // The hint disappears once typed into: keep a name for readers.
          Semantics(
            label: l10n.itemNameLabel,
            child: TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              // Backend: name max=255.
              inputFormatters: [LengthLimitingTextInputFormatter(255)],
              style: hText(context, 16),
              decoration: _pillDecoration(context, hint: l10n.itemFormNameHint),
              onChanged: (value) => onChanged(name: value),
            ),
          ),
        ),
        if (nameError != null) _ErrorRow(nameError),

        itemFormAnchor(
          anchors,
          ItemFormField.location,
          _place(context, l10n, taxonomy, state),
        ),

        // Quantity + value side by side when both fit with their labels;
        // stacked otherwise (narrow phones, large text).
        LayoutBuilder(
          builder: (context, constraints) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            if (constraints.maxWidth / scale < 300) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [quantityField, valueField],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: quantityField),
                const SizedBox(width: 12),
                Expanded(child: valueField),
              ],
            );
          },
        ),
      ],
    );
  }

  /// "Which room?" chips (top-level locations) and "Where in the {room}?"
  /// chips (that room's direct children). Deeper places come from "Other
  /// place…" and show as their own selected chip.
  Widget _place(
    BuildContext context,
    AppLocalizations l10n,
    TaxonomyState taxonomy,
    ItemFormState state,
  ) {
    final locationId = state.locationId;
    final current = roomFor(taxonomy, locationId.isEmpty ? null : locationId);
    final room = current?.room;
    final place = current?.place;
    final deep =
        place != null &&
        !current!.isRoom &&
        !room!.children.any((c) => c.id == place.id);
    final error = itemFormErrorText(l10n, state.validationErrors.locationId);

    Widget chip(Widget child) => Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 240),
        child: child,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Question(l10n.itemFormWhichRoom),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            children: [
              for (final r in taxonomy.locationTree)
                chip(
                  HChip(
                    label: r.name,
                    icon: kRoomIcon,
                    selected: room?.id == r.id,
                    onTap: () => widget.onChanged(locationId: r.id),
                  ),
                ),
              chip(
                HChip(
                  label: l10n.itemFormOtherPlace,
                  icon: Icons.more_horiz_rounded,
                  // A location the loaded tree doesn't know (yet).
                  selected: locationId.isNotEmpty && current == null,
                  onTap: _showLocationPicker,
                ),
              ),
            ],
          ),
        ),
        if (room != null) ...[
          _Question(l10n.itemFormWhereInRoom(room.name)),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (deep)
                HChip(
                  label: place.name,
                  icon: _subPlaceIcon(context),
                  selected: true,
                  onTap: _showLocationPicker,
                ),
              for (final LocationTreeNode spot in room.children)
                HChip(
                  label: spot.name,
                  selected: place?.id == spot.id,
                  // Tapping the selected spot puts the item in the room.
                  onTap: () => widget.onChanged(
                    locationId: place?.id == spot.id ? room.id : spot.id,
                  ),
                ),
              if (canLocationAction(ref, LocationPerms.create))
                HChip(
                  label: l10n.itemFormNewSpot,
                  icon: Icons.add_rounded,
                  onTap: () => _newSpot(room.id),
                ),
            ],
          ),
        ],
        if (error != null) _ErrorRow(error),
      ],
    );
  }
}

/// The "More details" sections that edit basic fields: condition, item
/// type, description, tags, parent item and identification.
class ItemFormDetailFields extends ConsumerStatefulWidget {
  const ItemFormDetailFields({
    super.key,
    required this.state,
    required this.onChanged,
    this.errorAnchors,
  });

  final ItemFormState state;
  final Map<ItemFormField, GlobalKey>? errorAnchors;
  final ItemFormFieldsChanged onChanged;

  @override
  ConsumerState<ItemFormDetailFields> createState() =>
      _ItemFormDetailFieldsState();
}

class _ItemFormDetailFieldsState extends ConsumerState<ItemFormDetailFields> {
  late final TextEditingController _assetIdCtrl;
  late final TextEditingController _descriptionCtrl;
  late final TextEditingController _barcodeCtrl;
  late final TextEditingController _serialCtrl;
  late final TextEditingController _modelCtrl;
  late final TextEditingController _manufacturerCtrl;
  late final TextEditingController _thresholdCtrl;

  @override
  void initState() {
    super.initState();
    final s = widget.state;
    _assetIdCtrl = TextEditingController(text: s.assetId);
    _descriptionCtrl = TextEditingController(text: s.description);
    _barcodeCtrl = TextEditingController(text: s.barcode);
    _serialCtrl = TextEditingController(text: s.serialNumber);
    _modelCtrl = TextEditingController(text: s.modelNumber);
    _manufacturerCtrl = TextEditingController(text: s.manufacturer);
    _thresholdCtrl = TextEditingController(text: s.lowStockThresholdText);
  }

  @override
  void didUpdateWidget(covariant ItemFormDetailFields oldWidget) {
    super.didUpdateWidget(oldWidget);
    final s = widget.state;
    _syncText(_assetIdCtrl, s.assetId);
    _syncText(_descriptionCtrl, s.description);
    _syncText(_barcodeCtrl, s.barcode);
    _syncText(_serialCtrl, s.serialNumber);
    _syncText(_modelCtrl, s.modelNumber);
    _syncText(_manufacturerCtrl, s.manufacturer);
    _syncText(_thresholdCtrl, s.lowStockThresholdText);
  }

  @override
  void dispose() {
    _assetIdCtrl.dispose();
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
    final g = context.glass;
    final errors = state.validationErrors;
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final filled = itemFormFilledCounts(state);
    const gap = SizedBox(height: HoomiSpacing.md);

    // Locked parent: args.parentId is pre-filled — banner, no picker row.
    final isParentLocked = state.args.parentId != null;
    final hasEditableParent =
        !isParentLocked && state.parentId != null && state.parentId!.isNotEmpty;
    final isConsumable = state.itemType == 'consumable';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ItemFormSection(
          id: 'condition',
          icon: Icons.grade_outlined,
          title: l10n.itemFormConditionLabel,
          filled: filled['condition']!,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (value, label) in [
                  ('new', l10n.itemConditionNew),
                  ('good', l10n.itemConditionGood),
                  ('fair', l10n.itemConditionFair),
                  ('poor', l10n.itemConditionPoor),
                ])
                  HChip(
                    label: label,
                    selected: state.condition.toLowerCase() == value,
                    onTap: () => onChanged(
                      condition: state.condition.toLowerCase() == value
                          ? ''
                          : value,
                    ),
                  ),
              ],
            ),
          ],
        ),

        ItemFormSection(
          id: 'type',
          icon: Icons.category_outlined,
          title: l10n.itemFormTypeLabel,
          filled: filled['type']!,
          hasError: errors[ItemFormField.lowStockThreshold] != null,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (value, label) in [
                  ('durable', l10n.itemFormTypeDurable),
                  ('consumable', l10n.itemFormTypeConsumable),
                ])
                  HChip(
                    label: label,
                    selected: state.itemType == value,
                    onTap: () => onChanged(itemType: value),
                  ),
              ],
            ),
            if (isConsumable) ...[
              gap,
              itemFormAnchor(
                anchors,
                ItemFormField.lowStockThreshold,
                TextFormField(
                  controller: _thresholdCtrl,
                  keyboardType: const TextInputType.numberWithOptions(),
                  textInputAction: TextInputAction.next,
                  inputFormatters: [itemFormWholeNumberFormatter],
                  decoration: InputDecoration(
                    labelText: l10n.itemFormLowStockThresholdLabel,
                    errorText: itemFormErrorText(
                      l10n,
                      errors[ItemFormField.lowStockThreshold],
                    ),
                    errorMaxLines: 3,
                  ),
                  onChanged: (value) => onChanged(lowStockThresholdText: value),
                ),
              ),
            ],
          ],
        ),

        ItemFormSection(
          id: 'description',
          icon: Icons.subject_rounded,
          title: l10n.itemFormDescriptionLabel,
          filled: filled['description']!,
          children: [
            TextFormField(
              controller: _descriptionCtrl,
              decoration: InputDecoration(
                labelText: l10n.itemFormDescriptionLabel,
              ),
              textCapitalization: TextCapitalization.sentences,
              // Backend: description max=1000.
              inputFormatters: [LengthLimitingTextInputFormatter(1000)],
              minLines: 2,
              maxLines: 5,
              onChanged: (value) => onChanged(description: value),
            ),
          ],
        ),

        ItemFormSection(
          id: 'tags',
          icon: Icons.sell_outlined,
          title: l10n.itemFormTagsLabel,
          filled: filled['tags']!,
          children: [
            _PickerField(
              label: l10n.itemFormTagsLabel,
              emptyLabel: l10n.itemFormNoTagsSelected,
              icon: Icons.sell_outlined,
              selections: _selectedTags(taxonomyState.tags, state.tagIds),
              onTap: () => _showTagPicker(context),
              onRemove: (id) => onChanged(
                tagIds: state.tagIds
                    .where((value) => value != id)
                    .toList(growable: false),
              ),
            ),
          ],
        ),

        if (!isParentLocked)
          ItemFormSection(
            id: 'parent',
            icon: Icons.account_tree_outlined,
            title: l10n.itemFormParentItemLabel,
            filled: filled['parent']!,
            children: [
              Semantics(
                button: true,
                label:
                    '${l10n.itemFormParentItemLabel}, '
                    '${state.parentName ?? l10n.itemFormParentItemHint}, '
                    '${l10n.itemFormParentItemTapHint}',
                child: Pressable(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => _showParentPicker(context),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 52),
                    decoration: BoxDecoration(
                      color: g.field,
                      border: Border.all(color: g.hair),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    padding: const EdgeInsetsDirectional.only(
                      start: HoomiSpacing.md,
                      end: HoomiSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.account_tree_outlined,
                          size: 20,
                          color: g.inkMuted,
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
                                style: hText(
                                  context,
                                  15,
                                  color: state.parentId != null
                                      ? null
                                      : g.inkMuted,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (state.parentId != null)
                          IconButton(
                            icon: const Icon(Icons.close_rounded),
                            tooltip: l10n.itemFormParentItemClearTooltip,
                            onPressed: () => onChanged(clearParent: true),
                            iconSize: 20,
                          )
                        else
                          const Padding(
                            padding: EdgeInsets.all(HoomiSpacing.sm),
                            child: Icon(Icons.chevron_right_rounded, size: 20),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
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
            ],
          ),

        ItemFormSection(
          id: 'identification',
          icon: Icons.qr_code_2_outlined,
          title: l10n.itemFormSectionIdentification,
          filled: filled['identification']!,
          hasError: errors[ItemFormField.assetId] != null,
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
                decoration: InputDecoration(
                  labelText: l10n.itemFormAssetIdLabel,
                  hintText: l10n.itemFormAssetIdNumericHint,
                  errorText: itemFormErrorText(
                    l10n,
                    errors[ItemFormField.assetId],
                  ),
                  errorMaxLines: 3,
                ),
                onChanged: (value) => onChanged(assetId: value),
              ),
            ),
            gap,
            TextFormField(
              controller: _barcodeCtrl,
              textInputAction: TextInputAction.next,
              inputFormatters: [LengthLimitingTextInputFormatter(255)],
              decoration: InputDecoration(labelText: l10n.itemFormBarcodeLabel),
              onChanged: (value) => onChanged(barcode: value),
            ),
            gap,
            TextFormField(
              controller: _serialCtrl,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.itemFormSerialNumberLabel,
              ),
              onChanged: (value) => onChanged(serialNumber: value),
            ),
            gap,
            TextFormField(
              controller: _modelCtrl,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.itemFormModelNumberLabel,
              ),
              onChanged: (value) => onChanged(modelNumber: value),
            ),
            gap,
            TextFormField(
              controller: _manufacturerCtrl,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: l10n.itemFormManufacturerLabel,
              ),
              onChanged: (value) => onChanged(manufacturer: value),
            ),
          ],
        ),
      ],
    );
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

/// Tappable field showing the current selections as removable chips.
class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.emptyLabel,
    required this.icon,
    required this.selections,
    required this.onTap,
    required this.onRemove,
  });

  final String label;
  final String emptyLabel;
  final IconData icon;
  final List<TaxonomyPickerSelection> selections;
  final VoidCallback onTap;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: InputDecorator(
          isEmpty: false,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            suffixIcon: const Icon(Icons.chevron_right_rounded),
          ),
          child: selections.isEmpty
              ? Text(emptyLabel, style: hText(context, 15, color: g.inkMuted))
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
