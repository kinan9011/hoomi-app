import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/ui/widgets/item_card.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../../locations/ui/widgets/room_identity.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/tag_detail_controller.dart';
import '../data/tags_providers.dart';
import '../models/tag_models.dart';
import 'widgets/tag_color_dot.dart';
import 'widgets/tag_delete_dialog.dart';
import 'widgets/tag_editor_sheet.dart';

/// Tag detail (Detail pattern): a header card in the tag's colour with its
/// description and count, then the tagged items.
class TagDetailScreen extends ConsumerWidget {
  const TagDetailScreen({super.key, required this.tagId});

  final String tagId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tagDetailControllerProvider(tagId));
    final controller = ref.read(tagDetailControllerProvider(tagId).notifier);
    final perms = ref.watch(tagPermissionsProvider);
    final taxonomy = ref.watch(taxonomyControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final tag = state.tag;

    // The top bar stays in every state so Back is always there.
    final top = shellTopBar(
      context,
      actions: [
        if (tag != null && perms.edit)
          HIconButton(
            icon: Icons.edit_outlined,
            label: l10n.tagsMenuEdit,
            onPressed: () async {
              final saved = await TagEditorSheet.show(context, tag: tag);
              if (saved != null) controller.load();
            },
          ),
        if (tag != null && perms.delete)
          PopupMenuButton<int>(
            tooltip: l10n.tagsMoreActions(tag.name),
            icon: const Icon(Icons.more_horiz_rounded),
            style: IconButton.styleFrom(
              backgroundColor: context.glass.bar.color,
              side: BorderSide(color: context.glass.rim),
              fixedSize: const Size.square(44),
            ),
            onSelected: (_) => _confirmDelete(context, ref, controller),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 0,
                child: Text(
                  l10n.tagsMenuDelete,
                  style: TextStyle(color: context.glass.danger.fg),
                ),
              ),
            ],
          ),
      ],
    );

    final List<Widget> children;
    if (tag == null) {
      if (state.status == TagDetailStatus.failure) {
        final notFound = state.error is NotFoundException;
        children = [
          ErrorView(
            message: notFound
                ? l10n.tagDetailNotFound
                : l10n.tagDetailLoadFailed,
            retryLabel: notFound ? null : l10n.retry,
            onRetry: notFound ? null : controller.load,
          ),
        ];
      } else {
        children = [const SizedBox(height: 320, child: LoadingView())];
      }
    } else {
      children = [
        DetailLayout(
          hero: _TagHeader(
            tag: tag,
            // The paged total follows the item filter; the tag's count may
            // lag a WS refresh behind.
            count: state.status == TagDetailStatus.empty ? 0 : state.total,
          ),
          body: [
            SecTitle(title: l10n.tagDetailItemsHeader),
            if (state.status == TagDetailStatus.empty)
              EmptyStateView(
                icon: Icons.label_off_outlined,
                title: l10n.tagDetailEmptyTitle,
                subtitle: l10n.tagDetailEmptySubtitle,
              )
            else ...[
              GlassList(
                children: [
                  for (final item in state.items)
                    ItemCard(
                      item: item,
                      // Same room hue + "Room · spot" as the items list.
                      room: roomFor(taxonomy, item.location?.id),
                      layout: ItemCardLayout.row,
                      isSelected: false,
                      isSelectionMode: false,
                      onTap: () =>
                          context.push(Routes.itemsDetail_(id: item.id)),
                    ),
                ],
              ),
              if (state.hasMore)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Center(
                    child: state.isLoadingMore
                        ? const Padding(
                            padding: EdgeInsets.all(12),
                            child: SizedBox.square(
                              dimension: 24,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        : HButton.ghost(
                            label: l10n.tagDetailLoadMore,
                            onPressed: controller.loadMore,
                          ),
                  ),
                ),
            ],
          ],
        ),
      ];
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: top,
        onRefresh: tag == null ? null : controller.load,
        children: children,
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

/// Header card tinted with the tag's colour: tone square, name,
/// description and item count.
class _TagHeader extends StatelessWidget {
  const _TagHeader({required this.tag, required this.count});

  final InventoryTag tag;
  final int count;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final color = parseTagColor(tag.color);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: GlassCard(
        tintHue: color == null ? null : HoomiColors.hueOf(color),
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TagToneIcon(color: tag.color, size: 64),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      tag.name,
                      style: hText(
                        context,
                        24,
                        weight: FontWeight.w800,
                        height: 1.15,
                      ),
                    ),
                  ),
                  if (tag.description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      tag.description,
                      style: hText(context, 15, color: g.inkSoft),
                    ),
                  ],
                  const SizedBox(height: 6),
                  Text(
                    l10n.tagsItemCount(count),
                    style: hText(
                      context,
                      14,
                      weight: FontWeight.w700,
                      color: g.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
