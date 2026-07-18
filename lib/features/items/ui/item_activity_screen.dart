import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/activity_tab_controller.dart';
import 'widgets/activity_event_tile.dart';
import 'widgets/activity_filter_chip_row.dart';

class ItemActivityScreen extends ConsumerStatefulWidget {
  const ItemActivityScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ItemActivityScreen> createState() => _ItemActivityScreenState();
}

class _ItemActivityScreenState extends ConsumerState<ItemActivityScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(activityTabControllerProvider(widget.itemId).notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(activityTabControllerProvider(widget.itemId));
    final controller = ref.read(
      activityTabControllerProvider(widget.itemId).notifier,
    );
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colors.surface,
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
                    l10n.tabActivity,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: colors.ink,
                    ),
                  ),
                ),
                ..._buildBody(context, colors, state, controller, l10n),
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
    ActivityTabState state,
    ActivityTabController controller,
    AppLocalizations l10n,
  ) {
    if (state.status == ActivityTabStatus.loading && state.entries.isEmpty) {
      return [
        const SliverFillRemaining(
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }

    if (state.status == ActivityTabStatus.failure && state.entries.isEmpty) {
      return [
        SliverFillRemaining(
          child: Center(
            child: ErrorView(
              message: l10n.activityLoadError,
              onRetry: controller.load,
              retryLabel: l10n.activityReloadAction,
            ),
          ),
        ),
      ];
    }

    if (state.entries.isEmpty && state.status == ActivityTabStatus.loaded) {
      return [
        SliverFillRemaining(
          child: Center(
            child: EmptyStateView(
              icon: Icons.history_outlined,
              title: l10n.activityEmptyTitle,
              subtitle: l10n.activityEmptyBody,
            ),
          ),
        ),
      ];
    }

    return [
      SliverToBoxAdapter(
        child: ActivityFilterChipRow(
          selectedFilter: state.selectedFilter,
          onFilterChanged: controller.setFilter,
        ),
      ),
      SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          if (index < state.entries.length) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ActivityEventTile(entry: state.entries[index]),
                const Divider(height: 1),
              ],
            );
          }
          return _buildFooter(context, state, controller, l10n);
        }, childCount: state.entries.length + 1),
      ),
    ];
  }

  Widget _buildFooter(
    BuildContext context,
    ActivityTabState state,
    ActivityTabController controller,
    AppLocalizations l10n,
  ) {
    if (state.hasMore) {
      return Column(
        children: [
          if (state.isLoadingMore)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: LinearProgressIndicator(),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: TextButton(
              onPressed: state.isLoadingMore ? null : controller.loadMore,
              child: Text(l10n.activityLoadMoreAction),
            ),
          ),
        ],
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
      child: Text(
        l10n.activityAllLoaded,
        style: Theme.of(context).textTheme.bodySmall,
        textAlign: TextAlign.center,
      ),
    );
  }
}
