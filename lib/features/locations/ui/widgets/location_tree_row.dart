import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';
import 'location_delete_dialog.dart';
import 'location_form_sheet.dart';

class LocationTreeRow extends ConsumerWidget {
  const LocationTreeRow({
    super.key,
    required this.node,
    required this.expandedIds,
    required this.onToggleExpanded,
    this.parentId,
    this.level = 0,
  });

  final LocationTreeNode node;
  final Set<String> expandedIds;
  final ValueChanged<String> onToggleExpanded;
  final String? parentId;
  final int level;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final expanded = expandedIds.contains(node.id);
    final hasChildren = node.children.isNotEmpty;
    final indent = (level * HoomiSpacing.sm)
        .clamp(0, HoomiSpacing.lg)
        .toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: indent),
          child: Material(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            child: InkWell(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              onTap: () => context.push('/locations/${node.id}'),
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.sm),
                child: Row(
                  children: [
                    SizedBox(
                      width: HoomiOneUi.minimumTouchTarget,
                      child: hasChildren
                          ? IconButton(
                              tooltip: expanded ? 'Collapse' : 'Expand',
                              onPressed: () => onToggleExpanded(node.id),
                              icon: Icon(
                                expanded
                                    ? Icons.expand_more
                                    : Icons.chevron_right,
                                color: colors.inkSoft,
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            node.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: colors.ink,
                            ),
                          ),
                          if (node.description != null &&
                              node.description!.isNotEmpty) ...[
                            const SizedBox(height: HoomiSpacing.xs),
                            Text(
                              node.description!,
                              style: Theme.of(context).textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            '${node.recursiveItemCount} items',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: colors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Edit Location',
                      onPressed: () => showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(HoomiSpacing.radiusXl),
                          ),
                        ),
                        builder: (context) => LocationFormSheet(
                          initialName: node.name,
                          initialDescription: node.description,
                          initialParentId: parentId,
                          editingLocationId: node.id,
                          initialItemTypes: node.itemTypes,
                          initialAssignedModules: node.assignedModules,
                        ),
                      ),
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton(
                      tooltip: 'Delete Location',
                      onPressed: () => LocationDeleteDialog.show(
                        context,
                        locationName: node.name,
                        childCount: node.children.length,
                        itemCount: node.recursiveItemCount,
                        onConfirm: () => ref
                            .read(taxonomyControllerProvider.notifier)
                            .deleteLocation(node.id),
                      ),
                      icon: const Icon(Icons.delete_outline),
                    ),
                    IconButton(
                      tooltip: AppLocalizations.of(context)!.locationsFloorPlan,
                      onPressed: () =>
                          context.push('/locations/${node.id}/floor-plan'),
                      icon: const Icon(Icons.map_outlined),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (expanded) ...[
          for (final child in node.children) ...[
            const SizedBox(height: HoomiSpacing.sm),
            LocationTreeRow(
              node: child,
              parentId: node.id,
              expandedIds: expandedIds,
              onToggleExpanded: onToggleExpanded,
              level: level + 1,
            ),
          ],
          for (final item in node.items) ...[
            const SizedBox(height: HoomiSpacing.sm),
            _ItemTreeRow(item: item, level: level + 1),
          ],
        ],
      ],
    );
  }
}

class _ItemTreeRow extends StatelessWidget {
  const _ItemTreeRow({required this.item, required this.level});

  final ItemTreeNode item;
  final int level;

  @override
  Widget build(BuildContext context) {
    final indent = ((level * HoomiSpacing.sm).clamp(
      0,
      HoomiSpacing.lg,
    )).toDouble();
    return Padding(
      padding: EdgeInsetsDirectional.only(start: indent),
      child: HoomiCard(
        style: HoomiCardStyle.outlined,
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Row(
          children: [
            const SizedBox(width: 40),
            Expanded(
              child: Text(
                item.name,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.open_in_new, size: 18),
              onPressed: () => context.push('/items/${item.id}'),
              tooltip: 'View Item',
            ),
          ],
        ),
      ),
    );
  }
}
