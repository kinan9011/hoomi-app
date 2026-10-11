import 'dart:io' show File;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import '../../auth/auth_controller.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/item_detail_controller.dart';
import 'widgets/duplicate_item_dialog.dart';
import 'widgets/item_detail_attachment_adder.dart';
import 'widgets/item_delete_dialog.dart';
import 'widgets/label_maker_dialog.dart';
import 'conflict_review_sheet.dart';
import 'widgets/tabs/activity_tab_view.dart';
import 'widgets/tabs/condition_history_tab_view.dart';
import 'widgets/tabs/details_tab_view.dart';
import 'widgets/tabs/lending_tab_view.dart';
import 'widgets/tabs/maintenance_tab_view.dart';

final showAllFieldsProvider = StateProvider.autoDispose<bool>((ref) => true);

class ItemDetailScreen extends ConsumerWidget {
  const ItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  Future<void> _copyLink(BuildContext context, AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    final path = Uri.parse('/items/${itemId}').toString();
    await Clipboard.setData(ClipboardData(text: path));
    messenger.showSnackBar(SnackBar(content: Text(l10n.shareLinkCopied)));
  }

  Future<void> _showAttachmentAdder(
    BuildContext context,
    WidgetRef ref,
    String category,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    const fileTooLargeBytes =
        25 * 1024 * 1024; // matches form guard (file_picker.dart path)
    final tooLarge = l10n.fileTooLargeAttachment;

    showItemDetailAttachmentSourceSheet(
      context,
      category: category,
      onDraft: (draft) async {
        // ponytail: server is the real gate; this client check covers
        // web (draft.bytes) and native (draft.filePath via dart:io).
        // Camera/gallery paths skip the guard because XFile exposes size
        // only on some versions; add async file length there if needed.
        int? size;
        if (draft.bytes != null) {
          size = draft.bytes!.length;
        } else if (!kIsWeb && draft.filePath.isNotEmpty) {
          size = File(draft.filePath).lengthSync();
        }
        if (size != null && size > fileTooLargeBytes) {
          messenger
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(tooLarge)));
          return;
        }
        await ref
            .read(itemDetailControllerProvider(itemId).notifier)
            .uploadAttachment(draft);
        if (!context.mounted) return;
        if (ref
                .read(itemDetailControllerProvider(itemId))
                .mediaMutationStatus ==
            ItemMediaMutationStatus.failure) {
          messenger
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.itemMediaMutationFailure)),
            );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemDetailControllerProvider(itemId));
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    final showAll = ref.watch(showAllFieldsProvider);

    if (state.status == ItemDetailStatus.loading && state.detail == null) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: LoadingView(
            message: l10n.itemDetailLoading,
            semanticsLabel: l10n.itemDetailLoading,
          ),
        ),
      );
    }

    if (state.status == ItemDetailStatus.notFound && state.detail == null) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: Center(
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
        ),
      );
    }

    if (state.status == ItemDetailStatus.failure && state.detail == null) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: ErrorView(
            message: l10n.itemDetailLoadError,
            retryLabel: l10n.itemDetailRetry,
            onRetry: controller.retry,
          ),
        ),
      );
    }

    final detail = state.detail;
    if (detail == null) {
      return const SizedBox.shrink();
    }

    final user = ref.watch(authControllerProvider).user;
    final canWrite = user?.can('items:write') ?? false;
    final canEdit = canWrite || (user?.can('items:edit') ?? false);
    final canDelete = user?.can('items:delete') ?? false;
    final showMenu = canEdit || canDelete || canWrite;
    final isActionInFlight = state.actionStatus == ItemActionStatus.submitting;

    return DefaultTabController(
      length: 5,
      child: Builder(
        builder: (context) {
          // Access the TabController provided by DefaultTabController
          final tabController = DefaultTabController.of(context);

          return Scaffold(
            appBar: AppBar(
              title: Text(detail.name),
              bottom: isActionInFlight
                  ? const PreferredSize(
                      preferredSize: Size.fromHeight(4.0),
                      child: LinearProgressIndicator(),
                    )
                  : null,
              actions: [
                IconButton(
                  icon: const Icon(Icons.qr_code),
                  tooltip: l10n.printLabelTooltip,
                  onPressed: () {
                    final useAsset = detail.assetId.isNotEmpty;
                    final path = useAsset
                        ? '/api/v1/labelmaker/asset/${detail.assetId}'
                        : '/api/v1/labelmaker/item/${detail.id}';
                    LabelMakerDialog.show(
                      context,
                      qrPayload: useAsset ? detail.assetId : detail.id,
                      labelPath: path,
                      title: detail.name,
                    );
                  },
                ),
                if (canEdit)
                  IconButton(
                    icon: const Icon(Icons.edit),
                    tooltip: l10n.edit,
                    onPressed: () {
                      context.push(Routes.itemsEdit_(id: itemId));
                    },
                  ),
                if (showMenu)
                  PopupMenuButton<String>(
                    enabled: !isActionInFlight,
                    onSelected: (value) async {
                      switch (value) {
                        case 'duplicate':
                          if (context.mounted) {
                            await showDialog<void>(
                              context: context,
                              builder: (_) =>
                                  DuplicateItemDialog(itemId: itemId),
                            );
                          }
                        case 'link':
                          if (context.mounted) {
                            _copyLink(context, l10n);
                          }
                        case 'showAll':
                          ref.read(showAllFieldsProvider.notifier).state =
                              !showAll;
                        case 'subitem':
                          if (context.mounted) {
                            context.push(
                              Uri(
                                path: Routes.itemsNew_,
                                queryParameters: {'parentId': itemId},
                              ).toString(),
                            );
                          }
                        case 'template':
                          if (!context.mounted) return;
                          final messenger = ScaffoldMessenger.of(context);
                          final success = await controller.saveAsTemplate();
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(
                                success
                                    ? l10n.saveAsTemplateSuccess
                                    : l10n.saveAsTemplateError,
                              ),
                              action: success
                                  ? null
                                  : SnackBarAction(
                                      label: l10n.saveAsTemplateRetry,
                                      onPressed: () =>
                                          controller.saveAsTemplate(),
                                    ),
                            ),
                          );
                        case 'delete':
                          if (!context.mounted) return;
                          final messenger = ScaffoldMessenger.of(context);
                          final router = GoRouter.of(context);
                          await ItemDeleteDialog.show(
                            context,
                            itemName: detail.name,
                            onConfirm: () async {
                              await controller.deleteItem();
                              if (!context.mounted) return;
                              final deleteState = ref.read(
                                itemDetailControllerProvider(itemId),
                              );
                              final ok =
                                  deleteState.deleteStatus ==
                                  ItemDeleteStatus.success;
                              final queued =
                                  deleteState.deleteError
                                      is QueuedOfflineException;
                              messenger.showSnackBar(
                                SnackBar(
                                  content: Text(
                                    queued
                                        ? l10n.savedOfflineWillSync
                                        : ok
                                        ? l10n.deleteItemSuccess
                                        : l10n.deleteItemError,
                                  ),
                                ),
                              );
                              if (ok) {
                                if (router.canPop()) {
                                  router.pop();
                                } else {
                                  router.go(Routes.dashboard_);
                                }
                              }
                            },
                          );
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'link',
                        child: Row(
                          children: [
                            const Icon(Icons.link, size: 18),
                            const SizedBox(width: 8),
                            Text(l10n.copyItemLinkTooltip),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'showAll',
                        child: Row(
                          children: [
                            Icon(
                              showAll
                                  ? Icons.check_box
                                  : Icons.check_box_outline_blank,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(l10n.showAllFieldsTooltip),
                          ],
                        ),
                      ),
                      if (canWrite) ...[
                        PopupMenuItem(
                          value: 'duplicate',
                          child: Row(
                            children: [
                              const Icon(Icons.copy_all_outlined, size: 18),
                              const SizedBox(width: 8),
                              Text(l10n.duplicateItemMenuLabel),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'subitem',
                          child: Row(
                            children: [
                              const Icon(Icons.add_box_outlined, size: 18),
                              const SizedBox(width: 8),
                              Text(l10n.createSubItemMenuLabel),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'template',
                          child: Row(
                            children: [
                              const Icon(Icons.save_outlined, size: 18),
                              const SizedBox(width: 8),
                              Text(l10n.saveAsTemplateMenuLabel),
                            ],
                          ),
                        ),
                      ],
                      if (canDelete)
                        PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(
                                Icons.delete_outline,
                                size: 18,
                                color: Theme.of(context).colorScheme.error,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                l10n.itemDeleteTooltip,
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
              ],
            ),
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Determine if we are on a wide screen (desktop/tablet landscape)
                  final isWideScreen = constraints.maxWidth >= 800;

                  final tabViews = [
                    DetailsTabView(
                      itemId: itemId,
                      detail: detail,
                      path: state.path,
                      showAll: showAll,
                      onSetPrimary: controller.setPrimaryPhoto,
                      canWrite: canWrite,
                      onAddAttachment: (category) =>
                          _showAttachmentAdder(context, ref, category),
                    ),
                    MaintenanceTabView(itemId: itemId),
                    LendingTabView(itemId: itemId),
                    ActivityTabView(itemId: itemId),
                    ConditionHistoryTabView(itemId: itemId),
                  ];

                  if (isWideScreen) {
                    // Desktop/Web Layout: NavigationRail on the left, content on the right
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedBuilder(
                          animation: tabController,
                          builder: (context, child) {
                            return NavigationRail(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.surface,
                              selectedIndex: tabController.index,
                              onDestinationSelected: (index) {
                                tabController.animateTo(index);
                              },
                              labelType: NavigationRailLabelType.all,
                              selectedLabelTextStyle: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                              unselectedLabelTextStyle: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                                  ),
                              destinations: [
                                NavigationRailDestination(
                                  icon: const Icon(Icons.info_outline),
                                  selectedIcon: const Icon(Icons.info),
                                  label: Text(l10n.tabDetails),
                                ),
                                NavigationRailDestination(
                                  icon: const Icon(Icons.build_circle_outlined),
                                  selectedIcon: const Icon(Icons.build_circle),
                                  label: Text(l10n.tabMaintenance),
                                ),
                                NavigationRailDestination(
                                  icon: const Icon(Icons.handshake_outlined),
                                  selectedIcon: const Icon(Icons.handshake),
                                  label: Text(l10n.tabLending),
                                ),
                                NavigationRailDestination(
                                  icon: const Icon(Icons.history_outlined),
                                  selectedIcon: const Icon(Icons.history),
                                  label: Text(l10n.tabActivity),
                                ),
                                NavigationRailDestination(
                                  icon: const Icon(Icons.fact_check_outlined),
                                  selectedIcon: const Icon(Icons.fact_check),
                                  label: Text(l10n.tabConditionHistory),
                                ),
                              ],
                            );
                          },
                        ),
                        const VerticalDivider(thickness: 1, width: 1),
                        Expanded(
                          child: ColoredBox(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest
                                .withOpacity(0.3),
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.all(24.0),
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 1000,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      // CONFLICT-04: compact badge when the
                                      // active item has an unreviewed conflict
                                      // trace. Sits above the tab content; the
                                      // slot collapses to SizedBox.shrink()
                                      // when the count is 0.
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 8.0,
                                        ),
                                        child: Consumer(
                                          builder: (context, ref, _) {
                                            final activeId = ref.watch(
                                              itemDetailControllerProvider(
                                                itemId,
                                              ).select((s) => s.detail?.id),
                                            );
                                            if (activeId == null) {
                                              return const SizedBox.shrink();
                                            }
                                            return ConflictResolvedBadge(
                                              entityType: 'item',
                                              entityId: activeId,
                                            );
                                          },
                                        ),
                                      ),
                                      Card(
                                        margin: EdgeInsets.zero,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          side: BorderSide(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.outlineVariant,
                                            width: 1,
                                          ),
                                        ),
                                        clipBehavior: Clip.antiAlias,
                                        child: SizedBox(
                                          height: 600,
                                          child: TabBarView(
                                            controller: tabController,
                                            children: tabViews,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }

                  // Mobile Layout: NestedScrollView so the header collapses when
                  // scrolling and the TabBar stays pinned.
                  return NestedScrollView(
                    headerSliverBuilder: (context, innerBoxIsScrolled) => [
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: _TabBarDelegate(
                          tabController: tabController,
                          tabLabels: [
                            l10n.tabDetails,
                            l10n.tabMaintenance,
                            l10n.tabLending,
                            l10n.tabActivity,
                            l10n.tabConditionHistory,
                          ],
                        ),
                      ),
                    ],
                    body: TabBarView(
                      controller: tabController,
                      children: tabViews,
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate({required this.tabController, required this.tabLabels});

  final TabController tabController;
  final List<String> tabLabels;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: Theme.of(context).appBarTheme.backgroundColor ?? colors.surface,
      elevation: overlapsContent ? 1 : 0,
      child: TabBar(
        controller: tabController,
        labelStyle: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        indicatorColor: colors.primary,
        indicatorWeight: 2.0,
        labelColor: colors.primary,
        unselectedLabelColor: colors.onSurfaceVariant,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        tabs: [for (final label in tabLabels) Tab(text: label)],
      ),
    );
  }

  @override
  double get maxExtent => kTextTabBarHeight;

  @override
  double get minExtent => kTextTabBarHeight;

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) =>
      oldDelegate.tabController != tabController ||
      oldDelegate.tabLabels != tabLabels;
}
