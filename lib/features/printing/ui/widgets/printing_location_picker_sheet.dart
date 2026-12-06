import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/glass/glass.dart';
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
    final g = context.glass;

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

    final hasTree =
        state.locationsStatus == TaxonomyLoadStatus.loaded &&
        state.locationTree.isNotEmpty;
    // Hosted in a bounded bottom sheet the list scrolls; hosted in an
    // unbounded scroll view (glass sheet) it just takes its natural height.
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, box) {
          final list = _buildList(context, l10n, state, g);
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 12, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.printingLocationPickerTitle,
                        style: hText(context, 18, weight: FontWeight.w800),
                      ),
                    ),
                    HIconButton(
                      icon: Icons.close_rounded,
                      label: MaterialLocalizations.of(
                        context,
                      ).closeButtonTooltip,
                      // Closing without picking must keep the current
                      // location; `pop()` with no value is the "unchanged"
                      // signal.
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              if (hasTree) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: HField(
                    icon: Icons.search_rounded,
                    hint: l10n.search,
                    onChanged: (val) =>
                        setState(() => _searchQuery = val.trim()),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Divider(height: 1, color: g.hair),
              if (box.hasBoundedHeight) Flexible(child: list) else list,
            ],
          );
        },
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    AppLocalizations l10n,
    TaxonomyState state,
    HoomiGlass g,
  ) {
    if (state.locationsStatus == TaxonomyLoadStatus.loading) {
      return const Padding(padding: EdgeInsets.all(24), child: LoadingView());
    }
    if (state.locationsStatus == TaxonomyLoadStatus.failure ||
        state.locationTree.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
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
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        if (_searchQuery.isEmpty)
          _ClearTile(
            label: l10n.printingLocationPickerClear,
            selected: widget.selectedLocationId == null,
            glass: g,
            onTap: () => Navigator.of(context).pop(kPrintingLocationCleared),
          ),
        for (final node in renderList)
          _LocationNodeRow(
            node: node,
            selected: node.location.id == widget.selectedLocationId,
            glass: g,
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
            padding: const EdgeInsets.all(24),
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

/// Selectable row body shared by the clear tile and location rows.
Widget _pickRow(
  HoomiGlass g, {
  required bool selected,
  required EdgeInsetsGeometry padding,
  required List<Widget> leading,
  required String label,
  required VoidCallback onTap,
}) {
  return Builder(
    builder: (context) => InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? g.accentSoft : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: padding,
        child: Row(
          children: [
            ...leading,
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: selected ? g.accentText : g.inkMuted,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  label,
                  style: hText(
                    context,
                    16,
                    weight: selected ? FontWeight.w800 : FontWeight.w600,
                    color: selected ? g.accentText : g.ink,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ClearTile extends StatelessWidget {
  const _ClearTile({
    required this.label,
    required this.selected,
    required this.glass,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final HoomiGlass glass;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => _pickRow(
    glass,
    selected: selected,
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    leading: const [SizedBox(width: _kExpanderWidth + 8)],
    label: label,
    onTap: onTap,
  );
}

class _LocationNodeRow extends StatelessWidget {
  const _LocationNodeRow({
    required this.node,
    required this.selected,
    required this.glass,
    required this.onTap,
    required this.onToggleExpand,
  });

  final _RenderNode node;
  final bool selected;
  final HoomiGlass glass;
  final VoidCallback onTap;
  final VoidCallback onToggleExpand;

  @override
  Widget build(BuildContext context) {
    final mat = MaterialLocalizations.of(context);
    return _pickRow(
      glass,
      selected: selected,
      padding: EdgeInsetsDirectional.only(
        start: 8 + node.depth * 24.0,
        end: 8,
        top: 2,
        bottom: 2,
      ),
      leading: [
        if (node.hasChildren)
          IconButton(
            icon: Icon(
              // chevron_right mirrors in RTL; keyboard_arrow_right doesn't.
              node.isExpanded
                  ? Icons.keyboard_arrow_down_rounded
                  : Icons.chevron_right_rounded,
              color: glass.inkMuted,
            ),
            tooltip: node.isExpanded
                ? mat.expandedIconTapHint
                : mat.collapsedIconTapHint,
            onPressed: onToggleExpand,
          )
        else
          const SizedBox(width: _kExpanderWidth),
        const SizedBox(width: 8),
      ],
      label: node.location.name,
      onTap: onTap,
    );
  }
}
