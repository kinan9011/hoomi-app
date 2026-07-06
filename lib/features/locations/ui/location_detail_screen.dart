import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/routing/page_header_provider.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../items/ui/widgets/item_card.dart';
import '../data/location_detail_controller.dart';
import '../models/location_models.dart';
import 'widgets/location_delete_dialog.dart';
import 'widgets/location_form_sheet.dart';

class LocationDetailScreen extends ConsumerStatefulWidget {
  const LocationDetailScreen({super.key, required this.locationId});

  final String locationId;

  @override
  ConsumerState<LocationDetailScreen> createState() =>
      _LocationDetailScreenState();
}

class _LocationDetailScreenState extends ConsumerState<LocationDetailScreen> {
  @override
  void dispose() {
    ref.read(pageHeaderProvider.notifier).clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(locationDetailControllerProvider(widget.locationId));
    final controller =
        ref.read(locationDetailControllerProvider(widget.locationId).notifier);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;

    // Keep the page header in sync with the loaded location. Post-frame so
    // we never mutate state during build (avoids rebuild loops with the
    // shell, which also watches pageHeaderProvider).
    final loadedLocation = state.location;
    if (loadedLocation != null) {
      final header = PageHeader(
        title: loadedLocation.name,
        leading: const BackButton(),
        actions: [
          _LocationActionsMenu(
            locationId: widget.locationId,
            location: loadedLocation,
          ),
        ],
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Only re-set when changed — guards against redundant rebuilds.
        final current = ref.read(pageHeaderProvider);
        if (current?.title != header.title) {
          ref.read(pageHeaderProvider.notifier).set(header);
        }
      });
    } else {
      // Location went away in-place (e.g. delete + reload → notFound).
      // The dispose() covers pop; this covers the state transition.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final current = ref.read(pageHeaderProvider);
        if (current != null) {
          ref.read(pageHeaderProvider.notifier).clear();
        }
      });
    }

    if (state.status == LocationDetailStatus.loading &&
        state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      );
    }

    if (state.status == LocationDetailStatus.notFound) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: Center(
                child: EmptyStateView(
                  icon: Icons.location_off_outlined,
                  title: 'Location not found',
                  action: FilledButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    child: const Text('Go back'),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (state.status == LocationDetailStatus.failure && state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: ErrorView(
                message: AppLocalizations.of(context)!.couldNotLoadLocation,
                onRetry: controller.load,
                retryLabel: 'Retry',
              ),
            ),
          ],
        ),
      );
    }

    final location = state.location!;
    final children = location.children;

    return Scaffold(
      backgroundColor: colors.bg,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        icon: const Icon(Icons.add_outlined),
        label: Text(
          'Create item here',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        onPressed: () => context.push(
          Uri(
            path: AppRoutes.itemsNew,
            queryParameters: {'locationId': widget.locationId},
          ).toString(),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // Header card: breadcrumb, item count, floor plan link
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (location.parent != null) ...[
                    Row(
                      children: [
                        InkWell(
                          onTap: () => context.push(
                              AppRoutes.locationDetail(location.parent!.id)),
                          child: Text(
                            location.parent!.name,
                            style: textTheme.bodyMedium
                                ?.copyWith(color: colors.inkSoft),
                          ),
                        ),
                        Icon(Icons.chevron_right,
                            size: 16, color: colors.inkMuted),
                        Text(
                          location.name,
                          style: textTheme.bodyMedium
                              ?.copyWith(color: colors.inkSoft),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                  Row(
                    children: [
                      Icon(Icons.inventory_2_outlined,
                          size: 16, color: colors.inkMuted),
                      const SizedBox(width: 4),
                      Text(
                        '${location.itemCount} items',
                        style: textTheme.bodyMedium
                            ?.copyWith(color: colors.inkMuted),
                      ),
                    ],
                  ),
                  if (state.floorPlan != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.map_outlined,
                            size: 16, color: colors.accent),
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: () => _openFloorPlan(
                              context, state.location?.name),
                          child: Text(
                            'View floor plan',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Upload floor plan button (when no floor plan exists)
          if (state.floorPlan == null)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm,
                ),
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.upload_outlined, size: 18),
                  label: const Text('Upload floor plan'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.accent,
                    side: BorderSide(color: colors.accent),
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.md,
                      vertical: HoomiSpacing.sm,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusMd),
                    ),
                  ),
                  onPressed: () =>
                      context.push(AppRoutes.floorPlan(widget.locationId)),
                ),
              ),
            ),

          // Section header — sub-locations
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Text(
                'LOCATIONS',
                style:
                    textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
            ),
          ),

          // Child locations list (or empty state)
          if (children.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No sub-locations',
                  style: textTheme.bodyMedium
                      ?.copyWith(color: colors.inkMuted),
                ),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final child = children[i];
                  final isLast = i == children.length - 1;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: colors.accentSoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.location_on_outlined,
                            size: 24,
                            color: colors.accent,
                          ),
                        ),
                        title: Text(
                          child.name,
                          style: textTheme.titleMedium,
                        ),
                        trailing: Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: colors.inkMuted,
                        ),
                        onTap: () => context
                            .push(AppRoutes.locationDetail(child.id)),
                      ),
                      if (!isLast)
                        Divider(
                          height: 1,
                          color: colors.hairlineSoft,
                          indent: 16,
                          endIndent: 16,
                        ),
                    ],
                  );
                },
                childCount: children.length,
              ),
            ),

          // Items section header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                HoomiSpacing.sm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ITEMS AT THIS LOCATION',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                      letterSpacing: 0.8,
                    ),
                  ),
                  Text(
                    '${state.total} items',
                    style:
                        textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                  ),
                ],
              ),
            ),
          ),

          // Items list — loading (no items yet and status == loading)
          if (state.status == LocationDetailStatus.loading &&
              state.items.isEmpty)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            )
          // Items list — empty (loaded and no items)
          else if (state.items.isEmpty)
            SliverToBoxAdapter(
              child: EmptyStateView(
                icon: Icons.inventory_2_outlined,
                title: 'No items at this location',
                subtitle:
                    'Create an item here or move one to this location.',
              ),
            )
          // Items list — loaded with items
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ItemCard(
                  item: state.items[index],
                  isSelected: false,
                  isSelectionMode: false,
                  onTap: () => context.push(
                    AppRoutes.itemDetail(state.items[index].id),
                  ),
                ),
                childCount: state.items.length,
              ),
            ),

          // Pagination footer
          if (state.hasMore)
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: state.isLoadingMore
                    ? LinearProgressIndicator(color: colors.accent)
                    : Center(
                        child: TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: colors.accent,
                          ),
                          onPressed: controller.loadMore,
                          child: const Text('Load more items'),
                        ),
                      ),
              ),
            ),
        ],
      ),
    );
  }

  void _openFloorPlan(BuildContext context, String? locationName) {
    context.push(AppRoutes.floorPlan(widget.locationId), extra: locationName);
  }
}

