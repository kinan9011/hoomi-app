import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../../items/ui/widgets/maintenance_form_sheet.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/maintenance_controller.dart';
import 'widgets/maintenance_actions.dart';
import 'widgets/maintenance_entry_card.dart';

/// Maintenance (`hoomi-screens3.jsx:5-34`): BigTitle with this week's count,
/// Scheduled | Completed switch, search, server date filters, Scheduled
/// grouped Late / This week / Later, "Add reminder" FAB → item picker → form.
class MaintenanceScreen extends ConsumerStatefulWidget {
  const MaintenanceScreen({super.key, this.openCreate = false});

  /// Opens the add-entry flow (item picker) on first frame (quick add
  /// entry, `/maintenance?create=1`).
  final bool openCreate;

  @override
  ConsumerState<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends ConsumerState<MaintenanceScreen> {
  late MaintenanceFilterStatus _tab = ref
      .read(maintenanceControllerProvider)
      .activeTab;

  @override
  void initState() {
    super.initState();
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

  void _selectTab(MaintenanceFilterStatus tab) {
    if (tab == _tab) return;
    setState(() => _tab = tab);
    ref.read(maintenanceControllerProvider.notifier).switchTab(tab);
  }

  /// Loads the selected tab when the controller has nothing yet — on first
  /// open and after it was rebuilt (collection switch) — or, with [refresh],
  /// reloads it in place.
  void _ensureLoaded({bool refresh = false}) {
    if (!mounted) return;
    final notifier = ref.read(maintenanceControllerProvider.notifier);
    final state = ref.read(maintenanceControllerProvider);
    if (state.activeTab != _tab) {
      notifier.switchTab(_tab);
    } else if (refresh || state.status == MaintenanceLoadStatus.initial) {
      notifier.load();
    }
  }

  Future<void> _addEntry() async {
    final navigator = Navigator.of(context);
    final itemId = await showDialog<String>(
      context: context,
      builder: (_) => const _ItemPickerDialog(),
    );
    if (itemId == null || !mounted) return;
    await showMaintenanceFormSheet(navigator.context, itemId: itemId);
    if (mounted) ref.read(maintenanceControllerProvider.notifier).load();
  }

  void _showNotice(MaintenanceNotice notice) {
    final l10n = AppLocalizations.of(context)!;
    final error = notice.error;
    // The edit form reports its own failure inline; only "saved offline"
    // needs a snackbar.
    if (notice.action == MaintenanceAction.edit &&
        error is! QueuedOfflineException) {
      return;
    }
    final String message;
    if (error is QueuedOfflineException) {
      message = l10n.savedOfflineWillSync;
    } else if (error is NotFoundException) {
      message = l10n.maintenanceEntryGoneSnackbar;
    } else {
      final failed = error != null;
      final interval =
          ref.read(maintenanceLastCompletedProvider)?.recurringIntervalDays ??
          0;
      message = switch (notice.action) {
        MaintenanceAction.complete =>
          failed
              ? l10n.maintenanceMarkCompleteErrorSnackbar
              // Recurring: the server already scheduled the next one.
              : notice.undoable == null && interval > 0
              ? l10n.maintenanceDoneNextIn(interval)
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
        MaintenanceAction.edit => l10n.maintenanceSaveError,
        MaintenanceAction.loadMore => l10n.maintenanceLoadMoreError,
      };
    }
    final undoable = notice.undoable;
    // A SnackBar, not a toast: Undo needs an action (`showHToast` has none).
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
    final state = ref.watch(maintenanceControllerProvider);
    final notifier = ref.read(maintenanceControllerProvider.notifier);

    // One listener for the whole screen (the detail page relies on it too),
    // so one failure shows one snackbar.
    ref.listen<MaintenanceState>(maintenanceControllerProvider, (prev, next) {
      final notice = next.notice;
      if (notice != null && !identical(notice, prev?.notice)) {
        _showNotice(notice);
      }
      if (next.status == MaintenanceLoadStatus.initial) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _ensureLoaded());
      }
    });

    final completedTab = _tab == MaintenanceFilterStatus.completed;
    final current = state.activeTab == _tab;
    final now = DateTime.now();
    final dueThisWeek = state.entries.where((e) {
      final days = maintenanceDueDays(e, now);
      return days != null && days <= 7;
    }).length;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(context),
      floatingActionButton: HFab(
        label: l10n.maintenanceAddReminder,
        onPressed: _addEntry,
      ),
      body: NotificationListener<ScrollEndNotification>(
        onNotification: (notification) {
          if (notification.metrics.extentAfter < 300) notifier.loadMore();
          return false;
        },
        child: GlassScreen(
          onRefresh: notifier.refresh,
          children: [
            BigTitle(
              title: l10n.maintenanceModule,
              subtitle:
                  !completedTab &&
                      current &&
                      state.status == MaintenanceLoadStatus.loaded &&
                      !state.isFiltered
                  ? l10n.maintenanceThisWeekCount(dueThisWeek)
                  : null,
              module: HoomiModule.maintenance,
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: HoomiViewToggle<MaintenanceFilterStatus>(
                  showLabels: true,
                  selected: _tab,
                  onChanged: _selectTab,
                  options: [
                    HoomiViewOption(
                      value: MaintenanceFilterStatus.scheduled,
                      icon: Icons.event_rounded,
                      label: l10n.maintenanceTabScheduled,
                    ),
                    HoomiViewOption(
                      value: MaintenanceFilterStatus.completed,
                      icon: Icons.task_alt_rounded,
                      label: l10n.maintenanceTabCompleted,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const _SearchField(),
            const SizedBox(height: 12),
            ..._body(context, l10n, state, notifier, completedTab, current),
            // Room so the FAB never covers the last row's button.
            const SizedBox(height: 72),
          ],
        ),
      ),
    );
  }

  List<Widget> _body(
    BuildContext context,
    AppLocalizations l10n,
    MaintenanceState state,
    MaintenanceController notifier,
    bool completedTab,
    bool current,
  ) {
    // While filtered, the chips stay up (with a spinner in the footer) so
    // the user can change or clear the filter.
    if (!current ||
        ((state.status == MaintenanceLoadStatus.initial ||
                state.status == MaintenanceLoadStatus.loading) &&
            state.entries.isEmpty &&
            !state.isFiltered)) {
      return [
        SizedBox(
          height: 240,
          child: LoadingView(semanticsLabel: l10n.maintenanceModule),
        ),
      ];
    }

    if (state.status == MaintenanceLoadStatus.failure &&
        state.entries.isEmpty) {
      return [
        ErrorView(
          message: l10n.maintenanceLoadError,
          retryLabel: l10n.maintenanceReloadAction,
          onRetry: notifier.load,
        ),
      ];
    }

    if (state.entries.isEmpty && !state.isFiltered) {
      return [
        completedTab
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
      ];
    }

    // Filtered on the server (MT4), so every page holds only matches.
    final entries = state.entries;
    Widget rows(List<MaintenanceEntrySummary> list) => GlassList(
      children: [
        for (final entry in list)
          MaintenanceEntryCard(
            key: ValueKey(entry.id),
            entry: entry,
            busy: state.busyIds.contains(entry.id),
          ),
      ],
    );

    final now = DateTime.now();
    return [
      _DateFilterChips(
        selected: state.dateFilter,
        showOverdue: !completedTab,
        onSelected: (f) => notifier.setDateFilter(
          f,
          firstDayOfWeekIndex: MaterialLocalizations.of(
            context,
          ).firstDayOfWeekIndex,
        ),
      ),
      if (completedTab && entries.isNotEmpty) ...[
        const SizedBox(height: 14),
        rows(entries),
      ] else
        for (final group in MaintenanceGroup.values)
          if (entries
                  .where(
                    (e) =>
                        maintenanceGroupFor(maintenanceDueDays(e, now)) ==
                        group,
                  )
                  .toList()
              case final inGroup when inGroup.isNotEmpty) ...[
            SecTitle(title: maintenanceGroupTitle(l10n, group)),
            rows(inGroup),
          ],
      _ListFooter(
        state: state,
        filteredEmpty:
            entries.isEmpty && state.status == MaintenanceLoadStatus.loaded,
        onLoadMore: notifier.loadMore,
        onShowAll: notifier.clearFilters,
      ),
    ];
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
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final f in filters)
          // HChip is 40 high; the box pads it to the 44 px tap target.
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: HChip(
              label: switch (f) {
                MaintenanceDateFilter.all => l10n.maintenanceFilterAll,
                MaintenanceDateFilter.overdue => l10n.maintenanceFilterOverdue,
                MaintenanceDateFilter.thisWeek =>
                  l10n.maintenanceFilterThisWeek,
                MaintenanceDateFilter.thisMonth =>
                  l10n.maintenanceFilterThisMonth,
              },
              selected: selected == f,
              onTap: () => onSelected(f),
            ),
          ),
      ],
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
      }
    });
    return HField(
      controller: _controller,
      icon: Icons.search_rounded,
      hint: l10n.maintenanceSearchHint,
      onChanged: ref.read(maintenanceControllerProvider.notifier).setQuery,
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
            padding: EdgeInsets.all(24),
            child: CircularProgressIndicator(),
          ),
        if (filteredEmpty)
          EmptyStateView(
            icon: Icons.filter_alt_off_outlined,
            title: l10n.maintenanceFilterEmptyTitle,
            subtitle: l10n.maintenanceFilterEmptyBody,
            action: HButton.glass(
              label: l10n.maintenanceShowAll,
              onPressed: onShowAll,
            ),
          ),
        // An explicit button as well as scroll-to-load: a filtered list can
        // be too short to scroll, which left the remaining pages unreachable.
        if (state.hasMore)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: state.isLoadingMore
                ? const SizedBox.square(
                    dimension: 32,
                    child: CircularProgressIndicator(strokeWidth: 3),
                  )
                : HButton.ghost(
                    label: l10n.maintenanceLoadMoreAction,
                    onPressed: onLoadMore,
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
    final g = context.glass;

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
      body = ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _items.length,
        separatorBuilder: (_, _) => Divider(height: 1, color: g.hair),
        itemBuilder: (ctx, i) {
          final item = _items[i];
          final location = item.location?.name;
          return HRow(
            leading: HThumb(
              icon: Icons.inventory_2_rounded,
              hue: HoomiModule.maintenance.hue,
              size: 40,
            ),
            title: Text(item.name),
            subtitle: location == null || location.isEmpty
                ? null
                : Text(location, maxLines: 1, overflow: TextOverflow.ellipsis),
            onTap: () => Navigator.of(ctx).pop(item.id),
          );
        },
      );
    }

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(g.radius),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480, maxHeight: 560),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 20, 12),
              child: Text(
                l10n.maintenanceSelectItemTitle,
                style: hText(context, 20, weight: FontWeight.w800),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: HField(
                controller: _searchController,
                autofocus: true,
                icon: Icons.search_rounded,
                hint: l10n.maintenanceSelectItemHint,
                onChanged: _onSearchChanged,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(child: body),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: HButton.ghost(
                  label: MaterialLocalizations.of(context).cancelButtonLabel,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
