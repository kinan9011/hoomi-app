import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../data/location_detail_controller.dart';

class LocationDetailScreen extends ConsumerWidget {
  const LocationDetailScreen({super.key, required this.locationId});

  final String locationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(locationDetailControllerProvider(locationId));
    final controller =
        ref.read(locationDetailControllerProvider(locationId).notifier);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;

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
                message: "Couldn't load location.",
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
      appBar: AppBar(
        title: Text(location.name, style: textTheme.titleLarge),
        backgroundColor: colors.bgRaised,
        elevation: 0,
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
                          onTap: () => _openFloorPlan(context),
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

          // Section header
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
                  style:
                      textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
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
        ],
      ),
    );
  }

  void _openFloorPlan(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Floor plan viewer coming in Phase 38'),
      ),
    );
  }
}
