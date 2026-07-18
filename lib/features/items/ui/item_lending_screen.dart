import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/lending_tab_controller.dart';
import '../models/item_models.dart';
import 'widgets/lend_item_sheet.dart';
import 'widgets/lending_record_tile.dart';

class ItemLendingScreen extends ConsumerStatefulWidget {
  const ItemLendingScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ItemLendingScreen> createState() => _ItemLendingScreenState();
}

class _ItemLendingScreenState extends ConsumerState<ItemLendingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(lendingTabControllerProvider(widget.itemId).notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(lendingTabControllerProvider(widget.itemId));
    final controller = ref.read(
      lendingTabControllerProvider(widget.itemId).notifier,
    );
    final l10n = AppLocalizations.of(context)!;

    final activeRecords = state.records.where((r) => !r.isReturned).toList()
      ..sort((a, b) {
        final aDate = a.lentDate;
        final bDate = b.lentDate;
        if (aDate == null && bDate == null) return 0;
        if (aDate == null) return 1;
        if (bDate == null) return -1;
        return bDate.compareTo(aDate);
      });

    final historyRecords = state.records.where((r) => r.isReturned).toList()
      ..sort((a, b) {
        final aDate = a.returnedDate;
        final bDate = b.returnedDate;
        if (aDate == null && bDate == null) return 0;
        if (aDate == null) return 1;
        if (bDate == null) return -1;
        return bDate.compareTo(aDate);
      });

    final showFab =
        state.status == LendingTabStatus.loaded ||
        state.status == LendingTabStatus.failure ||
        state.records.isNotEmpty;

    return Scaffold(
      backgroundColor: colors.surface,
      floatingActionButton: showFab
          ? FloatingActionButton.extended(
              heroTag: 'lending-fab-${widget.itemId}',
              onPressed: () => _showLendItemSheet(context),
              icon: const Icon(Icons.add),
              label: Text(l10n.lendingLendAction),
            )
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  backgroundColor: colors.surface,
                  surfaceTintColor: Colors.transparent,
                  elevation: 0,
                  title: Text(
                    l10n.tabLending,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: colors.ink,
                    ),
                  ),
                ),
                ..._buildBody(
                  context,
                  colors,
                  state,
                  controller,
                  l10n,
                  activeRecords,
                  historyRecords,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildBody(
    BuildContext context,
    HoomiColors colors,
    LendingTabState state,
    LendingTabController controller,
    AppLocalizations l10n,
    List<LendingRecord> activeRecords,
    List<LendingRecord> historyRecords,
  ) {
    if (state.status == LendingTabStatus.loading && state.records.isEmpty) {
      return [const SliverFillRemaining(child: LoadingView())];
    }

    if (state.status == LendingTabStatus.failure && state.records.isEmpty) {
      return [
        SliverFillRemaining(
          child: ErrorView(
            message: l10n.lendingLoadError,
            onRetry: controller.load,
            retryLabel: l10n.lendingReloadAction,
          ),
        ),
      ];
    }

    if (state.records.isEmpty) {
      return [
        SliverFillRemaining(
          child: Center(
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
          ),
        ),
      ];
    }

    return [
      // Active section
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          0,
        ),
        sliver: SliverToBoxAdapter(
          child: SectionHeader(label: l10n.lendingSectionActive),
        ),
      ),
      if (activeRecords.isEmpty)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: Text(
              l10n.lendingNoActiveLoans,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
            ),
          ),
        )
      else
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDismissibleRecord(
                  context,
                  activeRecords[index],
                  controller,
                  l10n,
                ),
                const Divider(height: 1),
              ],
            ),
            childCount: activeRecords.length,
          ),
        ),

      // History section
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.md,
          0,
        ),
        sliver: SliverToBoxAdapter(
          child: SectionHeader(label: l10n.lendingSectionHistory),
        ),
      ),
      if (historyRecords.isEmpty)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: Text(
              l10n.lendingNoHistory,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
            ),
          ),
        )
      else
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDismissibleRecord(
                  context,
                  historyRecords[index],
                  controller,
                  l10n,
                ),
                const Divider(height: 1),
              ],
            ),
            childCount: historyRecords.length,
          ),
        ),

      // Bottom spacing for FAB
      const SliverToBoxAdapter(child: SizedBox(height: 80)),
    ];
  }

  Widget _buildDismissibleRecord(
    BuildContext context,
    LendingRecord record,
    LendingTabController controller,
    AppLocalizations l10n,
  ) {
    if (record.isReturned) {
      return Dismissible(
        key: ValueKey(record.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          color: Theme.of(context).colorScheme.error,
          padding: const EdgeInsets.only(right: HoomiSpacing.md),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        confirmDismiss: (_) =>
            _confirmDelete(context, record.borrowerName, l10n),
        onDismissed: (_) async {
          try {
            await controller.deleteRecord(record.id);
          } catch (e) {
            printLog('[ItemLendingScreen] deleteRecord: $e');
            await controller.load();
            if (context.mounted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(l10n.lendingDeleteError)));
            }
          }
        },
        child: LendingRecordTile(
          record: record,
          onMarkReturned: () {},
          onDelete: () async {
            final confirmed = await _confirmDelete(
              context,
              record.borrowerName,
              l10n,
            );
            if (confirmed == true) controller.deleteRecord(record.id);
          },
        ),
      );
    }

    return Dismissible(
      key: ValueKey(record.id),
      background: Container(
        alignment: Alignment.centerLeft,
        color: Theme.of(context).colorScheme.secondaryContainer,
        padding: const EdgeInsets.only(left: HoomiSpacing.md),
        child: Icon(
          Icons.assignment_return,
          color: Theme.of(context).colorScheme.onSecondaryContainer,
        ),
      ),
      secondaryBackground: Container(
        alignment: Alignment.centerRight,
        color: Theme.of(context).colorScheme.error,
        padding: const EdgeInsets.only(right: HoomiSpacing.md),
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
          printLog('[ItemLendingScreen] onDismissed action: $e');
          await controller.load();
          if (context.mounted) {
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
          if (confirmed == true) await controller.markReturned(record.id);
        },
        onDelete: () async {
          final confirmed = await _confirmDelete(
            context,
            record.borrowerName,
            l10n,
          );
          if (confirmed == true) controller.deleteRecord(record.id);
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
