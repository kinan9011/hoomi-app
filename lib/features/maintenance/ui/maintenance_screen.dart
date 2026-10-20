import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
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

/// Widest the list grows on tablets / desktop; wider reads as a wall of text.
const double _maxContentWidth = 760;

class MaintenanceScreen extends ConsumerStatefulWidget {
  const MaintenanceScreen({super.key, this.openCreate = false});

  /// Opens the add-entry flow (item picker) on first frame (quick add
  /// entry, `/maintenance?create=1`).
  final bool openCreate;

  @override
  ConsumerState<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends ConsumerState<MaintenanceScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  MaintenanceFilterStatus get _selectedTab =>
      MaintenanceFilterStatus.values[_tabController.index];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: MaintenanceFilterStatus.values.length,
      vsync: this,
      initialIndex: ref.read(maintenanceControllerProvider).activeTab.index,
    );
    _tabController.addListener(_onTabChanged);
    // Refresh on every visit; the controller outlives the screen.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _ensureLoaded(refresh: true),
    );
    if (widget.openCreate) _openCreateFromLink();
  }

  @override
  void didUpdateWidget(covariant MaintenanceScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The shell keeps this branch alive, so a later `?create=1` arrives as a
    // widget update rather than a fresh initState.
    if (widget.openCreate && !oldWidget.openCreate) _openCreateFromLink();
  }

  void _openCreateFromLink() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await _addEntry();
      if (!mounted || !widget.openCreate) return;
      // Drop `?create=1` so the next quick add link opens the flow again.
      GoRouter.maybeOf(context)?.go(Routes.maintenance_);
    });
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    ref.read(maintenanceControllerProvider.notifier).switchTab(_selectedTab);
  }

  /// Loads the selected tab when the controller has nothing yet — on first
  /// open and after it was rebuilt (collection switch) — or, with [refresh],
  /// reloads it in place.
  void _ensureLoaded({bool refresh = false}) {
    if (!mounted) return;
    final notifier = ref.read(maintenanceControllerProvider.notifier);
    final state = ref.read(maintenanceControllerProvider);
    if (state.activeTab != _selectedTab) {
      notifier.switchTab(_selectedTab);
    } else if (refresh || state.status == MaintenanceLoadStatus.initial) {
      notifier.load();
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _addEntry() async {
    final navigator = Navigator.of(context);
    final itemId = await showDialog<String>(
      context: context,
      builder: (_) => const _ItemPickerDialog(),
    );
    if (itemId == null || !mounted) return;
    await showModalBottomSheet<void>(
      context: navigator.context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => MaintenanceFormSheet(itemId: itemId),
    );
    if (mounted) ref.read(maintenanceControllerProvider.notifier).load();
  }

  void _showNotice(MaintenanceNotice notice) {
    final l10n = AppLocalizations.of(context)!;
    final error = notice.error;
    final String message;
    if (error is QueuedOfflineException) {
      message = l10n.savedOfflineWillSync;
    } else if (error is NotFoundException) {
      message = l10n.maintenanceEntryGoneSnackbar;
    } else {
      final failed = error != null;
      message = switch (notice.action) {
        MaintenanceAction.complete =>
          failed
              ? l10n.maintenanceMarkCompleteErrorSnackbar
              : l10n.maintenanceMarkedCompleteSnackbar,
        MaintenanceAction.undoComplete =>
          failed
              ? l10n.maintenanceUndoCompleteErrorSnackbar
              : l10n.maintenanceCompletionUndoneSnackbar,
        MaintenanceAction.snooze =>
          failed || notice.date == null
              ? l10n.maintenanceSnoozeErrorSnackbar
              : l10n.maintenanceSnoozedSnackbar(
                  DateFormat.yMMMd(
                    Localizations.localeOf(context).toLanguageTag(),
                  ).format(notice.date!),
                ),
        MaintenanceAction.delete =>
          failed
              ? l10n.maintenanceDeleteErrorSnackbar
              : l10n.maintenanceDeletedSnackbar,
        MaintenanceAction.loadMore => l10n.maintenanceLoadMoreError,
      };
    }
    final undoable = notice.undoable;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: undoable == null
              ? null
              : SnackBarAction(
                  label: l10n.maintenanceUndoCompleteAction,
                  onPressed: () => ref
                      .read(maintenanceControllerProvider.notifier)
                      .undoComplete(undoable),
                ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // One listener for the whole screen: each card used to register its own,
    // so one failure showed a snackbar per visible card.
    ref.listen<MaintenanceState>(maintenanceControllerProvider, (prev, next) {
      final notice = next.notice;
      if (notice != null && !identical(notice, prev?.notice)) {
        _showNotice(notice);
      }
      if (next.status == MaintenanceLoadStatus.initial) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _ensureLoaded());
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: shellLeading(context),
        title: Text(
          l10n.maintenanceModule,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: l10n.maintenanceTabScheduled),
            Tab(text: l10n.maintenanceTabCompleted),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.maintenanceAddAction,
        onPressed: _addEntry,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          const _SearchField(),
          Expanded(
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

class _MaintenanceTabBody extends ConsumerWidget {
  const _MaintenanceTabBody({required this.status});

  final MaintenanceFilterStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(maintenanceControllerProvider);
    final notifier = ref.read(maintenanceControllerProvider.notifier);

    // The controller serves one tab at a time; the other page stays blank
    // rather than flashing the wrong tab's entries during the swipe.
    if (state.activeTab != status) return const SizedBox.shrink();

    // While filtered, the chips stay up (with a spinner in the footer) so
    // the user can change or clear the filter.
    if ((state.status == MaintenanceLoadStatus.initial ||
            state.status == MaintenanceLoadStatus.loading) &&
        state.entries.isEmpty &&
        !state.isFiltered) {
      return LoadingView(semanticsLabel: l10n.maintenanceModule);
    }

    if (state.status == MaintenanceLoadStatus.failure &&
        state.entries.isEmpty) {
      return ErrorView(
        message: l10n.maintenanceLoadError,
        retryLabel: l10n.maintenanceReloadAction,
        onRetry: notifier.load,
      );
    }

    final completedTab = status == MaintenanceFilterStatus.completed;

    if (state.entries.isEmpty && !state.isFiltered) {
      return RefreshIndicator(
        onRefresh: notifier.refresh,
        child: _FillScrollable(
          child: completedTab
              ? EmptyStateView(
                  icon: Icons.check_circle_outline,
                  title: l10n.maintenanceEmptyCompletedTitle,
                  subtitle: l10n.maintenanceEmptyCompletedBody,
                )
              : EmptyStateView(
                  icon: Icons.build_outlined,
                  title: l10n.maintenanceEmptyScheduledTitle,
                  subtitle: l10n.maintenanceEmptyScheduledBody,
                ),
        ),
      );
    }

    // Filtered on the server (MT4), so every page holds only matches.
    final visible = state.entries;

    return RefreshIndicator(
      onRefresh: notifier.refresh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final gutter = math.max(
            HoomiSpacing.md,
            (constraints.maxWidth - _maxContentWidth) / 2,
          );
          return NotificationListener<ScrollEndNotification>(
            onNotification: (notification) {
              if (notification.metrics.extentAfter < 300) notifier.loadMore();
              return false;
            },
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              // Bottom room so the FAB never covers the last card's button.
              padding: EdgeInsetsDirectional.fromSTEB(
                gutter,
                HoomiSpacing.sm,
                gutter,
                88,
              ),
              itemCount: visible.length + 2,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _DateFilterChips(
                    selected: state.dateFilter,
                    showOverdue: !completedTab,
                    onSelected: (f) => notifier.setDateFilter(
                      f,
                      firstDayOfWeekIndex: MaterialLocalizations.of(
                        context,
                      ).firstDayOfWeekIndex,
                    ),
                  );
                }
                final entryIndex = index - 1;
                if (entryIndex == visible.length) {
                  return _ListFooter(
                    state: state,
                    filteredEmpty:
                        visible.isEmpty &&
                        state.status == MaintenanceLoadStatus.loaded,
                    onLoadMore: notifier.loadMore,
                    onShowAll: notifier.clearFilters,
                  );
                }
                final entry = visible[entryIndex];
                return Padding(
                  key: ValueKey(entry.id),
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                  child: MaintenanceEntryCard(
                    entry: entry,
                    busy: state.busyIds.contains(entry.id),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// A scrollable that fills the viewport, so an empty state can still be
/// pulled to refresh.
class _FillScrollable extends StatelessWidget {
  const _FillScrollable({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _DateFilterChips extends StatelessWidget {
  const _DateFilterChips({
    required this.selected,
    required this.showOverdue,
    required this.onSelected,
  });

  final MaintenanceDateFilter selected;
  final bool showOverdue;
  final ValueChanged<MaintenanceDateFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final filters = [
      for (final f in MaintenanceDateFilter.values)
        if (showOverdue || f != MaintenanceDateFilter.overdue) f,
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Wrap(
        spacing: HoomiSpacing.xs,
        runSpacing: HoomiSpacing.xs,
        children: [
          for (final f in filters)
            ChoiceChip(
              label: Text(switch (f) {
                MaintenanceDateFilter.all => l10n.maintenanceFilterAll,
                MaintenanceDateFilter.overdue => l10n.maintenanceFilterOverdue,
                MaintenanceDateFilter.thisWeek =>
                  l10n.maintenanceFilterThisWeek,
                MaintenanceDateFilter.thisMonth =>
                  l10n.maintenanceFilterThisMonth,
              }),
              selected: selected == f,
              onSelected: (_) => onSelected(f),
            ),
        ],
      ),
    );
  }
}

/// Server-side search over entry and item names. Survives tab switches.
class _SearchField extends ConsumerStatefulWidget {
  const _SearchField();

  @override
  ConsumerState<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<_SearchField> {
  late final TextEditingController _controller = TextEditingController(
    text: ref.read(maintenanceControllerProvider).query,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    ref.read(maintenanceControllerProvider.notifier).setQuery(value);
    setState(() {}); // clear button
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // "Show all" clears the query in the controller; mirror it here.
    ref.listen<String>(maintenanceControllerProvider.select((s) => s.query), (
      _,
      query,
    ) {
      if (query.isEmpty && _controller.text.trim().isNotEmpty) {
        _controller.clear();
        setState(() {});
      }
    });
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxContentWidth),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.md,
            0,
          ),
          child: TextField(
            controller: _controller,
            onChanged: _onChanged,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.maintenanceSearchHint,
              prefixIcon: const Icon(Icons.search),
              isDense: true,
              border: const OutlineInputBorder(),
              suffixIcon: _controller.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: l10n.clearSearch,
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        _onChanged('');
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ListFooter extends StatelessWidget {
  const _ListFooter({
    required this.state,
    required this.filteredEmpty,
    required this.onLoadMore,
    required this.onShowAll,
  });

  final MaintenanceState state;
  final bool filteredEmpty;
  final VoidCallback onLoadMore;
  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        if (state.status == MaintenanceLoadStatus.loading &&
            state.entries.isEmpty)
          const Padding(
            padding: EdgeInsets.all(HoomiSpacing.lg),
            child: CircularProgressIndicator(),
          ),
        if (filteredEmpty)
          EmptyStateView(
            icon: Icons.filter_alt_off_outlined,
            title: l10n.maintenanceFilterEmptyTitle,
            subtitle: l10n.maintenanceFilterEmptyBody,
            action: OutlinedButton(
              onPressed: onShowAll,
              child: Text(l10n.maintenanceShowAll),
            ),
          ),
        // An explicit button as well as scroll-to-load: a filtered list can
        // be too short to scroll, which left the remaining pages unreachable.
        if (state.hasMore)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: state.isLoadingMore
                ? const SizedBox.square(
                    dimension: 32,
                    child: CircularProgressIndicator(strokeWidth: 3),
                  )
                : TextButton(
                    onPressed: onLoadMore,
                    child: Text(l10n.maintenanceLoadMoreAction),
                  ),
          ),
      ],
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
  Timer? _debounce;
  List<ItemSummary> _items = const [];
  bool _loading = true;
  bool _failed = false;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  /// Searches on the server (the old dialog filtered the first 100 items
  /// locally, so anything past them could never be picked).
  Future<void> _loadItems() async {
    final request = ++_request;
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final page = await ref
          .read(itemsRepositoryProvider)
          .fetchItems(
            ItemsQuery(
              search: _searchController.text,
              sort: ItemsSort.name,
              pageSize: 50,
            ),
          );
      if (!mounted || request != _request) return;
      setState(() {
        _items = page.items;
        _loading = false;
      });
    } catch (e) {
      printLog('[ItemPickerDialog] _loadItems failed: $e');
      if (!mounted || request != _request) return;
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  void _onSearchChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), _loadItems);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    final Widget body;
    if (_loading) {
      body = LoadingView(semanticsLabel: l10n.maintenanceSelectItemTitle);
    } else if (_failed) {
      body = ErrorView(
        message: l10n.maintenanceItemsLoadError,
        onRetry: _loadItems,
      );
    } else if (_items.isEmpty) {
      body = EmptyStateView(
        icon: Icons.search_off,
        title: l10n.maintenanceNoItemsFound,
      );
    } else {
      body = ListView.builder(
        itemCount: _items.length,
        itemBuilder: (ctx, i) {
          final item = _items[i];
          final location = item.location?.name;
          return ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: Text(
              item.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: location == null || location.isEmpty
                ? null
                : Text(location, maxLines: 1, overflow: TextOverflow.ellipsis),
            onTap: () => Navigator.of(ctx).pop(item.id),
          );
        },
      );
    }

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480, maxHeight: 560),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.lg,
                HoomiSpacing.lg,
                HoomiSpacing.lg,
                HoomiSpacing.sm,
              ),
              child: Text(
                l10n.maintenanceSelectItemTitle,
                style: textTheme.titleLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText: l10n.maintenanceSelectItemHint,
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Expanded(child: body),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    MaterialLocalizations.of(context).cancelButtonLabel,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
