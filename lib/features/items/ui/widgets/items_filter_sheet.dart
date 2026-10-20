import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../locations/ui/widgets/catalog_chips.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../../locations/ui/widgets/taxonomy_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/items_repository.dart';
import '../../models/item_models.dart';

class ItemsFilterSheet extends ConsumerStatefulWidget {
  const ItemsFilterSheet({
    super.key,
    required this.initialQuery,
    required this.onApply,
  });

  final ItemsQuery initialQuery;
  final Future<void> Function({
    required List<String> locationIds,
    required List<String> tagIds,
    required bool includeArchived,
    required PhotoFilter photoFilter,
    required int pageSize,
    required bool negateTags,
    required List<String> customFieldFilters,
    required List<String> itemTypes,
    required List<String> assignedModules,
  })
  onApply;

  @override
  ConsumerState<ItemsFilterSheet> createState() => _ItemsFilterSheetState();
}

class _ItemsFilterSheetState extends ConsumerState<ItemsFilterSheet> {
  late List<String> _locationIds;
  late List<String> _tagIds;
  late bool _includeArchived;
  late PhotoFilter _photoFilter;
  late int _pageSize;
  late bool _negateTags;
  late List<String> _itemTypes;
  late List<String> _assignedModules;
  List<({String fieldName, String value})> _customFieldFilters = [];
  List<String> _availableFieldNames = [];
  bool _fieldsLoading = false;
  final List<TextEditingController> _valueControllers = [];

  @override
  void initState() {
    super.initState();
    _locationIds = [...widget.initialQuery.locationIds];
    _tagIds = [...widget.initialQuery.tagIds];
    _includeArchived = widget.initialQuery.includeArchived;
    _photoFilter = widget.initialQuery.photoFilter;
    _pageSize = widget.initialQuery.pageSize;
    _negateTags = widget.initialQuery.negateTags;
    _itemTypes = [...widget.initialQuery.itemTypes];
    _assignedModules = [...widget.initialQuery.assignedModules];
    _customFieldFilters = widget.initialQuery.customFieldFilters.map((s) {
      final idx = s.indexOf('=');
      if (idx < 0) return (fieldName: s, value: '');
      return (fieldName: s.substring(0, idx), value: s.substring(idx + 1));
    }).toList();
    for (final f in _customFieldFilters) {
      _valueControllers.add(TextEditingController(text: f.value));
    }
    _loadFieldNames();
  }

