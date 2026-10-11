import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/loading_view.dart';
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
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.itemsFilterTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.md),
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
            const SizedBox(height: HoomiSpacing.md),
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
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.itemsExcludeSelectedTags),
              value: _negateTags,
              onChanged: (v) => setState(() => _negateTags = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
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
            TextButton.icon(
              icon: const Icon(Icons.add),
              label: Text(l10n.itemsAddCustomFieldFilter),
              onPressed: () => setState(() {
                _customFieldFilters.add((fieldName: '', value: ''));
                _valueControllers.add(TextEditingController());
              }),
            ),
            const SizedBox(height: HoomiSpacing.md),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.itemsIncludeArchived),
              value: _includeArchived,
              onChanged: (value) => setState(() => _includeArchived = value),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.itemsPhotoFilterLabel,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SegmentedButton<PhotoFilter>(
              segments: [
                ButtonSegment(
                  value: PhotoFilter.any,
                  label: Text(l10n.itemsPhotoFilterAny),
                ),
                ButtonSegment(
                  value: PhotoFilter.withPhoto,
                  label: Text(l10n.itemsHasPhotos),
                ),
                ButtonSegment(
                  value: PhotoFilter.withoutPhoto,
                  label: Text(l10n.itemsWithoutPhotos),
                ),
              ],
              selected: {_photoFilter},
              onSelectionChanged: (values) {
                setState(() => _photoFilter = values.single);
              },
            ),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<int>(
              initialValue: _pageSize,
              decoration: InputDecoration(labelText: l10n.itemsPerPageLabel),
              items: const [25, 50, 100]
                  .map(
                    (value) =>
                        DropdownMenuItem(value: value, child: Text('$value')),
                  )
                  .toList(growable: false),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _pageSize = value);
                }
              },
            ),
            const SizedBox(height: HoomiSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () async {
                  await widget.onApply(
                    locationIds: _locationIds,
                    tagIds: _tagIds,
                    includeArchived: _includeArchived,
                    photoFilter: _photoFilter,
                    pageSize: _pageSize,
                    negateTags: _negateTags,
                    customFieldFilters: _customFieldFilters
                        .where((f) => f.fieldName.isNotEmpty)
                        .map((f) => '${f.fieldName}=${f.value}')
                        .toList(growable: false),
                    itemTypes: _itemTypes,
                    assignedModules: _assignedModules,
                  );
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
                icon: const Icon(Icons.check),
                label: Text(l10n.itemsApplyFilters),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomFieldRow(
    BuildContext context,
    AppLocalizations l10n,
    int index,
  ) {
    final filter = _customFieldFilters[index];
    final valueCtrl = _valueControllers[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: _fieldsLoading
                ? const LoadingView()
                : DropdownButtonFormField<String>(
                    initialValue: filter.fieldName.isNotEmpty
                        ? filter.fieldName
                        : null,
                    decoration: InputDecoration(
                      labelText: l10n.itemsCustomFieldName,
                    ),
                    items: _availableFieldNames
                        .map(
                          (name) =>
                              DropdownMenuItem(value: name, child: Text(name)),
                        )
                        .toList(growable: false),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _customFieldFilters[index] = (
                            fieldName: val,
                            value: filter.value,
                          );
                        });
                      }
                    },
                  ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: TextField(
              controller: valueCtrl,
              decoration: InputDecoration(
                labelText: l10n.itemsCustomFieldValue,
              ),
              onChanged: (val) {
                _customFieldFilters[index] = (
                  fieldName: filter.fieldName,
                  value: val,
                );
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => setState(() {
              _customFieldFilters.removeAt(index);
              _valueControllers.removeAt(index).dispose();
            }),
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
