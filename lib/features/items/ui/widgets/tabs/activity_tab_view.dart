import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/activity_tab_controller.dart';
import '../activity_event_tile.dart';
import '../activity_filter_chip_row.dart';

class ActivityTabView extends ConsumerStatefulWidget {
  const ActivityTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ActivityTabView> createState() => _ActivityTabViewState();
}

class _ActivityTabViewState extends ConsumerState<ActivityTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // D-05: lazy load — trigger first load only when tab is first shown.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(activityTabControllerProvider(widget.itemId).notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract

    final state = ref.watch(activityTabControllerProvider(widget.itemId));
    final controller = ref.read(
      activityTabControllerProvider(widget.itemId).notifier,
    );
    final l10n = AppLocalizations.of(context)!;

    // Full-screen loading on first load.
    // `initial` is the frame before the post-frame load fires. With a
    // filter active, keep the chip row visible while it reloads.
    if ((state.status == ActivityTabStatus.loading ||
            state.status == ActivityTabStatus.initial) &&
        state.entries.isEmpty &&
        state.selectedFilter == null) {
      return const LoadingView();
    }

    // Full-screen error when no data loaded yet.
    if (state.status == ActivityTabStatus.failure && state.entries.isEmpty) {
      return Center(
        child: ErrorView(
          message: l10n.activityLoadError,
          onRetry: controller.load,
          retryLabel: l10n.activityReloadAction,
        ),
      );
    }

    // Empty state after successful load with no results — only when no
    // filter is active. Otherwise keep the chip row visible so the user can
    // switch back to "All" or another chip when the active filter yields zero.
    if (state.entries.isEmpty &&
        state.status == ActivityTabStatus.loaded &&
        state.selectedFilter == null) {
      return RefreshIndicator(
        onRefresh: controller.load,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: EmptyStateView(
                  icon: Icons.history_outlined,
                  title: l10n.activityEmptyTitle,
                  subtitle: l10n.activityEmptyBody,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      children: [
        // Filter chip row — D-12 compliance: Moves as filter, not tab.
        ActivityFilterChipRow(
          selectedFilter: state.selectedFilter,
          onFilterChanged: (filter) => controller.setFilter(filter),
        ),
        Expanded(
          child: state.entries.isEmpty
              ? (state.status == ActivityTabStatus.failure
                    ? ErrorView(
                        message: l10n.activityLoadError,
                        onRetry: controller.load,
                        retryLabel: l10n.activityReloadAction,
                      )
                    : state.status == ActivityTabStatus.loaded
                    ? Center(
                        child: EmptyStateView(
                          icon: Icons.history_outlined,
                          title: l10n.itemDetailActivityFilterEmptyTitle,
                          subtitle: l10n.itemDetailActivityFilterEmptyBody,
                        ),
                      )
                    : const LoadingView())
              : RefreshIndicator(
                  onRefresh: controller.load,
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.md,
                    ),
                    itemCount: state.entries.length + 1, // +1 for footer slot
                    separatorBuilder: (context, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      if (index < state.entries.length) {
                        return ActivityEventTile(entry: state.entries[index]);
                      }
                      // Footer: load-more or all-loaded indicator.
                      if (state.hasMore) {
                        return Column(
                          children: [
                            if (state.isLoadingMoreError &&
                                !state.isLoadingMore)
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: HoomiSpacing.sm,
                                ),
                                child: Text(
                                  l10n.activityLoadError,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                ),
                              ),
                            if (state.isLoadingMore)
                              const Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: HoomiSpacing.sm,
                                ),
                                child: LinearProgressIndicator(),
                              ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: HoomiSpacing.sm,
                              ),
                              // D-13: explicit load-more button, not infinite scroll.
                              child: TextButton(
                                onPressed: state.isLoadingMore
                                    ? null
                                    : controller.loadMore,
                                child: Text(l10n.activityLoadMoreAction),
                              ),
                            ),
                          ],
                        );
                      }
                      // All pages loaded.
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: HoomiSpacing.md,
                        ),
                        child: Text(
                          l10n.activityAllLoaded,
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}
