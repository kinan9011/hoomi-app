import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/ui/widgets/item_card.dart';
import '../data/tag_detail_controller.dart';
import '../data/tags_providers.dart';
import 'widgets/tag_color_dot.dart';
import 'widgets/tag_delete_dialog.dart';
import 'widgets/tag_editor_sheet.dart';

class TagDetailScreen extends ConsumerWidget {
  const TagDetailScreen({super.key, required this.tagId});

  final String tagId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tagDetailControllerProvider(tagId));
    final controller = ref.read(tagDetailControllerProvider(tagId).notifier);
    final perms = ref.watch(tagPermissionsProvider);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;
    final l10n = AppLocalizations.of(context)!;
    final tag = state.tag;

    // The screen keeps its own AppBar in every state so Back is always there.
    PreferredSizeWidget appBar({List<Widget>? actions}) => AppBar(
      title: Text(
        tag?.name ?? l10n.navTags,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      backgroundColor: colors.bg,
      actions: actions,
    );

    if (tag == null) {
      final Widget body;
      if (state.status == TagDetailStatus.failure) {
        final notFound = state.error is NotFoundException;
        body = ErrorView(
          message: notFound ? l10n.tagDetailNotFound : l10n.tagDetailLoadFailed,
          retryLabel: notFound ? null : l10n.retry,
          onRetry: notFound ? null : controller.load,
        );
      } else {
        body = const LoadingView();
      }
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: appBar(),
        body: SafeArea(child: body),
      );
    }

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: appBar(
        actions: [
          if (perms.edit)
            IconButton(
              tooltip: l10n.tagsMenuEdit,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () async {
                final saved = await TagEditorSheet.show(context, tag: tag);
                if (saved != null) controller.load();
              },
            ),
          if (perms.delete)
            IconButton(
              tooltip: l10n.tagsMenuDelete,
              icon: Icon(Icons.delete_outline, color: colors.danger),
              onPressed: () => _confirmDelete(context, ref, controller),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: RefreshIndicator(
              onRefresh: controller.load,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Card(
                      margin: const EdgeInsets.fromLTRB(
                        HoomiSpacing.md,
                        HoomiSpacing.md,
                        HoomiSpacing.md,
                        0,
                      ),
                      color: colors.surfaceAlt,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusLg,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(HoomiSpacing.md),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TagColorDot(color: tag.color, size: 32),
                            const SizedBox(width: HoomiSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tag.name,
                                    style: textTheme.titleLarge?.copyWith(
                                      color: colors.ink,
                                    ),
                                  ),
                                  if (tag.description.isNotEmpty) ...[
                                    const SizedBox(height: HoomiSpacing.xs),
                                    Text(
                                      tag.description,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colors.inkSoft,
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: HoomiSpacing.xs),
                                  Text(
                                    // The paged total follows the item
                                    // filter; the tag's count may lag a WS
                                    // refresh behind.
                                    l10n.tagsItemCount(
                                      state.status == TagDetailStatus.empty
                                          ? 0
                                          : state.total,
                                    ),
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
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        HoomiSpacing.md,
                        HoomiSpacing.lg,
                        HoomiSpacing.md,
                        HoomiSpacing.sm,
                      ),
                      child: Semantics(
                        header: true,
                        child: Text(
                          l10n.tagDetailItemsHeader,
                          style: textTheme.titleSmall?.copyWith(
                            color: colors.inkSoft,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (state.status == TagDetailStatus.empty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyStateView(
                        icon: Icons.label_off_outlined,
                        title: l10n.tagDetailEmptyTitle,
                        subtitle: l10n.tagDetailEmptySubtitle,
                      ),
                    )
                  else ...[
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.md,
                      ),
                      sliver: SliverList.separated(
                        itemCount: state.items.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: HoomiSpacing.sm),
                        itemBuilder: (context, index) {
                          final item = state.items[index];
                          return ItemCard(
                            item: item,
                            isSelected: false,
                            isSelectionMode: false,
                            onTap: () =>
                                context.push(Routes.itemsDetail_(id: item.id)),
                          );
                        },
                      ),
                    ),
                    if (state.hasMore)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(HoomiSpacing.md),
                          child: Center(
                            child: state.isLoadingMore
                                ? const SizedBox.square(
                                    dimension: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : TextButton(
                                    onPressed: controller.loadMore,
                                    child: Text(l10n.tagDetailLoadMore),
                                  ),
                          ),
                        ),
                      ),
                    const SliverToBoxAdapter(
                      child: SizedBox(height: HoomiSpacing.lg),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    TagDetailController controller,
  ) async {
    final state = ref.read(tagDetailControllerProvider(tagId));
    final tag = state.tag;
    if (tag == null) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final confirmed = await TagDeleteDialog.show(
      context,
      tagName: tag.name,
      itemCount: state.total,
    );
    if (!confirmed) return;
    final error = await controller.deleteTag();
    // 404: already gone (deleted on another device) — leave like a delete.
    if (error != null && error is! NotFoundException) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(tagMutationErrorMessage(error, l10n, deleting: true)),
        ),
      );
      return;
    }
    refreshTagViews(ref);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          error == null
              ? l10n.tagsDeleted(tag.name)
              : tagMutationErrorMessage(error, l10n, deleting: true),
        ),
      ),
    );
    if (router.canPop()) {
      router.pop();
    } else {
      router.go(Routes.tags_);
    }
  }
}
