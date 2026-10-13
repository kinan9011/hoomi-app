import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';

/// Modal bottom sheet that lets the user pick a host location for a spool.
///
/// The sheet returns via `Navigator.pop(value)`: a location id when the user
/// picked a row, [kPrintingLocationCleared] when the user picked Clear, and
/// `null` when the sheet was dismissed (keep the current selection).
/// Pop value meaning "the user chose Clear location".
const String kPrintingLocationCleared = '';

class PrintingLocationPickerSheet extends ConsumerStatefulWidget {
  const PrintingLocationPickerSheet({
    super.key,
    required this.selectedLocationId,
  });

  final String? selectedLocationId;

  @override
  ConsumerState<PrintingLocationPickerSheet> createState() =>
      _PrintingLocationPickerSheetState();
}

class _PrintingLocationPickerSheetState
    extends ConsumerState<PrintingLocationPickerSheet> {
  String _searchQuery = '';
  final Set<String> _expandedIds = {};
  bool _hasExpandedInitial = false;

  bool _matchesSearch(LocationTreeNode loc, String query) {
    if (query.isEmpty) return true;
    if (loc.name.toLowerCase().contains(query.toLowerCase())) return true;

    for (final child in loc.children) {
      if (_matchesSearch(child, query)) return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(taxonomyControllerProvider);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (!_hasExpandedInitial &&
        state.locationsStatus == TaxonomyLoadStatus.loaded &&
        widget.selectedLocationId != null) {
      _hasExpandedInitial = true;
      String? currentId = widget.selectedLocationId;
      while (currentId != null) {
        final parentId = state.parentOfId[currentId];
        if (parentId != null) {
          _expandedIds.add(parentId);
        }
        currentId = parentId;
      }
    }

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.printingLocationPickerTitle,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  // Closing without picking must keep the current location;
                  // `pop()` with no value is the "unchanged" signal.
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          if (state.locationsStatus == TaxonomyLoadStatus.loaded &&
              state.locationTree.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: TextField(
                decoration: InputDecoration(
                  hintText: l10n.search,
                  prefixIcon: const Icon(Icons.search),
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.sm,
                    horizontal: HoomiSpacing.md,
                  ),
                ),
                onChanged: (val) => setState(() => _searchQuery = val.trim()),
              ),
            ),
          if (state.locationsStatus == TaxonomyLoadStatus.loaded &&
              state.locationTree.isNotEmpty)
            const SizedBox(height: HoomiSpacing.md),
          const Divider(height: 1),
          Flexible(child: _buildList(context, l10n, state, textTheme, colors)),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    AppLocalizations l10n,
    TaxonomyState state,
    TextTheme textTheme,
    HoomiColors colors,
  ) {
    if (state.locationsStatus == TaxonomyLoadStatus.loading) {
      return const Padding(
        padding: EdgeInsets.all(HoomiSpacing.lg),
        child: LoadingView(),
      );
    }
    if (state.locationsStatus == TaxonomyLoadStatus.failure ||
        state.locationTree.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: EmptyStateView(
          icon: Icons.location_off_outlined,
          title: l10n.printingLocationPickerEmpty,
        ),
      );
    }

    final renderList = <_RenderNode>[];

    void buildNodes(List<LocationTreeNode> nodes, int depth) {
      final sorted = List<LocationTreeNode>.from(nodes)
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

      for (final child in sorted) {
        final matchesSearch = _matchesSearch(child, _searchQuery);
        if (_searchQuery.isNotEmpty && !matchesSearch) {
          continue;
        }

        final hasMatchingChildren = _searchQuery.isEmpty
            ? child.children.isNotEmpty
            : child.children.any((c) => _matchesSearch(c, _searchQuery));
        final isExpanded =
            _expandedIds.contains(child.id) || _searchQuery.isNotEmpty;

        renderList.add(
          _RenderNode(
            location: child,
            depth: depth,
            hasChildren: hasMatchingChildren,
            isExpanded: isExpanded,
          ),
        );

        if (hasMatchingChildren && isExpanded) {
          buildNodes(child.children, depth + 1);
        }
      }
    }

    buildNodes(state.locationTree, 0);

    return ListView(
      shrinkWrap: true,
      children: [
        if (_searchQuery.isEmpty)
          _ClearTile(
            label: l10n.printingLocationPickerClear,
            selected: widget.selectedLocationId == null,
            colors: colors,
            textTheme: textTheme,
            onTap: () => Navigator.of(context).pop(kPrintingLocationCleared),
          ),
        for (final node in renderList)
          _LocationNodeRow(
            node: node,
            selected: node.location.id == widget.selectedLocationId,
            colors: colors,
            textTheme: textTheme,
            onTap: () => Navigator.of(context).pop(node.location.id),
            onToggleExpand: () {
              setState(() {
                if (_expandedIds.contains(node.location.id)) {
                  _expandedIds.remove(node.location.id);
                } else {
                  _expandedIds.add(node.location.id);
                }
              });
            },
          ),
        if (renderList.isEmpty && _searchQuery.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: EmptyStateView(
              icon: Icons.search_off,
              title: l10n.noResults,
            ),
          ),
      ],
    );
  }
}

/// Width of the expand/collapse button (Material min tap target).
const double _kExpanderWidth = kMinInteractiveDimension;

class _RenderNode {
  final LocationTreeNode location;
  final int depth;
  final bool hasChildren;
  final bool isExpanded;

  _RenderNode({
    required this.location,
    required this.depth,
    required this.hasChildren,
    required this.isExpanded,
  });
}

class _ClearTile extends StatelessWidget {
  const _ClearTile({
    required this.label,
    required this.selected,
    required this.colors,
    required this.textTheme,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final HoomiColors colors;
  final TextTheme textTheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: selected
            ? colors.primary.withValues(alpha: 0.1)
            : Colors.transparent,
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Row(
          children: [
            const SizedBox(width: _kExpanderWidth + HoomiSpacing.sm),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? colors.primary : colors.inkMuted,
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
                child: Text(
                  label,
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: selected ? colors.primary : colors.ink,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationNodeRow extends StatelessWidget {
  const _LocationNodeRow({
    required this.node,
    required this.selected,
    required this.colors,
    required this.textTheme,
    required this.onTap,
    required this.onToggleExpand,
  });

  final _RenderNode node;
  final bool selected;
  final HoomiColors colors;
  final TextTheme textTheme;
  final VoidCallback onTap;
  final VoidCallback onToggleExpand;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: selected
            ? colors.primary.withValues(alpha: 0.1)
            : Colors.transparent,
        padding: EdgeInsetsDirectional.only(
          start: HoomiSpacing.md + (node.depth * 24.0),
          end: HoomiSpacing.md,
          top: HoomiSpacing.xs,
          bottom: HoomiSpacing.xs,
        ),
        child: Row(
          children: [
            if (node.hasChildren)
              IconButton(
                icon: Icon(
                  // chevron_right mirrors in RTL; keyboard_arrow_right doesn't.
                  node.isExpanded
                      ? Icons.keyboard_arrow_down
                      : Icons.chevron_right,
                  color: colors.inkMuted,
                ),
                tooltip: node.isExpanded
                    ? MaterialLocalizations.of(context).expandedIconTapHint
                    : MaterialLocalizations.of(context).collapsedIconTapHint,
                onPressed: onToggleExpand,
              )
            else
              const SizedBox(width: _kExpanderWidth),
            const SizedBox(width: HoomiSpacing.sm),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? colors.primary : colors.inkMuted,
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
                child: Text(
                  node.location.name,
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: selected ? colors.primary : colors.ink,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
