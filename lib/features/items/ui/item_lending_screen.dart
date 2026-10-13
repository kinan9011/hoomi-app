import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/item_tab_permissions.dart';
import '../data/lending_tab_controller.dart';
import '../models/item_models.dart';
import 'widgets/lending_record_tile.dart';
import 'widgets/tabs/item_tab_fab.dart';
import 'widgets/tabs/lending_tab_view.dart' show sortLendingRecords;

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
      if (mounted && ref.read(itemTabPermissionsProvider('lending')).view) {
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
    final perms = ref.watch(itemTabPermissionsProvider('lending'));

    final sorted = sortLendingRecords(state.records);
    final activeRecords = sorted.where((r) => !r.isReturned).toList();
    final historyRecords = sorted.where((r) => r.isReturned).toList();

    // One open loan at a time: a second one is a 409 `already_lent`.
    final showFab =
        perms.create &&
        activeRecords.isEmpty &&
        (state.status == LendingTabStatus.loaded ||
            state.status == LendingTabStatus.failure ||
            state.records.isNotEmpty);

    return Scaffold(
      backgroundColor: colors.surface,
      floatingActionButton: showFab
          ? ItemTabFab(
              heroTag: 'lending-fab-${widget.itemId}',
              onPressed: () => showLendItemSheet(context, widget.itemId),
              label: l10n.lendingLendAction,
            )
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: RefreshIndicator(
              onRefresh: controller.load,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: colors.surface,
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    title: Text(l10n.tabLending),
                  ),
                  if (!perms.view)
                    SliverFillRemaining(
                      child: Center(
                        child: EmptyStateView(
                          icon: Icons.lock_outline,
                          title: l10n.itemsTabNoPermission,
                        ),
                      ),
                    )
                  else
                    ..._buildBody(
                      context,
                      colors,
                      state,
                      controller,
                      l10n,
                      activeRecords,
                      historyRecords,
                      canCreate: perms.create,
                    ),
                ],
              ),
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
    List<LendingRecord> historyRecords, {
    required bool canCreate,
  }) {
    if ((state.status == LendingTabStatus.loading ||
            state.status == LendingTabStatus.initial) &&
        state.records.isEmpty) {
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
              action: canCreate
                  ? FilledButton.icon(
                      onPressed: () =>
                          showLendItemSheet(context, widget.itemId),
                      icon: const Icon(Icons.add),
                      label: Text(l10n.lendingLendAction),
                    )
                  : null,
            ),
          ),
        ),
      ];
    }

    Widget section(String label, List<LendingRecord> records, String empty) {
      return SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          0,
        ),
        sliver: SliverList.list(
          children: [
            SectionHeader(label: label),
            if (records.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Text(
                  empty,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
                ),
              ),
            for (final record in records) ...[
              LendingRecordItem(itemId: widget.itemId, record: record),
              const Divider(height: 1),
            ],
          ],
        ),
      );
    }

    return [
      section(
        l10n.lendingSectionActive,
        activeRecords,
        l10n.lendingNoActiveLoans,
      ),
      section(
        l10n.lendingSectionHistory,
        historyRecords,
        l10n.lendingNoHistory,
      ),
      // Bottom spacing for FAB
      const SliverToBoxAdapter(child: SizedBox(height: 88)),
    ];
  }
}
