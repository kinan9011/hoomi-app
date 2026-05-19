import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/maintenance_controller.dart';
import 'widgets/maintenance_entry_card.dart';

class MaintenanceScreen extends ConsumerStatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  ConsumerState<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends ConsumerState<MaintenanceScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_onTabChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(maintenanceControllerProvider.notifier).load();
      }
    });
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    ref
        .read(maintenanceControllerProvider.notifier)
        .switchTab(MaintenanceFilterStatus.values[_tabController.index]);
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: colors.surface,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Text(
              l10n.maintenanceModule,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: colors.ink,
              ),
            ),
            bottom: TabBar(
              controller: _tabController,
              indicatorColor: colors.accent,
              labelColor: colors.ink,
              unselectedLabelColor: colors.inkMuted,
              labelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
              tabs: [
                Tab(text: l10n.maintenanceTabScheduled),
                Tab(text: l10n.maintenanceTabCompleted),
              ],
            ),
          ),
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: const [
                _MaintenanceTabBody(status: MaintenanceFilterStatus.scheduled),
                _MaintenanceTabBody(status: MaintenanceFilterStatus.completed),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MaintenanceTabBody extends ConsumerStatefulWidget {
  const _MaintenanceTabBody({required this.status});

  final MaintenanceFilterStatus status;

  @override
  ConsumerState<_MaintenanceTabBody> createState() =>
      _MaintenanceTabBodyState();
}

class _MaintenanceTabBodyState extends ConsumerState<_MaintenanceTabBody>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract

    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(maintenanceControllerProvider);

    // Gate: if the shared controller is serving the other tab, show nothing.
    // This prevents the kept-alive tab body from rendering stale empty-state
    // or stale entries that belong to the currently active tab.
    if (state.activeTab != widget.status) {
      return const SizedBox.shrink();
    }

    // Loading state (initial or loading with no entries)
    if ((state.status == MaintenanceLoadStatus.initial ||
            state.status == MaintenanceLoadStatus.loading) &&
        state.entries.isEmpty) {
      return LoadingView(
        message: '',
        semanticsLabel: l10n.maintenanceModule,
      );
    }

    // Error state with no entries
    if (state.status == MaintenanceLoadStatus.failure && state.entries.isEmpty) {
      return ErrorView(
        message: l10n.maintenanceLoadError,
        onRetry: () =>
            ref.read(maintenanceControllerProvider.notifier).load(),
      );
    }

    // Empty state (loaded but no entries)
    if (state.entries.isEmpty) {
      if (widget.status == MaintenanceFilterStatus.scheduled) {
        return EmptyStateView(
          icon: Icons.build_outlined,
          title: l10n.maintenanceEmptyScheduledTitle,
          subtitle: l10n.maintenanceEmptyScheduledBody,
        );
      } else {
        return EmptyStateView(
          icon: Icons.check_circle_outline,
          title: l10n.maintenanceEmptyCompletedTitle,
          subtitle: l10n.maintenanceEmptyCompletedBody,
        );
      }
    }

    // Loaded state with entries
    return _buildList(context, ref, state, l10n);
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    MaintenanceState state,
    AppLocalizations l10n,
  ) {
    return RefreshIndicator(
      onRefresh: () async =>
          ref.read(maintenanceControllerProvider.notifier).refresh(),
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollEndNotification &&
              notification.metrics.extentAfter < 200 &&
              state.hasMore &&
              state.status != MaintenanceLoadStatus.loading) {
            ref.read(maintenanceControllerProvider.notifier).loadMore();
          }
          return false;
        },
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          itemCount: state.entries.length + (state.hasMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == state.entries.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
              child: MaintenanceEntryCard(entry: state.entries[index]),
            );
          },
        ),
      ),
    );
  }
}
