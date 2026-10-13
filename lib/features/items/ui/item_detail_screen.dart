import 'dart:io' show File;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import '../../auth/auth_controller.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/item_detail_controller.dart';
import '../data/items_controller.dart';
import '../models/item_models.dart';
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

class ItemDetailScreen extends ConsumerStatefulWidget {
  const ItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

enum _MenuAction { link, showAll, duplicate, subitem, template, delete }

class _ItemDetailScreenState extends ConsumerState<ItemDetailScreen> {
  String get itemId => widget.itemId;

  @override
  void initState() {
    super.initState();
    // The edit form returns here with `context.go(detail)`, which builds a
    // fresh screen while the (still-listened) provider keeps the pre-edit
    // detail. Re-fetch whenever we mount onto an already-loaded provider.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (ref.read(itemDetailControllerProvider(itemId)).detail != null) {
        ref.read(itemDetailControllerProvider(itemId).notifier).refresh();
      }
    });
  }

  Future<void> _copyLink(BuildContext context, AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    // App deep link (registered in AndroidManifest / Info.plist), not a bare
    // route path that nothing can open.
    final link = Uri(scheme: 'hoomi', host: 'items', path: '/$itemId');
    await Clipboard.setData(ClipboardData(text: link.toString()));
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

  /// Shared by the loading / not-found / error states so the user always has
  /// a way back (deep links have nothing to pop to).
  Widget _stateScaffold(BuildContext context, Widget body) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(child: body),
    );
  }

  void _leave(BuildContext context) {
    final router = GoRouter.of(context);
    if (router.canPop()) {
      router.pop();
    } else {
      router.go(Routes.items_);
    }
  }

  Future<void> _delete(BuildContext context, ItemDetail detail) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    // Captured now: the list provider outlives this screen, the detail one
    // does not.
    final itemsNotifier = ref.exists(itemsControllerProvider)
        ? ref.read(itemsControllerProvider.notifier)
        : null;

    await ItemDeleteDialog.show(
      context,
      itemName: detail.name,
      onConfirm: () async {
        await controller.deleteItem();
        if (!context.mounted) return;
        final deleteState = ref.read(itemDetailControllerProvider(itemId));
        final ok = deleteState.deleteStatus == ItemDeleteStatus.success;
        final queued = deleteState.deleteError is QueuedOfflineException;
        if (!ok) {
          messenger.showSnackBar(SnackBar(content: Text(l10n.deleteItemError)));
          return;
        }
        itemsNotifier?.refreshAfterItemMutation();
        messenger
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                queued
                    ? l10n.savedOfflineWillSync
                    : l10n.itemDetailMovedToTrash,
              ),
              // Undo needs the server's trash; an offline-queued delete has
              // not reached it yet.
              action: queued
                  ? null
                  : SnackBarAction(
                      label: l10n.itemDetailUndo,
                      onPressed: () async {
                        final restored = await controller.restoreItem();
                        itemsNotifier?.refreshAfterItemMutation();
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text(
                              restored
                                  ? l10n.trashRestoreSuccess
                                  : l10n.trashRestoreError,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          );
        if (router.canPop()) {
          router.pop();
        } else {
          router.go(Routes.items_);
        }
      },
    );
  }

  Future<void> _saveAsTemplate(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    final success = await controller.saveAsTemplate();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          success ? l10n.saveAsTemplateSuccess : l10n.saveAsTemplateError,
        ),
        action: success
            ? null
            : SnackBarAction(
                label: l10n.saveAsTemplateRetry,
                onPressed: () => _saveAsTemplate(context),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemDetailControllerProvider(itemId));
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    final showAll = ref.watch(showAllFieldsProvider);
    final detail = state.detail;

    if (detail == null) {
      switch (state.status) {
        case ItemDetailStatus.notFound:
          return _stateScaffold(
            context,
            Center(
              child: EmptyStateView(
                icon: Icons.search_off_outlined,
                title: l10n.itemDetailNotFoundTitle,
                subtitle: l10n.itemDetailNotFoundBody,
                action: FilledButton(
                  onPressed: () => _leave(context),
                  child: Text(l10n.itemBackToInventory),
                ),
              ),
            ),
          );
        case ItemDetailStatus.failure:
          return _stateScaffold(
            context,
            ErrorView(
              message: l10n.itemDetailLoadError,
              retryLabel: l10n.itemDetailRetry,
              onRetry: controller.retry,
            ),
          );
        case ItemDetailStatus.initial ||
            ItemDetailStatus.loading ||
            ItemDetailStatus.loaded:
          return _stateScaffold(
            context,
            LoadingView(
              message: l10n.itemDetailLoading,
              semanticsLabel: l10n.itemDetailLoading,
            ),
          );
      }
    }

    // Backend permission names (routes.go): items:create / items:edit /
    // items:delete, attachments:create. `items:write` is never granted by
    // the server; it is kept only as a legacy alias.
    final user = ref.watch(authControllerProvider).user;
    bool can(String p) => user?.can(p) ?? false;
    final legacyWrite = can('items:write');
    final canCreate = legacyWrite || can('items:create');
    final canEdit = legacyWrite || can('items:edit');
    final canDelete = can('items:delete');
    final canAttach = legacyWrite || can('attachments:create');
    final isActionInFlight = state.actionStatus == ItemActionStatus.submitting;

    PopupMenuItem<_MenuAction> menuItem(
      _MenuAction value,
      IconData icon,
      String label, {
      Color? color,
    }) {
      return PopupMenuItem(
        value: value,
        child: Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 12),
            // Flexible: long German labels at large text wrap instead of
            // overflowing the menu's 280dp max width.
            Flexible(
              child: Text(label, style: TextStyle(color: color)),
            ),
          ],
        ),
      );
    }

    return DefaultTabController(
      length: 5,
      child: Builder(
        builder: (context) {
          final tabController = DefaultTabController.of(context);

          return Scaffold(
            appBar: AppBar(
              title: Text(
                detail.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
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
                    LabelMakerDialog.show(
                      context,
                      qrPayload: useAsset ? detail.assetId : detail.id,
                      labelPath: useAsset
                          ? ItemsApiPaths.labelmakerAsset(detail.assetId)
                          : ItemsApiPaths.labelmakerItem(detail.id),
                      title: detail.name,
                    );
                  },
                ),
                if (canEdit)
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: l10n.edit,
                    onPressed: () async {
                      await context.push(Routes.itemsEdit_(id: itemId));
                      // Back-button return (save returns via `go`, handled
                      // in initState).
                      if (mounted) controller.refresh();
                    },
                  ),
                PopupMenuButton<_MenuAction>(
                  enabled: !isActionInFlight,
                  tooltip: l10n.itemDetailMoreActions,
                  onSelected: (value) async {
                    switch (value) {
                      case _MenuAction.duplicate:
                        await showDialog<void>(
                          context: context,
                          builder: (_) => DuplicateItemDialog(itemId: itemId),
                        );
                      case _MenuAction.link:
                        await _copyLink(context, l10n);
                      case _MenuAction.showAll:
                        ref.read(showAllFieldsProvider.notifier).state =
                            !showAll;
                      case _MenuAction.subitem:
                        context.push(
                          Uri(
                            path: Routes.itemsNew_,
                            queryParameters: {'parentId': itemId},
                          ).toString(),
                        );
                      case _MenuAction.template:
                        await _saveAsTemplate(context);
                      case _MenuAction.delete:
                        await _delete(context, detail);
                    }
                  },
                  itemBuilder: (context) => [
                    menuItem(
                      _MenuAction.link,
                      Icons.link,
                      l10n.copyItemLinkTooltip,
                    ),
                    CheckedPopupMenuItem(
                      value: _MenuAction.showAll,
                      checked: showAll,
                      child: Text(l10n.showAllFieldsTooltip),
                    ),
                    if (canCreate) ...[
                      menuItem(
                        _MenuAction.duplicate,
                        Icons.copy_all_outlined,
                        l10n.duplicateItemMenuLabel,
                      ),
                      menuItem(
                        _MenuAction.subitem,
                        Icons.add_box_outlined,
                        l10n.createSubItemMenuLabel,
                      ),
                      menuItem(
                        _MenuAction.template,
                        Icons.save_outlined,
                        l10n.saveAsTemplateMenuLabel,
                      ),
                    ],
                    if (canDelete) ...[
                      const PopupMenuDivider(),
                      menuItem(
                        _MenuAction.delete,
                        Icons.delete_outline,
                        l10n.itemDeleteTooltip,
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ],
                  ],
                ),
              ],
            ),
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWideScreen = constraints.maxWidth >= 800;

                  final tabViews = [
                    DetailsTabView(
                      itemId: itemId,
                      detail: detail,
                      path: state.path,
                      showAll: showAll,
                      onSetPrimary: canAttach
                          ? controller.setPrimaryPhoto
                          : null,
                      canWrite: canAttach,
                      canEditQuantity: canEdit,
                      onAddAttachment: (category) =>
                          _showAttachmentAdder(context, ref, category),
                    ),
                    MaintenanceTabView(itemId: itemId),
                    LendingTabView(itemId: itemId),
                    ActivityTabView(itemId: itemId),
                    ConditionHistoryTabView(itemId: itemId),
                  ];

                  if (isWideScreen) {
                    // Desktop/tablet: NavigationRail + content card that
                    // fills the remaining height (tabs scroll themselves).
                    final theme = Theme.of(context);
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedBuilder(
                          animation: tabController,
                          builder: (context, child) {
                            return NavigationRail(
                              backgroundColor: theme.colorScheme.surface,
                              selectedIndex: tabController.index,
                              onDestinationSelected: tabController.animateTo,
                              labelType: NavigationRailLabelType.all,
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
                            color: theme.colorScheme.surfaceContainerLowest,
                            child: Padding(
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
                                      // active item has an unreviewed
                                      // conflict trace; collapses when 0.
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 8,
                                        ),
                                        child: ConflictResolvedBadge(
                                          entityType: 'item',
                                          entityId: detail.id,
                                        ),
                                      ),
                                      Expanded(
                                        child: Card(
                                          margin: EdgeInsets.zero,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            side: BorderSide(
                                              color: theme
                                                  .colorScheme
                                                  .outlineVariant,
                                            ),
                                          ),
                                          clipBehavior: Clip.antiAlias,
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

                  // Mobile: pinned, scrollable TabBar over the tab views.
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
