import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ActiveFilterChips extends ConsumerWidget {
  const ActiveFilterChips({
    super.key,
    required this.query,
    required this.onRemoveLocation,
    required this.onRemoveTag,
    required this.onClearAll,
    this.onRemoveCustomFieldFilter,
    this.onToggleNegateTags,
  });

  final ItemsQuery query;
  final ValueChanged<String> onRemoveLocation;
  final ValueChanged<String> onRemoveTag;
  final VoidCallback onClearAll;
  final ValueChanged<String>? onRemoveCustomFieldFilter;
  final VoidCallback? onToggleNegateTags;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final locationNames = _locationNames(taxonomyState.locationTree);
    final tagNames = {
      for (final tag in taxonomyState.tags) tag.id: tag.name,
    };
    final chips = <Widget>[
      for (final locationId in query.locationIds)
        InputChip(
          label: Text(
            '${l10n.itemsLocationChipPrefix}: ${locationNames[locationId] ?? locationId}',
          ),
          tooltip: locationNames.containsKey(locationId) ? locationId : null,
          onDeleted: () => onRemoveLocation(locationId),
        ),
      for (final tagId in query.tagIds)
        InputChip(
          label: Text(
            query.negateTags
                ? 'NOT: ${tagNames[tagId] ?? tagId}'
                : '${l10n.itemsTagChipPrefix}: ${tagNames[tagId] ?? tagId}',
          ),
          tooltip: tagNames.containsKey(tagId) ? tagId : null,
          onDeleted: () => onRemoveTag(tagId),
        ),
      for (final filter in query.customFieldFilters)
        InputChip(
          label: Text(filter),
          onDeleted: onRemoveCustomFieldFilter != null
              ? () => onRemoveCustomFieldFilter!(filter)
              : null,
        ),
      if (query.includeArchived)
        const InputChip(label: Text('Archived'), onDeleted: null),
      if (query.photoFilter == PhotoFilter.withPhoto)
        InputChip(label: Text(l10n.itemsHasPhotos), onDeleted: onClearAll),
      if (query.photoFilter == PhotoFilter.withoutPhoto)
        InputChip(label: Text(l10n.itemsWithoutPhotos), onDeleted: onClearAll),
      if (query.pageSize != 25)
        InputChip(
          label: Text(l10n.itemsPerPageValue(query.pageSize)),
          onDeleted: onClearAll,
        ),
      if (query.sort != ItemsSort.newest)
        InputChip(
          label: Text(_sortLabel(l10n, query.sort)),
          onDeleted: onClearAll,
        ),
    ];

    if (chips.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        ...chips,
        ActionChip(
          label: Text(l10n.itemsClearAllFilters),
          onPressed: onClearAll,
        ),
      ],
    );
  }

  String _sortLabel(AppLocalizations l10n, ItemsSort sort) => switch (sort) {
    ItemsSort.newest => l10n.itemsSortNewest,
    ItemsSort.updated => l10n.itemsSortUpdated,
    ItemsSort.name => l10n.itemsSortName,
    ItemsSort.valueHigh => l10n.itemsSortValueHigh,
    ItemsSort.valueLow => l10n.itemsSortValueLow,
  };

  Map<String, String> _locationNames(List<LocationTreeNode> nodes) {
    final names = <String, String>{};

    void visit(List<LocationTreeNode> tree) {
      for (final node in tree) {
        names[node.id] = node.name;
        visit(node.children);
      }
    }

    visit(nodes);
    return names;
  }
}
