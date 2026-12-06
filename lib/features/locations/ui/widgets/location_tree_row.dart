import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/location_models.dart';
import 'location_delete_dialog.dart';
import 'location_form_sheet.dart';
import 'location_permissions.dart';

enum _RowAction { addChild, edit, floorPlan, delete }

/// Horizontal indent for a tree [level]. Capped (tighter on phones) so deep
/// trees never squeeze the label down to a letter per line.
double locationTreeIndent(BuildContext context, int level) {
  final cap = MediaQuery.sizeOf(context).width < 400 ? 32.0 : 72.0;
  return math.min(level * HoomiSpacing.md, cap);
}

class LocationTreeRow extends ConsumerWidget {
  const LocationTreeRow({
    super.key,
    required this.node,
    required this.expandedIds,
    required this.onToggleExpanded,
    this.parentId,
    this.parentName,
    this.level = 0,
  });

  final LocationTreeNode node;
  final Set<String> expandedIds;
  final ValueChanged<String> onToggleExpanded;
  final String? parentId;
  final String? parentName;
  final int level;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final expanded = expandedIds.contains(node.id);
    final hasChildren = node.children.isNotEmpty || node.items.isNotEmpty;
    final indent = locationTreeIndent(context, level);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: indent),
          child: Material(
            color: context.glass.field,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            child: InkWell(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              onTap: () => context.push(Routes.locationDetail_(id: node.id)),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: HoomiSpacing.xs,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: HoomiOneUi.minimumTouchTarget,
                      child: hasChildren
                          ? IconButton(
                              tooltip: expanded
                                  ? l10n.locationsUiCollapse
                                  : l10n.locationsUiExpand,
                              onPressed: () => onToggleExpanded(node.id),
                              icon: Icon(
                                expanded
                                    ? Icons.expand_more
                                    : Icons.chevron_right,
                                color: colors.inkSoft,
                                // chevron_right mirrors automatically in RTL.
                              ),
                            )
                          : Icon(
                              level == 0
                                  ? Icons.home_work_outlined
                                  : Icons.inventory_2_outlined,
                              size: 20,
                              color: colors.inkMuted,
                            ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: HoomiSpacing.xs,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              node.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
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
                            const SizedBox(height: 2),
                            Text(
                              l10n.locationItemCountLabel(
                                node.recursiveItemCount,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: colors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    LocationRowMenu(
                      node: node,
                      parentId: parentId,
                      parentName: parentName,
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
              key: ValueKey(child.id),
              node: child,
              parentId: node.id,
              parentName: node.name,
              expandedIds: expandedIds,
              onToggleExpanded: onToggleExpanded,
              level: level + 1,
            ),
          ],
          for (final item in node.items) ...[
            const SizedBox(height: HoomiSpacing.sm),
            _ItemTreeRow(key: ValueKey(item.id), item: item, level: level + 1),
          ],
        ],
      ],
    );
  }
}

/// Kebab with a location's row actions (Add sub-location, Edit, Floor plan,
/// Delete), permission-gated. Shared by tree rows and room cards.
class LocationRowMenu extends ConsumerWidget {
  const LocationRowMenu({
    super.key,
    required this.node,
    this.parentId,
    this.parentName,
  });

  final LocationTreeNode node;
  final String? parentId;
  final String? parentName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final canCreate = canLocationAction(ref, LocationPerms.create);
    final canEdit = canLocationAction(ref, LocationPerms.edit);
    final canDelete = canLocationAction(ref, LocationPerms.delete);
    return PopupMenuButton<_RowAction>(
      key: ValueKey('locationRowMenu-${node.id}'),
      tooltip: l10n.locationsUiRowActions(node.name),
      icon: Icon(Icons.more_vert, color: colors.inkSoft),
      onSelected: (action) => _onAction(context, action),
      itemBuilder: (_) => [
        if (canCreate)
          _menuItem(
            _RowAction.addChild,
            Icons.add_location_alt_outlined,
            l10n.locationsUiAddChild,
          ),
        if (canEdit)
          _menuItem(_RowAction.edit, Icons.edit_outlined, l10n.locationsUiEdit),
        _menuItem(
          _RowAction.floorPlan,
          Icons.map_outlined,
          l10n.locationsFloorPlan,
        ),
        if (canDelete) ...[
          const PopupMenuDivider(),
          _menuItem(
            _RowAction.delete,
            Icons.delete_outline,
            l10n.locationsUiDelete,
            color: colors.danger,
          ),
        ],
      ],
    );
  }

  PopupMenuItem<_RowAction> _menuItem(
    _RowAction value,
    IconData icon,
    String label, {
    Color? color,
  }) {
    return PopupMenuItem<_RowAction>(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: HoomiSpacing.md),
          Flexible(
            child: Text(label, style: TextStyle(color: color)),
          ),
        ],
      ),
    );
  }

  void _onAction(BuildContext context, _RowAction action) {
    switch (action) {
      case _RowAction.addChild:
        LocationFormSheet.show(context, initialParentId: node.id);
      case _RowAction.edit:
        LocationFormSheet.show(
          context,
          initialName: node.name,
          // Tree nodes carry no description; the PUT then omits it.
          initialDescription: null,
          initialParentId: parentId,
          editingLocationId: node.id,
          initialItemTypes: node.itemTypes,
          initialAssignedModules: node.assignedModules,
        );
      case _RowAction.floorPlan:
        context.push(Routes.locationFloorPlan_(id: node.id), extra: node.name);
      case _RowAction.delete:
        LocationDeleteDialog.confirmAndDelete(
          context,
          locationId: node.id,
          locationName: node.name,
          childCount: node.children.length,
          itemCount: node.directItemCount,
          parentName: parentName,
        );
    }
  }
}

class _ItemTreeRow extends StatelessWidget {
  const _ItemTreeRow({super.key, required this.item, required this.level});

  final ItemTreeNode item;
  final int level;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: locationTreeIndent(context, level),
      ),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: context.glass.hair),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          onTap: () => context.push(Routes.itemsDetail_(id: item.id)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: HoomiOneUi.minimumTouchTarget,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: HoomiOneUi.minimumTouchTarget,
                  child: Icon(
                    Icons.label_outline,
                    size: 18,
                    color: colors.inkMuted,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.sm,
                    ),
                    child: Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
                  child: Icon(
                    Icons.open_in_new,
                    size: 18,
                    color: colors.inkSoft,
                    semanticLabel: l10n.locationsUiOpenItem,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
