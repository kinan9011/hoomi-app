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
    this.onClearArchived,
    this.onClearPhotoFilter,
    this.onResetPageSize,
    this.onResetSort,
    this.onRemoveItemType,
    this.onRemoveModule,
  });

  final ItemsQuery query;
  final ValueChanged<String> onRemoveLocation;
  final ValueChanged<String> onRemoveTag;
  final VoidCallback onClearAll;
  final ValueChanged<String>? onRemoveCustomFieldFilter;
  final VoidCallback? onToggleNegateTags;

  // Per-facet removal. When a host leaves one null, that chip's delete falls
  // back to [onClearAll] (the previous behaviour).
  final VoidCallback? onClearArchived;
  final VoidCallback? onClearPhotoFilter;
  final VoidCallback? onResetPageSize;
  final VoidCallback? onResetSort;
  final ValueChanged<String>? onRemoveItemType;
  final ValueChanged<String>? onRemoveModule;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final locationNames = _locationNames(taxonomyState.locationTree);
    final tagNames = {for (final tag in taxonomyState.tags) tag.id: tag.name};

    Widget chip(String label, VoidCallback? onDeleted) => InputChip(
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      deleteButtonTooltipMessage: MaterialLocalizations.of(
        context,
      ).deleteButtonTooltip,
      onDeleted: onDeleted,
    );

    final chips = <Widget>[
      for (final locationId in query.locationIds)
        chip(
          '${l10n.itemsLocationChipPrefix}: ${locationNames[locationId] ?? locationId}',
          () => onRemoveLocation(locationId),
        ),
      for (final tagId in query.tagIds)
        chip(
          query.negateTags
              ? l10n.itemsListExcludedTagChip(tagNames[tagId] ?? tagId)
              : '${l10n.itemsTagChipPrefix}: ${tagNames[tagId] ?? tagId}',
          () => onRemoveTag(tagId),
        ),
      for (final type in query.itemTypes)
        chip(
          '${l10n.itemsFilterItemTypesLabel}: $type',
          onRemoveItemType == null ? onClearAll : () => onRemoveItemType!(type),
        ),
      for (final module in query.assignedModules)
        chip(
          '${l10n.itemsFilterAssignedModulesLabel}: $module',
          onRemoveModule == null ? onClearAll : () => onRemoveModule!(module),
        ),
      for (final filter in query.customFieldFilters)
        chip(
          filter,
          onRemoveCustomFieldFilter != null
              ? () => onRemoveCustomFieldFilter!(filter)
              : null,
        ),
      if (query.includeArchived)
        chip(l10n.itemsListArchivedChip, onClearArchived ?? onClearAll),
      if (query.photoFilter == PhotoFilter.withPhoto)
        chip(l10n.itemsHasPhotos, onClearPhotoFilter ?? onClearAll),
      if (query.photoFilter == PhotoFilter.withoutPhoto)
        chip(l10n.itemsWithoutPhotos, onClearPhotoFilter ?? onClearAll),
      if (query.pageSize != 25)
        chip(
          l10n.itemsPerPageValue(query.pageSize),
          onResetPageSize ?? onClearAll,
        ),
      if (query.sort != ItemsSort.newest)
        chip(_sortLabel(l10n, query.sort), onResetSort ?? onClearAll),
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
