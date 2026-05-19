import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../data/tag_detail_controller.dart';
import '../models/tag_models.dart';

class TagDetailScreen extends ConsumerWidget {
  const TagDetailScreen({super.key, required this.tagId});

  final String tagId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tagDetailControllerProvider(tagId));
    final controller = ref.read(tagDetailControllerProvider(tagId).notifier);
    final theme = Theme.of(context);

    // Full-screen loading (initial load, no items yet)
    if (state.status == TagDetailStatus.loading && state.items.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('')),
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Full-screen failure (no items loaded at all)
    if (state.status == TagDetailStatus.failure && state.items.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            state.tag?.name ?? '',
            style: theme.textTheme.titleLarge,
          ),
        ),
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: EmptyStateView(
                icon: Icons.label_off_outlined,
                title: 'Couldn\'t load tag items.',
                action: TextButton(
                  onPressed: controller.load,
                  child: const Text('Try again'),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          state.tag?.name ?? '',
          style: theme.textTheme.titleLarge,
        ),
        backgroundColor: theme.colorScheme.surface,
      ),
      body: CustomScrollView(
        slivers: [
          // Tag header card
          SliverToBoxAdapter(
            child: Card(
              margin: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.md,
                0,
              ),
              color: theme.colorScheme.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Row(
                  children: [
                    // Color swatch
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _parseTagColor(
                          state.tag?.color ?? '',
                          theme,
                        ),
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.tag?.name ?? '',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            '${state.tag?.itemCount ?? state.total} items tagged',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Section header "Items"
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                12,
                HoomiSpacing.md,
                HoomiSpacing.sm,
              ),
              child: Text(
                'ITEMS',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),

          // Empty state
          if (state.status == TagDetailStatus.empty)
            SliverFillRemaining(
              child: EmptyStateView(
                icon: Icons.label_off_outlined,
                title: 'No items with this tag',
                subtitle: 'Add this tag to an item to see it here.',
              ),
            )
          else ...[
            // Item list
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = state.items[index];
                  final value = item.insuranceValue ?? item.purchasePrice;
                  return ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                      child: item.thumbnailId != null || item.imageId != null
                          ? SizedBox(
                              width: 60,
                              height: 60,
                              child: Icon(
                                Icons.image_outlined,
                                size: 32,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            )
                          : Container(
                              width: 60,
                              height: 60,
                              color: theme.colorScheme.surfaceContainerHighest,
                              child: Icon(
                                Icons.inventory_2_outlined,
                                size: 32,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                    ),
                    title: Text(
                      item.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    subtitle: Text(
                      item.location?.name ?? '',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    trailing: value != null
                        ? Text(
                            value.toString(),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          )
                        : null,
                  );
                },
                childCount: state.items.length,
              ),
            ),

            // Pagination footer
            if (state.hasMore)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                  child: state.isLoadingMore
                      ? LinearProgressIndicator(
                          color: theme.colorScheme.primary,
                        )
                      : Center(
                          child: TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: theme.colorScheme.primary,
                            ),
                            onPressed: controller.loadMore,
                            child: const Text('Load more items'),
                          ),
                        ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Color _parseTagColor(String hex, ThemeData theme) {
    if (hex.isEmpty || !isValidTagHexColor(hex)) {
      return theme.colorScheme.primaryContainer;
    }
    final value = int.tryParse(hex.replaceAll('#', ''), radix: 16);
    if (value == null) return theme.colorScheme.primaryContainer;
    return Color(value | 0xFF000000);
  }
}
