import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';
import 'location_tree_row.dart';

class LocationTreeSection extends ConsumerWidget {
  const LocationTreeSection({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onCreateLocation,
    this.filteredTree,
    this.searchQuery = '',
    this.onClearFilters,
  });

  final TaxonomyState state;
  final Future<void> Function() onRefresh;

  /// Null hides the "create first location" call to action (no permission).
  final VoidCallback? onCreateLocation;
  final List<LocationTreeNode>? filteredTree;

  /// Non-empty switches the tree to a flat list of matching locations with
  /// their full path, so deep matches are found without expanding.
  final String searchQuery;
  final VoidCallback? onClearFilters;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(taxonomyControllerProvider.notifier);
    final tree = filteredTree ?? state.locationTree;
    final query = searchQuery.trim().toLowerCase();
    final refreshFailed =
        state.locationsStatus == TaxonomyLoadStatus.failure &&
        state.locationTree.isNotEmpty;

    final Widget body;
    if (state.locationTree.isEmpty) {
      body = EmptyStateView(
        icon: Icons.account_tree_outlined,
        title: l10n.locationsUiEmptyTitle,
        subtitle: l10n.locationsUiEmptyBody,
        action: onCreateLocation == null
            ? null
            : FilledButton.icon(
                key: const Key('locationsEmptyCreate'),
                onPressed: onCreateLocation,
                icon: const Icon(Icons.add),
                label: Text(l10n.locationsUiEmptyAction),
              ),
      );
    } else if (query.isNotEmpty) {
      final matches = _searchMatches(tree, query);
      body = matches.isEmpty
          ? EmptyStateView(
              icon: Icons.search_off,
              title: l10n.locationsUiSearchEmpty(searchQuery.trim()),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final match in matches) ...[
                  _SearchResultRow(match: match),
                  const SizedBox(height: HoomiSpacing.sm),
                ],
              ],
            );
    } else if (tree.isEmpty) {
      body = EmptyStateView(
        icon: Icons.filter_alt_off_outlined,
        title: l10n.locationsUiFilterEmptyTitle,
        subtitle: l10n.locationsUiFilterEmptyBody,
        action: onClearFilters == null
            ? null
            : TextButton.icon(
                onPressed: onClearFilters,
                icon: const Icon(Icons.clear),
                label: Text(l10n.itemsClearAllFilters),
              ),
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final node in tree) ...[
            LocationTreeRow(
              key: ValueKey(node.id),
              node: node,
              parentId: state.parentOfId[node.id],
              expandedIds: state.expandedLocationIds,
              onToggleExpanded: controller.toggleExpanded,
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
        ],
      );
    }

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (refreshFailed) ...[
            HoomiInlineErrorBanner(
              message: l10n.locationsRefreshError,
              retryLabel: l10n.locationsReloadAction,
              onRetry: onRefresh,
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],
          body,
        ],
      ),
    );
  }
}

class _SearchMatch {
  const _SearchMatch(this.node, this.path);
  final LocationTreeNode node;
  final String? path;
}

List<_SearchMatch> _searchMatches(List<LocationTreeNode> tree, String query) {
  final out = <_SearchMatch>[];
  void visit(List<LocationTreeNode> nodes, String? parentPath) {
    for (final node in nodes) {
      if (node.name.toLowerCase().contains(query)) {
        out.add(_SearchMatch(node, parentPath));
      }
      visit(
        node.children,
        parentPath == null ? node.name : '$parentPath / ${node.name}',
      );
    }
  }

  visit(tree, null);
  return out;
}

class _SearchResultRow extends StatelessWidget {
  const _SearchResultRow({required this.match});

  final _SearchMatch match;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final node = match.node;
    return Material(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        leading: const Icon(Icons.place_outlined),
        title: Text(
          node.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          [
            ?match.path,
            l10n.locationItemCountLabel(node.recursiveItemCount),
          ].join(' · '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        onTap: () => context.push(Routes.locationDetail_(id: node.id)),
      ),
    );
  }
}