  @override
  void dispose() {
    for (final c in _valueControllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _loadFieldNames() async {
    setState(() => _fieldsLoading = true);
    try {
      final names = await ref
          .read(itemsRepositoryProvider)
          .fetchCustomFieldNames();
      if (mounted) {
        setState(() {
          _availableFieldNames = names;
          _fieldsLoading = false;
        });
      }
    } catch (e) {
      printLog('[ItemsFilterSheet] _loadFieldNames: $e');
      if (mounted) setState(() => _fieldsLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, viewInsets.bottom + 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.itemsFilterTitle,
              style: hText(context, 22, weight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            TaxonomyPickerField(
              label: l10n.itemsLocationIdsLabel,
              emptyLabel: l10n.itemsNoLocations,
              selectedItems: _locationSelections(taxonomyState),
              onOpenPicker: () => _showLocationPicker(context, l10n),
              onRemove: (id) => setState(() {
                _locationIds = _locationIds
                    .where((value) => value != id)
                    .toList(growable: false);
              }),
            ),
            const SizedBox(height: 12),
            TaxonomyPickerField(
              label: l10n.itemsTagIdsLabel,
              emptyLabel: l10n.itemsNoTags,
              selectedItems: _tagSelections(taxonomyState),
              onOpenPicker: () => _showTagPicker(context, l10n),
              onRemove: (id) => setState(() {
                _tagIds = _tagIds
                    .where((value) => value != id)
                    .toList(growable: false);
              }),
            ),
            _toggleRow(
              context,
              l10n.itemsExcludeSelectedTags,
              _negateTags,
              (v) => setState(() => _negateTags = v),
            ),
            const SizedBox(height: 8),
            CatalogChips(
              itemTypes: _itemTypes,
              assignedModules: _assignedModules,
              onItemTypesChanged: (v) => setState(() => _itemTypes = v),
              onAssignedModulesChanged: (v) =>
                  setState(() => _assignedModules = v),
            ),
            // Custom field filter rows
            for (var i = 0; i < _customFieldFilters.length; i++)
              _buildCustomFieldRow(context, l10n, i),
            HButton.ghost(
              icon: Icons.add_rounded,
              label: l10n.itemsAddCustomFieldFilter,
              onPressed: () => setState(() {
                _customFieldFilters.add((fieldName: '', value: ''));
                _valueControllers.add(TextEditingController());
              }),
            ),
            _toggleRow(
              context,
              l10n.itemsIncludeArchived,
              _includeArchived,
              (v) => setState(() => _includeArchived = v),
            ),
            SecTitle(title: l10n.itemsPhotoFilterLabel),
            // Wrapping chips instead of a segmented control: three equal
            // segments at 320dp / 2x text broke labels one letter per line.
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (value, label) in [
                  (PhotoFilter.any, l10n.itemsPhotoFilterAny),
                  (PhotoFilter.withPhoto, l10n.itemsHasPhotos),
                  (PhotoFilter.withoutPhoto, l10n.itemsWithoutPhotos),
                ])
                  HChip(
                    label: label,
                    selected: _photoFilter == value,
                    onTap: () => setState(() => _photoFilter = value),
                  ),
              ],
            ),
            SecTitle(title: l10n.itemsPerPageLabel),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final value in const [25, 50, 100])
                  HChip(
                    label: '$value',
                    selected: _pageSize == value,
                    onTap: () => setState(() => _pageSize = value),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            // OverflowBar stacks the buttons when they don't fit side by
            // side (German at 2x text) instead of squeezing the labels.
            OverflowBar(
              alignment: MainAxisAlignment.end,
              spacing: 8,
              overflowSpacing: 8,
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                HButton.ghost(
                  label: l10n.itemsListFilterReset,
                  onPressed: _reset,
                ),
                HButton(
                  icon: Icons.check_rounded,
                  label: l10n.itemsApplyFilters,
                  onPressed: _apply,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Label + [HToggle] (44 px hit area); the whole row toggles too.
  Widget _toggleRow(
    BuildContext context,
    String label,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return InkWell(
      onTap: () => onChanged(!value),
      excludeFromSemantics: true,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(child: Text(label, style: hText(context, 15.5))),
            const SizedBox(width: 12),
            HToggle(value: value, onChanged: onChanged, semanticLabel: label),
          ],
        ),
      ),
    );
  }

  void _reset() {
    setState(() {
      _locationIds = const <String>[];
      _tagIds = const <String>[];
      _includeArchived = false;
      _photoFilter = PhotoFilter.any;
      _pageSize = 25;
      _negateTags = false;
      _itemTypes = const <String>[];
      _assignedModules = const <String>[];
      _customFieldFilters = [];
      for (final c in _valueControllers) {
        c.dispose();
      }
      _valueControllers.clear();
    });
  }

  /// Closes first, then applies: the list shows its own loading state, and
  /// the sheet no longer sits there unresponsive for the whole request (and
  /// then closes anyway when it fails).
  void _apply() {
    final apply = widget.onApply;
    final filters = _customFieldFilters
        .where((f) => f.fieldName.isNotEmpty)
        .map((f) => '${f.fieldName}=${f.value}')
        .toList(growable: false);
    Navigator.of(context).pop();
    apply(
      locationIds: _locationIds,
      tagIds: _tagIds,
      includeArchived: _includeArchived,
      photoFilter: _photoFilter,
      pageSize: _pageSize,
      negateTags: _negateTags,
      customFieldFilters: filters,
      itemTypes: _itemTypes,
      assignedModules: _assignedModules,
    );
  }

  Widget _buildCustomFieldRow(
    BuildContext context,
    AppLocalizations l10n,
    int index,
  ) {
    final filter = _customFieldFilters[index];
    final valueCtrl = _valueControllers[index];
    // Name on its own line with the remove button, value underneath: two
    // fields side by side left ~100dp each at 320dp.
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: _fieldsLoading
                    ? const LinearProgressIndicator()
                    : DropdownButtonFormField<String>(
                        isExpanded: true,
                        initialValue:
                            _availableFieldNames.contains(filter.fieldName)
                            ? filter.fieldName
                            : null,
                        decoration: InputDecoration(
                          labelText: l10n.itemsCustomFieldName,
                        ),
                        items: _availableFieldNames
                            .map(
                              (name) => DropdownMenuItem(
                                value: name,
                                child: Text(
                                  name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(growable: false),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _customFieldFilters[index] = (
                                fieldName: val,
                                value: _valueControllers[index].text,
                              );
                            });
                          }
                        },
                      ),
              ),
              const SizedBox(width: 8),
              HIconButton(
                icon: Icons.close_rounded,
                label: l10n.itemsListRemoveFieldFilter,
                onPressed: () => setState(() {
                  _customFieldFilters.removeAt(index);
                  _valueControllers.removeAt(index).dispose();
                }),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // HField's hint goes away once typed; keep the name for a11y.
          Semantics(
            label: l10n.itemsCustomFieldValue,
            child: HField(
              controller: valueCtrl,
              hint: l10n.itemsCustomFieldValue,
              onChanged: (val) {
                // Read the current entry: `filter` was captured at build time
                // and would overwrite a field name picked after this build.
                _customFieldFilters[index] = (
                  fieldName: _customFieldFilters[index].fieldName,
                  value: val,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<TaxonomyPickerSelection> _locationSelections(TaxonomyState state) {
    final labelsById = <String, String>{};

    void buildLocationMap(List<LocationTreeNode> nodes) {
      for (final node in nodes) {
        labelsById[node.id] = node.name;
        buildLocationMap(node.children);
      }
    }

    buildLocationMap(state.locationTree);

    return _locationIds
        .map(
          (id) => TaxonomyPickerSelection(
            id: id,
            label: labelsById[id] ?? id,
            isStale: !labelsById.containsKey(id),
          ),
        )
        .toList(growable: false);
  }

  List<TaxonomyPickerSelection> _tagSelections(TaxonomyState state) {
    final labelsById = {for (final tag in state.tags) tag.id: tag.name};

    return _tagIds
        .map(
          (id) => TaxonomyPickerSelection(
            id: id,
            label: labelsById[id] ?? id,
            isStale: !labelsById.containsKey(id),
          ),
        )
        .toList(growable: false);
  }

  Future<void> _showLocationPicker(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => LocationMultiSelectPicker(
        initialSelectedIds: _locationIds,
        title: l10n.itemsLocationIdsLabel,
        applyLabel: l10n.itemsApplyFilters,
        onApply: (ids) => setState(() => _locationIds = ids),
      ),
    );
  }

  Future<void> _showTagPicker(BuildContext context, AppLocalizations l10n) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => TagMultiSelectPicker(
        initialSelectedIds: _tagIds,
        title: l10n.itemsTagIdsLabel,
        applyLabel: l10n.itemsApplyFilters,
        onApply: (ids) => setState(() => _tagIds = ids),
      ),
    );
  }
}
