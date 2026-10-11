import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../../items/ui/widgets/maintenance_form_sheet.dart';
import '../data/maintenance_controller.dart';
import 'widgets/maintenance_entry_card.dart';
import '../../../core/routing/adaptive_shell.dart';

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

  Future<void> _showItemPicker(BuildContext context) async {
    final navigator = Navigator.of(context);
    final itemId = await showDialog<String>(
      context: context,
      builder: (_) => const _ItemPickerDialog(),
    );
    if (itemId != null && mounted) {
      await showModalBottomSheet<void>(
        context: navigator.context,
        isScrollControlled: true,
        builder: (_) => MaintenanceFormSheet(itemId: itemId),
      );
      if (mounted) {
        ref.read(maintenanceControllerProvider.notifier).load();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.maintenanceAddAction,
        onPressed: () => _showItemPicker(context),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              leading: shellLeading(context),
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
                  _MaintenanceTabBody(
                    status: MaintenanceFilterStatus.scheduled,
                  ),
                  _MaintenanceTabBody(
                    status: MaintenanceFilterStatus.completed,
                  ),
                ],
              ),
            ),
          ],
        ),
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
      return LoadingView(message: '', semanticsLabel: l10n.maintenanceModule);
    }

    // Error state with no entries
    if (state.status == MaintenanceLoadStatus.failure &&
        state.entries.isEmpty) {
      return ErrorView(
        message: l10n.maintenanceLoadError,
        onRetry: () => ref.read(maintenanceControllerProvider.notifier).load(),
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

  List<MaintenanceEntrySummary> _applyDateFilter(
    List<MaintenanceEntrySummary> entries,
    MaintenanceDateFilter filter,
    bool isCompletedTab,
  ) {
    if (filter == MaintenanceDateFilter.all) return entries;
    final now = DateTime.now();
    return entries.where((e) {
      final d = isCompletedTab ? e.completedDate : e.scheduledDate;
      if (d == null) return false;
      if (filter == MaintenanceDateFilter.thisWeek) {
        final weekStart = now.subtract(const Duration(days: 7));
        final weekEnd = now.add(const Duration(days: 7));
        return d.isAfter(weekStart) && d.isBefore(weekEnd);
      }
      // thisMonth
      return d.year == now.year && d.month == now.month;
    }).toList();
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    MaintenanceState state,
    AppLocalizations l10n,
  ) {
    final isCompletedTab = widget.status == MaintenanceFilterStatus.completed;
    final displayEntries = _applyDateFilter(
      state.entries,
      state.dateFilter,
      isCompletedTab,
    );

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
          padding: const EdgeInsets.only(
            left: HoomiSpacing.md,
            right: HoomiSpacing.md,
            bottom: HoomiSpacing.sm,
          ),
          // Only show load-more spinner when filtered list is non-empty; avoids
          // a stuck spinner when client-side filter reduces visible count to 0
          // but state.hasMore is still true (more unfiltered pages exist).
          itemCount:
              displayEntries.length +
              (state.hasMore && displayEntries.isNotEmpty ? 1 : 0) +
              1,
          itemBuilder: (context, index) {
            // index 0: filter chip row
            if (index == 0) {
              return _DateFilterChipRow(state: state);
            }
            final entryIndex = index - 1;
            if (entryIndex == displayEntries.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
              child: MaintenanceEntryCard(entry: displayEntries[entryIndex]),
            );
          },
        ),
      ),
    );
  }
}

class _DateFilterChipRow extends ConsumerWidget {
  const _DateFilterChipRow({required this.state});

  final MaintenanceState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        children: MaintenanceDateFilter.values.map((f) {
          final label = switch (f) {
            MaintenanceDateFilter.all => 'All',
            MaintenanceDateFilter.thisWeek => 'This week',
            MaintenanceDateFilter.thisMonth => 'This month',
          };
          return Padding(
            padding: const EdgeInsets.only(right: HoomiSpacing.xs),
            child: FilterChip(
              label: Text(label),
              selected: state.dateFilter == f,
              onSelected: (_) => ref
                  .read(maintenanceControllerProvider.notifier)
                  .setDateFilter(f),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ItemPickerDialog extends ConsumerStatefulWidget {
  const _ItemPickerDialog();

  @override
  ConsumerState<_ItemPickerDialog> createState() => _ItemPickerDialogState();
}

class _ItemPickerDialogState extends ConsumerState<_ItemPickerDialog> {
  final _searchController = TextEditingController();
  List<ItemSummary> _allItems = [];
  List<ItemSummary> _filtered = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
    _searchController.addListener(_onSearch);
  }

  Future<void> _loadItems() async {
    try {
      final page = await ref
          .read(itemsRepositoryProvider)
          .fetchItems(const ItemsQuery(page: 1, pageSize: 100));
      if (mounted) {
        setState(() {
          _allItems = page.items;
          _filtered = page.items;
          _loading = false;
        });
      }
    } catch (e) {
      printLog('[ItemPickerDialog] _loadItems failed: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  void _onSearch() {
    final q = _searchController.text.toLowerCase();
    setState(() {
      _filtered = _allItems
          .where((i) => i.name.toLowerCase().contains(q))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Select Item'),
      content: SizedBox(
        width: double.maxFinite,
        height: 400,
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search items...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Expanded(
              child: _loading
                  ? const LoadingView()
                  : _filtered.isEmpty
                  ? EmptyStateView(
                      icon: Icons.search_off,
                      title: AppLocalizations.of(
                        context,
                      )!.maintenanceNoItemsFound,
                    )
                  : ListView.builder(
                      itemCount: _filtered.length,
                      itemBuilder: (ctx, i) {
                        final item = _filtered[i];
                        return ListTile(
                          title: Text(item.name),
                          onTap: () => Navigator.of(ctx).pop(item.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
