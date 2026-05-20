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
    final isActionInFlight =
        state.actionStatus == ItemActionStatus.submitting;

    return DefaultTabController(
      length: 6,
      // D-04: no initialIndex — always starts at 0 (Details)
      child: Scaffold(
        appBar: AppBar(
          title: Text(detail.name),
          actions: [
            IconButton(
              icon: Icon(
                showAll ? Icons.visibility : Icons.visibility_off,
                color: showAll
                    ? null
                    : Theme.of(context).colorScheme.primary,
              ),
              tooltip: showAll
                  ? l10n.hideEmptyFieldsTooltip
                  : l10n.showAllFieldsTooltip,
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
                        builder: (_) =>
                            DuplicateItemDialog(itemId: itemId),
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
                      final success = await controller.saveAsTemplate();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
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
                                  onPressed: () async {
                                    await controller.saveAsTemplate();
                                  },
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
          bottom: TabBar(
            // D-03: horizontal TabBar on all screen sizes — no conditionals
            labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            indicatorColor: Theme.of(context).colorScheme.primary,
            indicatorWeight: 2.0,
            labelColor: Theme.of(context).colorScheme.primary,
            unselectedLabelColor:
                Theme.of(context).colorScheme.onSurfaceVariant,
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
        ),
        persistentFooterButtons: [
          TextButton.icon(
            icon: const Icon(Icons.history_outlined),
            label: const Text('View Activity'),
            onPressed: () => context.push(AppRoutes.itemActivity(itemId)),
          ),
          TextButton.icon(
            icon: const Icon(Icons.handshake_outlined),
            label: const Text('View Lending'),
            onPressed: () => context.push(AppRoutes.itemLending(itemId)),
          ),
        ],
        body: TabBarView(
          children: [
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
          ],
        ),
      ),
    );
  }
}
