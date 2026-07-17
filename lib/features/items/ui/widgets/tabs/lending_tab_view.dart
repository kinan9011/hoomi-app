import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/logging/logs.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/lending_tab_controller.dart';
import '../../../models/item_models.dart';
import '../lend_item_sheet.dart';
import '../lending_record_tile.dart';

class LendingTabView extends ConsumerStatefulWidget {
  const LendingTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<LendingTabView> createState() => _LendingTabViewState();
}

class _LendingTabViewState extends ConsumerState<LendingTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // D-05: lazy load — fire only on first tab tap
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(lendingTabControllerProvider(widget.itemId).notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(lendingTabControllerProvider(widget.itemId));
    final controller = ref.read(
      lendingTabControllerProvider(widget.itemId).notifier,
    );

    // Loading guard
    if (state.status == LendingTabStatus.loading && state.records.isEmpty) {
      return const LoadingView();
    }

    // Failure guard
    if (state.status == LendingTabStatus.failure) {
      return ErrorView(
        message: l10n.lendingLoadError,
        retryLabel: l10n.lendingReloadAction,
        onRetry: controller.load,
      );
    }

    // Empty state
    if (state.records.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: Icons.handshake_outlined,
          title: l10n.lendingEmptyTitle,
          subtitle: l10n.lendingEmptyBody,
          action: FilledButton.icon(
            onPressed: () => _showLendItemSheet(context),
            icon: const Icon(Icons.add),
            label: Text(l10n.lendingLendAction),
          ),
        ),
      );
    }

    // Sort newest first by lentDate (fallback to natural order)
    final sortedRecords = List<LendingRecord>.from(state.records)
      ..sort((a, b) {
        final aDate = a.lentDate;
        final bDate = b.lentDate;
        if (aDate == null && bDate == null) return 0;
        if (aDate == null) return 1;
        if (bDate == null) return -1;
        return bDate.compareTo(aDate);
      });

    // Content
    return Stack(
      children: [
        ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
          itemCount: sortedRecords.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final record = sortedRecords[index];
            return _buildDismissibleRecord(context, record, controller, l10n);
          },
        ),
        // FAB
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton.extended(
            heroTag: 'lending-fab-${widget.itemId}',
            onPressed: () => _showLendItemSheet(context),
            icon: const Icon(Icons.add),
            label: Text(l10n.lendingLendAction),
          ),
        ),
      ],
    );
  }

  Widget _buildDismissibleRecord(
    BuildContext context,
    LendingRecord record,
    LendingTabController controller,
    AppLocalizations l10n,
  ) {
    if (record.isReturned) {
      // Returned records: swipe-to-delete only (endToStart)
      return Dismissible(
        key: ValueKey('${record.id}-returned'),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          color: Theme.of(context).colorScheme.error,
          padding: const EdgeInsets.only(right: 16),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        // T-11-03-02: confirmDismiss shows dialog before delete
        confirmDismiss: (_) =>
            _confirmDelete(context, record.borrowerName, l10n),
        onDismissed: (_) async {
          try {
            await controller.deleteRecord(record.id);
          } catch (e) {
            printLog('[LendingTabView] deleteRecord: $e');
            await controller.load();
            if (mounted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(l10n.lendingDeleteError)));
            }
          }
        },
        child: LendingRecordTile(
          record: record,
          onMarkReturned: () {}, // disabled for returned records
          onDelete: () async {
            final confirmed = await _confirmDelete(
              context,
              record.borrowerName,
              l10n,
            );
            if (confirmed == true) {
              controller.deleteRecord(record.id);
            }
          },
        ),
      );
    }

    // Active records: swipe-to-return (startToEnd) and swipe-to-delete (endToStart)
    return Dismissible(
      key: ValueKey('${record.id}-active'),
      background: Container(
        alignment: Alignment.centerLeft,
        color: Theme.of(context).colorScheme.secondaryContainer,
        padding: const EdgeInsets.only(left: 16),
        child: Icon(
          Icons.assignment_return,
          color: Theme.of(context).colorScheme.onSecondaryContainer,
        ),
      ),
      secondaryBackground: Container(
        alignment: Alignment.centerRight,
        color: Theme.of(context).colorScheme.error,
        padding: const EdgeInsets.only(right: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          return _confirmMarkReturned(context, l10n);
        } else {
          return _confirmDelete(context, record.borrowerName, l10n);
        }
      },
      onDismissed: (direction) async {
        try {
          if (direction == DismissDirection.startToEnd) {
            await controller.markReturned(record.id);
          } else {
            await controller.deleteRecord(record.id);
          }
        } catch (e) {
          printLog('[LendingTabView] onDismissed action: $e');
          await controller.load();
          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.lendingDeleteError)));
          }
        }
      },
      child: LendingRecordTile(
        record: record,
        onMarkReturned: () async {
          final confirmed = await _confirmMarkReturned(context, l10n);
          if (confirmed == true) {
            controller.markReturned(record.id);
          }
        },
        onDelete: () async {
          final confirmed = await _confirmDelete(
            context,
            record.borrowerName,
            l10n,
          );
          if (confirmed == true) {
            controller.deleteRecord(record.id);
          }
        },
      ),
    );
  }

  Future<bool?> _confirmMarkReturned(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.lendingMarkReturnedAction),
        content: Text(l10n.lendingReturnSuccess),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.lendingMarkReturnedAction),
          ),
        ],
      ),
    );
  }

  Future<bool?> _confirmDelete(
    BuildContext context,
    String borrowerName,
    AppLocalizations l10n,
  ) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.lendingDeleteDialogTitle),
        content: Text(l10n.lendingDeleteDialogBody(borrowerName)),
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
            child: Text(l10n.lendingDeleteConfirmAction),
          ),
        ],
      ),
    );
  }

  void _showLendItemSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => LendItemSheet(itemId: widget.itemId),
    );
  }
}
