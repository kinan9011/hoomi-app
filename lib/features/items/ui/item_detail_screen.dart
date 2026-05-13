import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/data/dashboard_controller.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../data/item_detail_controller.dart';
import '../data/items_controller.dart';
import 'widgets/item_delete_dialog.dart';
import 'widgets/item_detail_header.dart';
import 'widgets/item_detail_sections.dart';
import 'widgets/item_maintenance_timeline.dart';
import 'widgets/item_photo_gallery.dart';

class ItemDetailScreen extends ConsumerWidget {
  const ItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemDetailControllerProvider(itemId));
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);

    if (state.status == ItemDetailStatus.loading && state.detail == null) {
      return Scaffold(
        body: LoadingView(
          message: l10n.itemDetailLoading,
          semanticsLabel: l10n.itemDetailLoading,
        ),
      );
    }

    if (state.status == ItemDetailStatus.notFound && state.detail == null) {
      return Scaffold(
        body: Center(
          child: EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.itemDetailNotFoundTitle,
            subtitle: l10n.itemDetailNotFoundBody,
            action: FilledButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(l10n.itemBackToInventory),
            ),
          ),
        ),
      );
    }

    if (state.status == ItemDetailStatus.failure && state.detail == null) {
      return Scaffold(
        body: ErrorView(
          message: l10n.itemDetailLoadError,
          retryLabel: l10n.itemDetailRetry,
          onRetry: controller.retry,
        ),
      );
    }

    final detail = state.detail;
    if (detail == null) {
      return const SizedBox.shrink();
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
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
                          onEdit: () => context.go(AppRoutes.itemEdit(itemId)),
                          onDelete: () => _showDeleteDialog(
                            context,
                            ref,
                            detail.name,
                            controller,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemDetailSections(item: detail, path: state.path),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemMaintenanceTimeline(entries: state.maintenance),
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
                              const SizedBox(height: HoomiSpacing.md),
                              ItemMaintenanceTimeline(
                                entries: state.maintenance,
                              ),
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
                                onEdit: () =>
                                    context.go(AppRoutes.itemEdit(itemId)),
                                onDelete: () => _showDeleteDialog(
                                  context,
                                  ref,
                                  detail.name,
                                  controller,
                                ),
                              ),
                              const SizedBox(height: HoomiSpacing.md),
                              ItemDetailSections(
                                item: detail,
                                path: state.path,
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
        ),
      ),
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
