import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/activity_tab_controller.dart';
import '../data/condition_history_tab_controller.dart';
import 'widgets/activity_event_tile.dart';
import 'widgets/activity_filter_chip_row.dart';
import 'widgets/condition_entry_tile.dart';

enum _Log { activity, condition }

/// Full item history (`/items/:id/activity`, the detail page's "See all"):
/// the filterable, paged activity log and the condition history, switched
/// with a segmented control.
class ItemActivityScreen extends ConsumerStatefulWidget {
  const ItemActivityScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ItemActivityScreen> createState() => _ItemActivityScreenState();
}

class _ItemActivityScreenState extends ConsumerState<ItemActivityScreen> {
  var _log = _Log.activity;
  late final ActivityTabController _activityController;
  var _filtered = false;

  @override
  void initState() {
    super.initState();
    _activityController = ref.read(
      activityTabControllerProvider(widget.itemId).notifier,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(activityTabControllerProvider(widget.itemId).notifier).load();
      ref
          .read(conditionHistoryTabControllerProvider(widget.itemId).notifier)
          .load();
    });
  }

  @override
  void dispose() {
    // The detail page's History preview shares this controller: hand it
    // back unfiltered once this screen is gone.
    if (_filtered) {
      final activity = _activityController;
      Future.microtask(() {
        if (activity.mounted) activity.setFilter(null);
      });
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final activity = ref.watch(activityTabControllerProvider(widget.itemId));
    final activityController = _activityController;
    _filtered = activity.selectedFilter != null;
    final conditions = ref.watch(
      conditionHistoryTabControllerProvider(widget.itemId),
    );
    final conditionController = ref.read(
      conditionHistoryTabControllerProvider(widget.itemId).notifier,
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: _log == _Log.activity
            ? activityController.load
            : conditionController.load,
        top: GlassTopBar(
          leading: TopBarLeading.back,
          onLeading: () => context.canPop()
              ? context.pop()
              : context.go(Routes.itemsDetail_(id: widget.itemId)),
          title: Text(l10n.tabActivity),
          actions: const [],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: HSeg<_Log>(
              value: _log,
              onChanged: (v) => setState(() => _log = v),
              options: [
                HSegOption(value: _Log.activity, label: l10n.tabActivity),
                HSegOption(
                  value: _Log.condition,
                  label: l10n.tabConditionHistory,
                ),
              ],
            ),
          ),
          ...(_log == _Log.activity
              ? _activity(context, l10n, activity, activityController)
              : _conditions(l10n, conditions, conditionController)),
        ],
      ),
    );
  }

  List<Widget> _activity(
    BuildContext context,
    AppLocalizations l10n,
    ActivityTabState state,
    ActivityTabController controller,
  ) {
    final filterRow = ActivityFilterChipRow(
      selectedFilter: state.selectedFilter,
      onFilterChanged: controller.setFilter,
    );
    final filtered = state.selectedFilter != null;

    if ((state.status == ActivityTabStatus.loading ||
            state.status == ActivityTabStatus.initial) &&
        state.entries.isEmpty) {
      return [
        // Keep the chips while a filter reloads so the user can switch back.
        if (filtered) filterRow,
        const SizedBox(height: 320, child: LoadingView()),
      ];
    }

    if (state.status == ActivityTabStatus.failure && state.entries.isEmpty) {
      return [
        if (filtered) filterRow,
        SizedBox(
          height: 320,
          child: ErrorView(
            message: l10n.activityLoadError,
            onRetry: controller.load,
            retryLabel: l10n.activityReloadAction,
          ),
        ),
      ];
    }

    if (state.entries.isEmpty && state.status == ActivityTabStatus.loaded) {
      // A filter with no matches keeps the chips so the user isn't stuck.
      return [
        if (filtered) filterRow,
        EmptyStateView(
          icon: Icons.history_outlined,
          title: filtered
              ? l10n.itemDetailActivityFilterEmptyTitle
              : l10n.activityEmptyTitle,
          subtitle: filtered
              ? l10n.itemDetailActivityFilterEmptyBody
              : l10n.activityEmptyBody,
        ),
      ];
    }

    return [
      filterRow,
      GlassList(
        children: [
          for (final entry in state.entries) ActivityEventTile(entry: entry),
        ],
      ),
      _footer(context, l10n, state, controller),
    ];
  }

  Widget _footer(
    BuildContext context,
    AppLocalizations l10n,
    ActivityTabState state,
    ActivityTabController controller,
  ) {
    final g = context.glass;
    if (state.hasMore) {
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          children: [
            if (state.isLoadingMoreError && !state.isLoadingMore)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  l10n.activityLoadError,
                  textAlign: TextAlign.center,
                  style: hText(context, 14, color: g.danger.fg),
                ),
              ),
            if (state.isLoadingMore)
              const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: LinearProgressIndicator(minHeight: 2),
              ),
            // D-13: explicit load-more button, not infinite scroll.
            HButton.tonal(
              label: l10n.activityLoadMoreAction,
              onPressed: state.isLoadingMore ? null : controller.loadMore,
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        l10n.activityAllLoaded,
        textAlign: TextAlign.center,
        style: hText(context, 13.5, color: g.inkMuted),
      ),
    );
  }

  List<Widget> _conditions(
    AppLocalizations l10n,
    ConditionHistoryTabState state,
    ConditionHistoryTabController controller,
  ) {
    if ((state.status == ConditionHistoryTabStatus.loading ||
            state.status == ConditionHistoryTabStatus.initial) &&
        state.entries.isEmpty) {
      return const [SizedBox(height: 320, child: LoadingView())];
    }
    if (state.status == ConditionHistoryTabStatus.failure &&
        state.entries.isEmpty) {
      return [
        SizedBox(
          height: 320,
          child: ErrorView(
            message: l10n.conditionHistoryLoadError,
            onRetry: controller.load,
            retryLabel: l10n.conditionHistoryReloadAction,
          ),
        ),
      ];
    }
    if (state.entries.isEmpty) {
      return [
        EmptyStateView(
          icon: Icons.timeline_outlined,
          title: l10n.conditionHistoryEmptyTitle,
          subtitle: l10n.conditionHistoryEmptyBody,
        ),
      ];
    }
    // Read-only timeline — no add, swipe or edit affordances.
    return [
      GlassList(
        children: [
          for (final entry in state.entries) ConditionEntryTile(entry: entry),
        ],
      ),
    ];
  }
}
