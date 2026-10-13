import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/item_tab_permissions.dart';
import '../../../data/lending_tab_controller.dart';
import '../../../models/item_models.dart';
import '../lending_record_tile.dart';
import 'item_tab_fab.dart';

/// Active loans first (newest lend date first), then returned ones (most
/// recently returned first).
List<LendingRecord> sortLendingRecords(Iterable<LendingRecord> records) {
  int newestFirst(DateTime? a, DateTime? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return b.compareTo(a);
  }

  final active = records.where((r) => !r.isReturned).toList()
    ..sort((a, b) => newestFirst(a.lentDate, b.lentDate));
  final returned = records.where((r) => r.isReturned).toList()
    ..sort((a, b) => newestFirst(a.returnedDate, b.returnedDate));
  return [...active, ...returned];
}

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
      if (mounted && ref.read(itemTabPermissionsProvider('lending')).view) {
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
    final perms = ref.watch(itemTabPermissionsProvider('lending'));

    // The lending routes need `lending:view` (a 403 otherwise).
    if (!perms.view) {
      return Center(
        child: EmptyStateView(
          icon: Icons.lock_outline,
          title: l10n.itemsTabNoPermission,
        ),
      );
    }

    // `initial` is the frame before the post-frame load fires — show the
    // spinner rather than flashing the empty state.
    if ((state.status == LendingTabStatus.loading ||
            state.status == LendingTabStatus.initial) &&
        state.records.isEmpty) {
      return const LoadingView();
    }

    if (state.status == LendingTabStatus.failure && state.records.isEmpty) {
      return ErrorView(
        message: l10n.lendingLoadError,
        retryLabel: l10n.lendingReloadAction,
        onRetry: controller.load,
      );
    }

    if (state.records.isEmpty) {
      return RefreshIndicator(
        onRefresh: controller.load,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: EmptyStateView(
                  icon: Icons.handshake_outlined,
                  title: l10n.lendingEmptyTitle,
                  subtitle: l10n.lendingEmptyBody,
                  action: perms.create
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
          ),
        ),
      );
    }

    final records = sortLendingRecords(state.records);
    // One open loan at a time: a second one is a 409 `already_lent`.
    final canLend = perms.create && records.every((r) => r.isReturned);

    return Stack(
      children: [
        RefreshIndicator(
          onRefresh: controller.load,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
            itemCount: records.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) => LendingRecordItem(
              itemId: widget.itemId,
              record: records[index],
            ),
          ),
        ),
        if (canLend)
          PositionedDirectional(
            end: 16,
            bottom: 16,
            child: ItemTabFab(
              heroTag: 'lending-fab-${widget.itemId}',
              onPressed: () => showLendItemSheet(context, widget.itemId),
              label: l10n.lendingLendAction,
            ),
          ),
      ],
    );
  }
}
