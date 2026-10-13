import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/condition_history_tab_controller.dart';
import '../condition_entry_tile.dart';

class ConditionHistoryTabView extends ConsumerStatefulWidget {
  const ConditionHistoryTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ConditionHistoryTabView> createState() =>
      _ConditionHistoryTabViewState();
}

class _ConditionHistoryTabViewState
    extends ConsumerState<ConditionHistoryTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // D-05: lazy load — trigger first load only when tab is first shown.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref
            .read(conditionHistoryTabControllerProvider(widget.itemId).notifier)
            .load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract

    final state = ref.watch(
      conditionHistoryTabControllerProvider(widget.itemId),
    );
    final controller = ref.read(
      conditionHistoryTabControllerProvider(widget.itemId).notifier,
    );
    final l10n = AppLocalizations.of(context)!;

    // Full-screen loading on first load.
    if ((state.status == ConditionHistoryTabStatus.loading ||
            state.status == ConditionHistoryTabStatus.initial) &&
        state.entries.isEmpty) {
      return const LoadingView();
    }

    // Error state.
    if (state.status == ConditionHistoryTabStatus.failure &&
        state.entries.isEmpty) {
      return Center(
        child: ErrorView(
          message: l10n.conditionHistoryLoadError,
          onRetry: controller.load,
          retryLabel: l10n.conditionHistoryReloadAction,
        ),
      );
    }

    // Empty state after successful load.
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
                  icon: Icons.timeline_outlined,
                  title: l10n.conditionHistoryEmptyTitle,
                  subtitle: l10n.conditionHistoryEmptyBody,
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Read-only timeline — no FAB, no swipe actions, no edit/delete affordances.
    return RefreshIndicator(
      onRefresh: controller.load,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: state.entries.length,
        separatorBuilder: (context, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return ConditionEntryTile(entry: state.entries[index]);
        },
      ),
    );
  }
}
