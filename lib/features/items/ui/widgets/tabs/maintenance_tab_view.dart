import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/item_tab_permissions.dart';
import '../../../data/maintenance_tab_controller.dart';
import '../../../models/item_models.dart';
import '../maintenance_entry_tile.dart';
import '../maintenance_form_sheet.dart';
import 'item_tab_fab.dart';

class MaintenanceTabView extends ConsumerStatefulWidget {
  const MaintenanceTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<MaintenanceTabView> createState() => _MaintenanceTabViewState();
}

class _MaintenanceTabViewState extends ConsumerState<MaintenanceTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // D-05: lazy load — fire only on first tab tap, not on screen open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ref.read(itemTabPermissionsProvider('maintenance')).view) {
        ref
            .read(maintenanceTabControllerProvider(widget.itemId).notifier)
            .load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(maintenanceTabControllerProvider(widget.itemId));
    final controller = ref.read(
      maintenanceTabControllerProvider(widget.itemId).notifier,
    );
    final perms = ref.watch(itemTabPermissionsProvider('maintenance'));

    // The maintenance routes need `maintenance:view` (a 403 otherwise).
    if (!perms.view) {
      return Center(
        child: EmptyStateView(
          icon: Icons.lock_outline,
          title: l10n.itemsTabNoPermission,
        ),
      );
    }

    // `initial` is the frame before the post-frame load fires.
    if ((state.status == MaintenanceTabStatus.loading ||
            state.status == MaintenanceTabStatus.initial) &&
        state.entries.isEmpty) {
      return const LoadingView();
    }

    if (state.status == MaintenanceTabStatus.failure && state.entries.isEmpty) {
      return ErrorView(
        message: l10n.maintenanceLoadError,
        retryLabel: l10n.maintenanceReloadAction,
        onRetry: controller.load,
      );
    }

    if (state.entries.isEmpty) {
      return RefreshIndicator(
        onRefresh: controller.load,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: EmptyStateView(
                  icon: Icons.build_circle_outlined,
                  title: l10n.maintenanceEmptyTitle,
                  subtitle: l10n.maintenanceEmptyBody,
                  action: perms.create
                      ? FilledButton.icon(
                          onPressed: () => _showMaintenanceForm(context),
                          icon: const Icon(Icons.add),
                          label: Text(l10n.maintenanceAddAction),
                        )
                      : null,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final entries = sortMaintenanceEntries(state.entries);

    return Stack(
      children: [
        RefreshIndicator(
          onRefresh: controller.load,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
            itemCount: entries.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) => _buildDismissibleEntry(
              context,
              entries[index],
              controller,
              perms,
            ),
          ),
        ),
        if (perms.create)
          PositionedDirectional(
            end: 16,
            bottom: 16,
            child: ItemTabFab(
              heroTag: 'maintenance-fab-${widget.itemId}',
              onPressed: () => _showMaintenanceForm(context),
              label: l10n.maintenanceAddAction,
            ),
          ),
      ],
    );
  }

  Widget _buildDismissibleEntry(
    BuildContext context,
    MaintenanceEntrySummary entry,
    MaintenanceTabController controller,
    ItemTabPermissions perms,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final messenger = ScaffoldMessenger.of(context);

    Future<void> delete() async {
      final ok = await controller.deleteEntry(entry.id);
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              !ok
                  ? l10n.maintenanceDeleteError
                  : controller.lastSaveQueued
                  ? l10n.savedOfflineWillSync
                  : l10n.maintenanceDeletedSnackbar,
            ),
          ),
        );
    }

    final tile = MaintenanceEntryTile(
      entry: entry,
      onEdit: perms.edit
          ? () => _showMaintenanceForm(context, existing: entry)
          : null,
      onDelete: perms.delete
          ? () async {
              if (await _confirmDelete(context, entry.name) == true) {
                await delete();
              }
            }
          : null,
      onMarkComplete: perms.edit
          ? () async {
              final ok = await controller.markComplete(entry);
              messenger
                ..clearSnackBars()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      !ok
                          ? l10n.maintenanceMarkCompleteError
                          : controller.lastSaveQueued
                          ? l10n.savedOfflineWillSync
                          : l10n.maintenanceMarkCompleteSuccess,
                    ),
                  ),
                );
            }
          : null,
    );
    if (!perms.delete) return tile;

    return Dismissible(
      key: ValueKey(entry.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        color: colorScheme.error,
        padding: const EdgeInsetsDirectional.only(end: 16),
        child: Icon(Icons.delete_outline, color: colorScheme.onError),
      ),
      confirmDismiss: (_) async =>
          await _confirmDelete(context, entry.name) ?? false,
      onDismissed: (_) => delete(),
      child: tile,
    );
  }

  Future<bool?> _confirmDelete(BuildContext context, String entryName) {
    final l10n = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.maintenanceDeleteDialogTitle),
        content: Text(l10n.maintenanceDeleteDialogBody(entryName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.maintenanceDeleteConfirmAction),
          ),
        ],
      ),
    );
  }

  void _showMaintenanceForm(
    BuildContext context, {
    MaintenanceEntrySummary? existing,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) =>
          MaintenanceFormSheet(itemId: widget.itemId, existing: existing),
    );
  }
}
