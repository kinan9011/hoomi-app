import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../auth/auth_controller.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/item_detail_controller.dart';
import 'widgets/duplicate_item_dialog.dart';
import 'widgets/tabs/activity_tab_view.dart';
import 'widgets/tabs/condition_history_tab_view.dart';
import 'widgets/tabs/details_tab_view.dart';
import 'widgets/tabs/lending_tab_view.dart';
import 'widgets/tabs/maintenance_tab_view.dart';
import 'widgets/tabs/move_history_tab_view.dart';

final showAllFieldsProvider = StateProvider.autoDispose<bool>((ref) => true);

class ItemDetailScreen extends ConsumerWidget {
  const ItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemDetailControllerProvider(itemId));
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    final showAll = ref.watch(showAllFieldsProvider);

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

    final user = ref.watch(authControllerProvider).user;
    final canWrite = user?.can('items:write') ?? false;
    final isActionInFlight = state.actionStatus == ItemActionStatus.submitting;

    return DefaultTabController(
      length: 6,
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
                  icon: Icon(
                    showAll ? Icons.visibility : Icons.visibility_off,
                    color: showAll ? null : Theme.of(context).colorScheme.primary,
                  ),
                  tooltip: showAll ? l10n.hideEmptyFieldsTooltip : l10n.showAllFieldsTooltip,
                  onPressed: () {
                    ref.read(showAllFieldsProvider.notifier).state = !showAll;
                  },
                ),
                if (canWrite)
                  PopupMenuButton<String>(
                    enabled: !isActionInFlight,
                    onSelected: (value) async {
                      switch (value) {
                        case 'duplicate':
                          await showDialog<void>(
                            context: context,
                            builder: (_) => DuplicateItemDialog(itemId: itemId),
                          );
                        case 'subitem':
                          if (context.mounted) {
                            context.push(
                              Uri(
                                path: AppRoutes.itemsNew,
                                queryParameters: {'parentId': itemId},
                              ).toString(),
                            );
                          }
                        case 'template':
                          final scaffoldMessenger = ScaffoldMessenger.of(context);
                          final success = await controller.saveAsTemplate();

                          // Use captured scaffoldMessenger to prevent context.mounted issues across async gaps
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text(
                                success ? l10n.saveAsTemplateSuccess : l10n.saveAsTemplateError,
                              ),
                              action: success
                                  ? null
                                  : SnackBarAction(
                                label: l10n.saveAsTemplateRetry,
                                onPressed: () => controller.saveAsTemplate(),
                              ),
                            ),
                          );
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'duplicate',
                        child: Text(l10n.duplicateItemMenuLabel),
                      ),
                      PopupMenuItem(
                        value: 'subitem',
                        child: Text(l10n.createSubItemMenuLabel),
                      ),
                      PopupMenuItem(
                        value: 'template',
                        child: Text(l10n.saveAsTemplateMenuLabel),
                      ),
                    ],
                  ),
              ],
            ),
            body: LayoutBuilder(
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
                  ),
                  MaintenanceTabView(itemId: itemId),
                  LendingTabView(itemId: itemId),
                  ActivityTabView(itemId: itemId),
                  ConditionHistoryTabView(itemId: itemId),
                  MoveHistoryTabView(itemId: itemId),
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
                            backgroundColor: Theme.of(context).colorScheme.surface,
                            selectedIndex: tabController.index,
                            onDestinationSelected: (index) {
                              tabController.animateTo(index);
                            },
                            labelType: NavigationRailLabelType.all,
                            selectedLabelTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                            unselectedLabelTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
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
                              NavigationRailDestination(
                                icon: const Icon(Icons.local_shipping_outlined),
                                selectedIcon: const Icon(Icons.local_shipping),
                                label: Text(l10n.tabMoveHistory),
                              ),
                            ],
                          );
                        },
                      ),
                      const VerticalDivider(thickness: 1, width: 1),
                      Expanded(
                        child: ColoredBox(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.3),
                          child: Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 1000),
                                child: Card(
                                  margin: EdgeInsets.zero,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    side: BorderSide(
                                      color: Theme.of(context).colorScheme.outlineVariant,
                                      width: 1,
                                    ),
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: TabBarView(
                                    controller: tabController,
                                    children: tabViews,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }

                // Mobile Layout: Standard Column with TabBar and TabBarView
                return Column(
                  children: [
                    TabBar(
                      controller: tabController,
                      labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      indicatorColor: Theme.of(context).colorScheme.primary,
                      indicatorWeight: 2.0,
                      labelColor: Theme.of(context).colorScheme.primary,
                      unselectedLabelColor: Theme.of(context).colorScheme.onSurfaceVariant,
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      tabs: [
                        Tab(text: l10n.tabDetails),
                        Tab(text: l10n.tabMaintenance),
                        Tab(text: l10n.tabLending),
                        Tab(text: l10n.tabActivity),
                        Tab(text: l10n.tabConditionHistory),
                        Tab(text: l10n.tabMoveHistory),
                      ],
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: tabController,
                        children: tabViews,
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}