import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../data/tag_detail_controller.dart';
import '../models/tag_models.dart';
import 'widgets/tag_delete_dialog.dart';
import 'widgets/tag_inline_editor.dart';

class TagDetailScreen extends ConsumerWidget {
  const TagDetailScreen({super.key, required this.tagId});

  final String tagId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tagDetailControllerProvider(tagId));
    final controller = ref.read(tagDetailControllerProvider(tagId).notifier);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;

    // Full-screen loading (initial load, no items yet)
    if (state.status == TagDetailStatus.loading && state.items.isEmpty) {
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: AppBar(title: const Text('')),
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(
                  color: colors.accent,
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
        backgroundColor: colors.bg,
        appBar: AppBar(
          title: Text(
            state.tag?.name ?? '',
            style: textTheme.titleLarge,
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
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: Text(
          state.tag?.name ?? '',
          style: textTheme.titleLarge,
        ),
        backgroundColor: colors.surface,
        actions: [
          IconButton(
            tooltip: 'Edit tag',
            icon: const Icon(Icons.edit_outlined),
            color: colors.inkSoft,
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => TagInlineEditor(
                initialTag: state.tag,
                onDone: controller.reload,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Delete tag',
            icon: const Icon(Icons.delete_outline),
            color: colors.danger,
            onPressed: () => TagDeleteDialog.show(
              context,
              tagName: state.tag?.name ?? '',
              itemCount: state.tag?.itemCount ?? state.total,
              onConfirm: () => controller.deleteTag(context),
            ),
          ),
        ],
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
              color: colors.surfaceAlt,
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
                          colors,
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
                            style: textTheme.headlineMedium?.copyWith(
                              color: colors.ink,
                            ),
                          ),
                          if (state.tag?.description?.isNotEmpty == true) ...[
                            SizedBox(height: HoomiSpacing.xs),
                            Text(
                              state.tag!.description!,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colors.inkSoft,
                              ),
                            ),
                          ],
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            '${state.tag?.itemCount ?? state.total} items tagged',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.inkSoft,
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
                style: textTheme.bodySmall?.copyWith(
                  color: colors.inkSoft,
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
                                color: colors.inkSoft,
                              ),
                            )
                          : Container(
                              width: 60,
                              height: 60,
                              color: colors.surfaceAlt,
                              child: Icon(
                                Icons.inventory_2_outlined,
                                size: 32,
                                color: colors.inkSoft,
                              ),
                            ),
                    ),
                    title: Text(
                      item.name,
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.ink,
                      ),
                    ),
                    subtitle: Text(
                      item.location?.name ?? '',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.inkSoft,
                      ),
                    ),
                    trailing: value != null
                        ? Text(
                            value.toString(),
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.inkSoft,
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
                          color: colors.accent,
                        )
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
        ],
      ),
    );
  }

  Color _parseTagColor(String hex, HoomiColors colors) {
    if (hex.isEmpty || !isValidTagHexColor(hex)) {
      return colors.accentSoft;
    }
    final value = int.tryParse(hex.replaceAll('#', ''), radix: 16);
    if (value == null) return colors.accentSoft;
    return Color(value | 0xFF000000);
  }
}
