import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/logging/logs.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/maintenance_tab_controller.dart';
import '../../../models/item_models.dart';
import '../maintenance_entry_tile.dart';
import '../maintenance_form_sheet.dart';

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
      if (mounted) {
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
    final controller =
        ref.read(maintenanceTabControllerProvider(widget.itemId).notifier);

    // Loading guard
    if (state.status == MaintenanceTabStatus.loading &&
        state.entries.isEmpty) {
      return const LoadingView();
    }

    // Failure guard
    if (state.status == MaintenanceTabStatus.failure) {
      return ErrorView(
        message: l10n.maintenanceLoadError,
        retryLabel: l10n.maintenanceReloadAction,
        onRetry: controller.load,
      );
    }

    // Empty state
    if (state.entries.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: Icons.build_circle_outlined,
          title: l10n.maintenanceEmptyTitle,
          subtitle: l10n.maintenanceEmptyBody,
          action: FilledButton.icon(
            onPressed: () => _showMaintenanceForm(context),
            icon: const Icon(Icons.add),
            label: Text(l10n.maintenanceAddAction),
          ),
        ),
      );
    }

    // Content
    return Stack(
      children: [
        ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
          itemCount: state.entries.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final entry = state.entries[index];
            return _buildDismissibleEntry(context, entry, controller, l10n);
          },
        ),
        // FAB
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton.extended(
            heroTag: 'maintenance-fab-${widget.itemId}',
            onPressed: () => _showMaintenanceForm(context),
            icon: const Icon(Icons.add),
            label: Text(l10n.maintenanceAddAction),
          ),
        ),
      ],
    );
  }

  Widget _buildDismissibleEntry(
    BuildContext context,
    MaintenanceEntrySummary entry,
    MaintenanceTabController controller,
    AppLocalizations l10n,
  ) {
    return Dismissible(
      key: ValueKey(entry.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        color: Theme.of(context).colorScheme.error,
        padding: const EdgeInsets.only(right: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (_) => _confirmDelete(context, entry.name, l10n),
      onDismissed: (_) async {
        try {
          await controller.deleteEntry(entry.id);
        } catch (e) {
          printLog('[MaintenanceTabView] deleteEntry: $e');
          await controller.load();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.maintenanceDeleteError)),
            );
          }
        }
      },
      child: MaintenanceEntryTile(
        entry: entry,
        onEdit: () => _showMaintenanceForm(context, existing: entry),
        onDelete: () async {
          final confirmed = await _confirmDelete(context, entry.name, l10n);
          if (confirmed == true) {
            controller.deleteEntry(entry.id);
          }
        },
        onMarkComplete: () => controller.markComplete(entry),
      ),
    );
  }

  Future<bool?> _confirmDelete(
    BuildContext context,
    String entryName,
    AppLocalizations l10n,
  ) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.maintenanceDeleteDialogTitle),
        content: Text(l10n.maintenanceDeleteDialogBody(entryName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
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
      builder: (_) => MaintenanceFormSheet(
        itemId: widget.itemId,
        existing: existing,
      ),
    );
  }
}
