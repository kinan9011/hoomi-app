import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';

/// Form field that picks the parent of a location. When editing, the
/// location itself and all of its descendants are disabled so the tree can
/// never become cyclic (the backend does not check this).
class LocationParentPicker extends ConsumerWidget {
  const LocationParentPicker({
    super.key,
    required this.selectedParentId,
    required this.onChanged,
    this.editingLocationId,
  });

  final String? selectedParentId;
  final ValueChanged<String?> onChanged;
  final String? editingLocationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final tree = ref.watch(
      taxonomyControllerProvider.select((s) => s.locationTree),
    );
    final options = flattenParentOptions(tree);
    final selected = options
        .where((option) => option.id == selectedParentId)
        .firstOrNull;

    return InkWell(
      key: const Key('locationParentPickerField'),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      onTap: () => _showPicker(context, options),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: l10n.locationsUiParentLabel,
          prefixIcon: const Icon(Icons.account_tree_outlined),
          suffixIcon: const Icon(Icons.arrow_drop_down),
        ),
        child: Text(
          selected?.path ?? l10n.locationsUiNoParent,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Future<void> _showPicker(BuildContext context, List<ParentOption> options) {
    final blockedIds = editingLocationId == null
        ? const <String>{}
        : {editingLocationId!, ...descendantIdsOf(options, editingLocationId!)};

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _ParentPickerSheet(
        options: options,
        blockedIds: blockedIds,
        selectedId: selectedParentId,
        onSelected: onChanged,
      ),
    );
  }
}

class _ParentPickerSheet extends StatefulWidget {
  const _ParentPickerSheet({
    required this.options,
    required this.blockedIds,
    required this.selectedId,
    required this.onSelected,
  });

  final List<ParentOption> options;
  final Set<String> blockedIds;
  final String? selectedId;
  final ValueChanged<String?> onSelected;

  @override
  State<_ParentPickerSheet> createState() => _ParentPickerSheetState();
}

class _ParentPickerSheetState extends State<_ParentPickerSheet> {
  String _query = '';

  void _select(String? id) {
    widget.onSelected(id);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final query = _query.trim().toLowerCase();
    final searching = query.isNotEmpty;
    final visible = searching
        ? widget.options
              .where((o) => o.path.toLowerCase().contains(query))
              .toList(growable: false)
        : widget.options;
    // Indent per level, capped so deep trees never crush the label.
    final maxIndent = MediaQuery.sizeOf(context).width < 400 ? 32.0 : 64.0;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.lg,
                HoomiSpacing.md,
                HoomiSpacing.sm,
              ),
              child: Semantics(
                header: true,
                child: Text(
                  l10n.locationsUiParentPickerTitle,
                  style: theme.textTheme.titleLarge,
                ),
              ),
            ),
            if (widget.options.length > 6)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.xs,
                ),
                child: TextField(
                  key: const Key('locationParentSearchField'),
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: l10n.locationsUiSearchHint,
                  ),
                ),
              ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
                children: [
                  if (!searching)
                    ListTile(
                      leading: const Icon(Icons.vertical_align_top),
                      title: Text(l10n.locationsUiNoParent),
                      trailing: widget.selectedId == null
                          ? const Icon(Icons.check)
                          : null,
                      selected: widget.selectedId == null,
                      onTap: () => _select(null),
                    ),
                  if (visible.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.lg),
                      child: Text(
                        l10n.locationsUiParentNoMatches,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  for (final option in visible)
                    _buildOption(context, option, searching, maxIndent),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(
    BuildContext context,
    ParentOption option,
    bool searching,
    double maxIndent,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final blocked = widget.blockedIds.contains(option.id);
    final selected = option.id == widget.selectedId;
    final indent = searching
        ? 0.0
        : math.min(option.level * HoomiSpacing.md, maxIndent);
    return ListTile(
      key: ValueKey('parentOption-${option.id}'),
      enabled: !blocked,
      selected: selected,
      contentPadding: EdgeInsetsDirectional.only(
        start: HoomiSpacing.md + indent,
        end: HoomiSpacing.md,
      ),
      leading: Icon(
        option.level == 0
            ? Icons.home_work_outlined
            // subdirectory arrows do not auto-mirror in RTL.
            : Directionality.of(context) == TextDirection.rtl
            ? Icons.subdirectory_arrow_left
            : Icons.subdirectory_arrow_right,
      ),
      title: Text(
        searching ? option.path : option.name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: blocked ? Text(l10n.locationsUiParentBlocked) : null,
      trailing: selected ? const Icon(Icons.check) : null,
      onTap: blocked ? null : () => _select(option.id),
    );
  }
}

/// One selectable location in the parent picker, with its breadcrumb path.
@visibleForTesting
class ParentOption {
  const ParentOption({
    required this.id,
    required this.name,
    required this.level,
    required this.parentId,
    required this.path,
  });

  final String id;
  final String name;
  final int level;
  final String? parentId;
  final String path;
}

@visibleForTesting
List<ParentOption> flattenParentOptions(
  List<LocationTreeNode> nodes, {
  int level = 0,
  String? parentId,
  String? parentPath,
}) {
  final options = <ParentOption>[];
  for (final node in nodes) {
    final path = parentPath == null ? node.name : '$parentPath / ${node.name}';
    options.add(
      ParentOption(
        id: node.id,
        name: node.name,
        level: level,
        parentId: parentId,
        path: path,
      ),
    );
    options.addAll(
      flattenParentOptions(
        node.children,
        level: level + 1,
        parentId: node.id,
        parentPath: path,
      ),
    );
  }
  return options;
}

/// All transitive children of [rootId].
@visibleForTesting
Set<String> descendantIdsOf(List<ParentOption> options, String rootId) {
  final byParent = <String, List<String>>{};
  for (final option in options) {
    final parent = option.parentId;
    if (parent != null) (byParent[parent] ??= <String>[]).add(option.id);
  }
  final ids = <String>{};
  final stack = <String>[rootId];
  while (stack.isNotEmpty) {
    for (final child in byParent[stack.removeLast()] ?? const <String>[]) {
      if (ids.add(child)) stack.add(child);
    }
  }
  return ids;
}
