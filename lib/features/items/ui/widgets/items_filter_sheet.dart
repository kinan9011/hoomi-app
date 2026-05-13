import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../../locations/ui/widgets/taxonomy_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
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

  @override
  void initState() {
    super.initState();
    _locationIds = [...widget.initialQuery.locationIds];
    _tagIds = [...widget.initialQuery.tagIds];
    _includeArchived = widget.initialQuery.includeArchived;
    _photoFilter = widget.initialQuery.photoFilter;
    _pageSize = widget.initialQuery.pageSize;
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
    final labelsById = {
      for (final tag in state.tags) tag.id: tag.name,
    };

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
