import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/item_tab_permissions.dart';
import '../../../data/maintenance_tab_controller.dart';
import '../../../models/item_models.dart';
import '../maintenance_entry_tile.dart';
import '../maintenance_form_sheet.dart';
import 'item_section_states.dart';

/// Maintenance section of the item detail page (was a tab): title with
/// "Add Maintenance", then the entries in a glass list.
class MaintenanceTabView extends ConsumerStatefulWidget {
  const MaintenanceTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<MaintenanceTabView> createState() => _MaintenanceTabViewState();
}

class _MaintenanceTabViewState extends ConsumerState<MaintenanceTabView> {
  @override
  void initState() {
    super.initState();
    // The detail page may already have loaded it (for its banner).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          !ref.read(itemTabPermissionsProvider('maintenance')).view) {
        return;
      }
      final provider = maintenanceTabControllerProvider(widget.itemId);
      if (ref.read(provider).status == MaintenanceTabStatus.initial) {
        ref.read(provider.notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(maintenanceTabControllerProvider(widget.itemId));
    final controller = ref.read(
      maintenanceTabControllerProvider(widget.itemId).notifier,
    );
    final perms = ref.watch(itemTabPermissionsProvider('maintenance'));
    final title = SecTitle(
      title: l10n.tabMaintenance,
      actionLabel: perms.view && perms.create
          ? l10n.maintenanceAddAction
          : null,
      onAction: () => _showMaintenanceForm(context),
    );

    // The maintenance routes need `maintenance:view` (a 403 otherwise).
    final Widget body;
    if (!perms.view) {
      body = ItemSectionNotice(
        icon: Icons.lock_outline_rounded,
        title: l10n.itemsTabNoPermission,
      );
    } else if ((state.status == MaintenanceTabStatus.loading ||
            state.status == MaintenanceTabStatus.initial) &&
        state.entries.isEmpty) {
      // `initial` is the frame before the post-frame load fires.
      body = const ItemSectionLoading();
    } else if (state.status == MaintenanceTabStatus.failure &&
        state.entries.isEmpty) {
      body = ItemSectionNotice(
        icon: Icons.error_outline_rounded,
        title: l10n.maintenanceLoadError,
        actionLabel: l10n.maintenanceReloadAction,
        onAction: controller.load,
      );
    } else if (state.entries.isEmpty) {
      body = ItemSectionNotice(
        icon: Icons.build_circle_outlined,
        title: l10n.maintenanceEmptyTitle,
        subtitle: l10n.maintenanceEmptyBody,
      );
    } else {
      body = GlassList(
        children: [
          for (final entry in sortMaintenanceEntries(state.entries))
            _buildDismissibleEntry(context, entry, controller, perms),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [title, body],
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
      builder: (_) =>
          MaintenanceFormSheet(itemId: widget.itemId, existing: existing),
    );
  }
}
