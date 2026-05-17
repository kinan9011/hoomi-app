import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routing/app_router.dart';
import '../../../../../core/theme/breakpoints.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../dashboard/data/dashboard_controller.dart';
import '../../../../locations/data/taxonomy_controller.dart';
import '../../../data/item_detail_controller.dart';
import '../../../data/items_controller.dart';
import '../../../models/item_models.dart';
import '../item_delete_dialog.dart';
import '../item_detail_header.dart';
import '../item_detail_sections.dart';
import '../item_photo_gallery.dart';

class DetailsTabView extends StatelessWidget {
  const DetailsTabView({
    super.key,
    required this.itemId,
    required this.detail,
    required this.path,
    required this.showAll,
    this.onSetPrimary,
    this.canWrite = true,
  });

  final String itemId;
  final ItemDetail detail;
  final List<ItemPathEntry> path;
  final bool showAll;
  final void Function(String attachmentId)? onSetPrimary;
  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final l10n = AppLocalizations.of(context)!;
        final state = ref.watch(itemDetailControllerProvider(itemId));
        final controller =
            ref.read(itemDetailControllerProvider(itemId).notifier);

        return RefreshIndicator(
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final content = breakpoint == LayoutBreakpoint.compact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ItemPhotoGallery(photos: detail.photos),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemDetailHeader(
                          item: detail,
                          onBack: () => Navigator.of(context).maybePop(),
                          onShare: () {},
                          onEdit: canWrite
                              ? () => context.go(AppRoutes.itemEdit(itemId))
                              : null,
                          onDelete: canWrite
                              ? () => _showDeleteDialog(
                                    context,
                                    ref,
                                    detail.name,
                                    controller,
                                  )
                              : null,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemDetailSections(
                          item: detail,
                          path: path,
                          showAll: showAll,
                          onSetPrimary: onSetPrimary,
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Column(
                            children: [
                              ItemPhotoGallery(photos: detail.photos),
                            ],
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.lg),
                        Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ItemDetailHeader(
                                item: detail,
                                onBack: () => Navigator.of(context).maybePop(),
                                onShare: () {},
                                onEdit: canWrite
                                    ? () =>
                                        context.go(AppRoutes.itemEdit(itemId))
                                    : null,
                                onDelete: canWrite
                                    ? () => _showDeleteDialog(
                                          context,
                                          ref,
                                          detail.name,
                                          controller,
                                        )
                                    : null,
                              ),
                              const SizedBox(height: HoomiSpacing.md),
                              ItemDetailSections(
                                item: detail,
                                path: path,
                                showAll: showAll,
                                onSetPrimary: onSetPrimary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (state.isRefreshing) ...[
                          const LinearProgressIndicator(),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        if (state.error != null && state.detail != null) ...[
                          Card(
                            child: ListTile(
                              leading: const Icon(Icons.error_outline),
                              title: Text(l10n.itemDetailStaleWarning),
                              trailing: TextButton(
                                onPressed: controller.retry,
                                child: Text(l10n.retry),
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        if (state.mediaMutationStatus ==
                                ItemMediaMutationStatus.failure &&
                            state.detail != null) ...[
                          Card(
                            child: ListTile(
                              leading: const Icon(Icons.warning_amber_outlined),
                              title: Text(l10n.itemMediaMutationFailure),
                              trailing: TextButton(
                                onPressed:
                                    controller.clearMediaMutationFeedback,
                                child: Text(l10n.dismiss),
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        content,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    String itemName,
    ItemDetailController controller,
  ) {
    return showDialog<void>(
      context: context,
      builder: (context) => ItemDeleteDialog(
        itemName: itemName,
        onConfirm: () async {
          await controller.deleteItem();
          final deleteStatus = ref
              .read(itemDetailControllerProvider(itemId))
              .deleteStatus;
          if (!context.mounted || deleteStatus != ItemDeleteStatus.success) {
            return;
          }

          await ref
              .read(itemsControllerProvider.notifier)
              .refreshAfterItemMutation();
          await ref.read(dashboardControllerProvider.notifier).refresh();
          await ref.read(taxonomyControllerProvider.notifier).refresh();
          if (context.mounted) {
            context.go(AppRoutes.items);
          }
        },
      ),
    );
  }
}
