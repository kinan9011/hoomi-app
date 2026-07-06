import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/taxonomy_controller.dart';
import '../../tags/ui/widgets/tag_board_section.dart';
import 'widgets/location_form_sheet.dart';
import 'widgets/location_tree_section.dart';

enum _LocationMenuAction { expandAll, collapseAll, toggleShowItems }

class LocationsScreen extends ConsumerWidget {
  const LocationsScreen({super.key});

  static const double _contentMaxWidth = 1120;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(taxonomyControllerProvider.notifier);

    final hasLocations = state.locationTree.isNotEmpty;
    final showFullScreenLoading =
        state.locationsStatus == TaxonomyLoadStatus.loading && !hasLocations;

    if (showFullScreenLoading) {
      return const Scaffold(
        body: LoadingView(
          message: 'Loading locations...',
          semanticsLabel: 'Loading locations...',
        ),
      );
    }

    final showFullScreenError =
        state.locationsStatus == TaxonomyLoadStatus.failure && !hasLocations;

    if (showFullScreenError) {
      return Scaffold(
        body: ErrorView(
          message:
          'Hoomi could not load locations. Check the connection and try again.',
          retryLabel: 'Reload Locations',
          onRetry: controller.load,
        ),
      );
    }

    void openLocationSheet() {
      _showLocationSheet(context);
    }

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: openLocationSheet,
        icon: const Icon(Icons.add_location_alt_outlined),
        label: const Text('Add location'),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final horizontalPadding = switch (breakpoint) {
                LayoutBreakpoint.compact => HoomiSpacing.md,
                LayoutBreakpoint.medium => HoomiSpacing.lg,
                LayoutBreakpoint.expanded => HoomiSpacing.xl,
              };

              return CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: colors.surface,
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    titleSpacing: horizontalPadding,
                    title: Text(
                      l10n.locationsModule,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: breakpoint == LayoutBreakpoint.compact
                            ? 24
                            : 28,
                        fontWeight: FontWeight.w800,
                        color: colors.ink,
                      ),
                    ),
                    actions: [
                      IconButton(
                        tooltip: 'Refresh locations',
                        onPressed: state.isRefreshing
                            ? null
                            : () {
                          controller.refresh();
                        },
                        icon: const Icon(Icons.refresh),
                      ),
                      IconButton(
                        tooltip: 'Add location',
                        onPressed: openLocationSheet,
                        icon: const Icon(Icons.add_location_alt_outlined),
                      ),
                      PopupMenuButton<_LocationMenuAction>(
                        icon: const Icon(Icons.more_vert),
                        tooltip: l10n.locationsMoreOptions,
                        onSelected: (action) {
                          switch (action) {
                            case _LocationMenuAction.expandAll:
                              controller.expandAll();
                            case _LocationMenuAction.collapseAll:
                              controller.collapseAll();
                            case _LocationMenuAction.toggleShowItems:
                              controller.toggleShowItems();
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: _LocationMenuAction.expandAll,
                            child: _MenuItemContent(
                              icon: Icons.unfold_more,
                              label: l10n.locationsExpandAll,
                            ),
                          ),
                          PopupMenuItem(
                            value: _LocationMenuAction.collapseAll,
                            child: _MenuItemContent(
                              icon: Icons.unfold_less,
                              label: l10n.locationsCollapseAll,
                            ),
                          ),
                          const PopupMenuDivider(),
                          CheckedPopupMenuItem(
                            value: _LocationMenuAction.toggleShowItems,
                            checked: state.showItems,
                            child: Text(l10n.locationsShowItems),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        HoomiSpacing.lg,
                        horizontalPadding,
                        HoomiSpacing.xl,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints:
                          const BoxConstraints(maxWidth: _contentMaxWidth),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _LocationsInlineStatus(
                                status: state.locationsStatus,
                                isRefreshing: state.isRefreshing,
                                hasLocations: hasLocations,
                                onRetry: controller.refresh,
                              ),
                              _LocationsHeader(
                                rootLocationCount: state.locationTree.length,
                                showItems: state.showItems,
                                onCreateLocation: openLocationSheet,
                                onRefresh: controller.refresh,
                                isRefreshing: state.isRefreshing,
                              ),
                              const SizedBox(height: HoomiSpacing.lg),
                              LocationTreeSection(
                                state: state,
                                onRefresh: controller.refresh,
                                onCreateLocation: openLocationSheet,
                              ),
                              const SizedBox(height: HoomiSpacing.lg),
                              const TagBoardSection(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _showLocationSheet(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => const LocationFormSheet(),
    );
  }
}

class _LocationsHeader extends StatelessWidget {
  const _LocationsHeader({
    required this.rootLocationCount,
    required this.showItems,
    required this.onCreateLocation,
    required this.onRefresh,
    required this.isRefreshing,
  });

  final int rootLocationCount;
  final bool showItems;
  final VoidCallback onCreateLocation;
  final Future<void> Function() onRefresh;
  final bool isRefreshing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;

    return Semantics(
      container: true,
      header: true,
      child: Card(
        elevation: 0,
        color: colors.surface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          side: BorderSide(color: theme.dividerColor.withOpacity(0.6)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withOpacity(0.10),
                      borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusXl),
                    ),
                    child: Icon(
                      Icons.location_city_outlined,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Where things live',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.ink,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Create, organize, and browse the physical places used by your inventory.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _InfoChip(
                    icon: Icons.account_tree_outlined,
                    label: '$rootLocationCount root location${rootLocationCount == 1 ? '' : 's'}',
                  ),
                  _InfoChip(
                    icon: showItems
                        ? Icons.inventory_2_outlined
                        : Icons.inventory_2,
                    label: showItems ? 'Items visible' : 'Items hidden',
                  ),
                  OutlinedButton.icon(
                    onPressed: isRefreshing
                        ? null
                        : () {
                      onRefresh();
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh'),
                  ),
                  FilledButton.icon(
                    onPressed: onCreateLocation,
                    icon: const Icon(Icons.add_location_alt_outlined),
                    label: const Text('Add location'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LocationsInlineStatus extends StatelessWidget {
  const _LocationsInlineStatus({
    required this.status,
    required this.isRefreshing,
    required this.hasLocations,
    required this.onRetry,
  });

  final TaxonomyLoadStatus status;
  final bool isRefreshing;
  final bool hasLocations;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final showRefreshing =
        isRefreshing || (status == TaxonomyLoadStatus.loading && hasLocations);
    final showPartialError = status == TaxonomyLoadStatus.failure && hasLocations;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      child: showRefreshing
          ? const Padding(
        key: ValueKey('locations-refreshing'),
        padding: EdgeInsets.only(bottom: HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(),
            SizedBox(height: 8),
            Text('Updating locations...'),
          ],
        ),
      )
          : showPartialError
          ? Padding(
        key: const ValueKey('locations-partial-error'),
        padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
        child: Material(
          color: colorScheme.errorContainer,
          borderRadius:
          BorderRadius.circular(HoomiSpacing.radiusXl),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.wifi_off_outlined,
                  color: colorScheme.onErrorContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Locations are shown from the last successful load. Refresh failed, so some changes may be missing.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    onRetry();
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      )
          : const SizedBox.shrink(
        key: ValueKey('locations-status-empty'),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: theme.dividerColor.withOpacity(0.6)),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Text(label, style: theme.textTheme.labelLarge),
          ],
        ),
      ),
    );
  }
}

class _MenuItemContent extends StatelessWidget {
  const _MenuItemContent({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon),
        const SizedBox(width: 12),
        Text(label),
      ],
    );
  }
}