class _LocationActionsMenu extends ConsumerWidget {
  const _LocationActionsMenu({
    required this.locationId,
    required this.location,
  });

  final String locationId;
  final LocationSummary location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final controller =
        ref.read(locationDetailControllerProvider(locationId).notifier);

    return PopupMenuButton<String>(
      onSelected: (value) async {
        switch (value) {
          case 'edit':
            await showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => LocationFormSheet(
                editingLocationId: locationId,
                initialName: location.name,
                initialParentId: location.parent?.id,
              ),
            );
            if (context.mounted) controller.reload();
          case 'delete':
            LocationDeleteDialog.show(
              context,
              locationName: location.name,
              childCount: location.children.length,
              itemCount: location.itemCount,
              onConfirm: () => controller.deleteLocation(context),
            );
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'edit',
          child: Row(children: [
            Icon(Icons.edit_outlined, size: 18, color: colors.ink),
            const SizedBox(width: HoomiSpacing.sm),
            const Text('Edit location'),
          ]),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(children: [
            Icon(Icons.delete_outline, size: 18, color: colors.danger),
            const SizedBox(width: HoomiSpacing.sm),
            Text(
              'Delete location',
              style: TextStyle(color: colors.danger),
            ),
          ]),
        ),
      ],
    );
  }
}
