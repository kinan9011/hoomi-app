import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../settings/data/appearance_notifier.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/subscription_card.dart';

class SubscriptionTrackerListScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerListScreen({super.key});

  @override
  ConsumerState<SubscriptionTrackerListScreen> createState() =>
      _SubscriptionTrackerListScreenState();
}

class _SubscriptionTrackerListScreenState
    extends ConsumerState<SubscriptionTrackerListScreen> {
  late final TextEditingController _searchController;

  /// null = all statuses; 'active', 'paused', 'cancelled'
  String? _activeStatusFilter;

  /// null = all categories
  String? _activeCategoryFilter;

  String _sortMode = 'name';

  static const _statusValues = ['all', 'active', 'paused', 'cancelled'];
  static const _categoryValues = [
    'streaming',
    'software',
    'utilities',
    'insurance',
    'fitness',
    'other',
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      ref
          .read(subscriptionTrackerListControllerProvider.notifier)
          .setSearchQuery(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyStatusFilter(String status) {
    final bool? active = switch (status) {
      'active' => true,
      'paused' => null, // handled via setPausedOnly
      'cancelled' => false,
      _ => null, // 'all'
    };
    final bool pausedOnly = status == 'paused';

    setState(() {
      _activeStatusFilter = status == 'all' ? null : status;
    });

    final notifier = ref.read(
      subscriptionTrackerListControllerProvider.notifier,
    );
    notifier.setPausedOnly(pausedOnly);
    notifier.applyFilters(
      active: active,
      category: _activeCategoryFilter,
    );
  }

  void _applyCategoryFilter(String? category) {
    setState(() => _activeCategoryFilter = category);
    ref
        .read(subscriptionTrackerListControllerProvider.notifier)
        .applyFilters(
          active: _statusToActive(_activeStatusFilter),
          category: category,
        );
  }

  bool? _statusToActive(String? status) => switch (status) {
    'active' => true,
    'cancelled' => false,
    _ => null,
  };

  bool get _isFiltered =>
      _searchController.text.isNotEmpty ||
      _activeStatusFilter != null ||
      _activeCategoryFilter != null;

  List<TrackedSubscriptionOut> _sorted(List<TrackedSubscriptionOut> items) {
    final list = List<TrackedSubscriptionOut>.from(items);
    switch (_sortMode) {
      case 'nextBilling':
        list.sort((a, b) {
          final aDate = a.nextBilling;
          final bDate = b.nextBilling;
          return aDate.compareTo(bDate);
        });
      case 'amount':
        list.sort((a, b) => b.amount.compareTo(a.amount));
      default: // 'name'
        list.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
    }
    return list;
  }

  String _statusLabel(String status, AppLocalizations l10n) =>
      switch (status) {
        'all' => l10n.subTrackerFilterAll,
        'active' => l10n.subTrackerFilterActive,
        'paused' => l10n.subTrackerFilterPaused,
        'cancelled' => l10n.subTrackerFilterCancelled,
        _ => status,
      };

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(subscriptionTrackerListControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.subTrackerAllSubscriptions),
        backgroundColor: colors.bgRaised,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort_outlined),
            onSelected: (v) => setState(() => _sortMode = v),
            itemBuilder:
                (_) => [
                  PopupMenuItem(
                    value: 'name',
                    child: Text(l10n.subTrackerSortName),
                  ),
                  PopupMenuItem(
                    value: 'nextBilling',
                    child: Text(l10n.subTrackerSortNextBilling),
                  ),
                  PopupMenuItem(
                    value: 'amount',
                    child: Text(l10n.subTrackerSortAmount),
                  ),
                ],
          ),
          IconButton(
            icon: const Icon(Icons.add_outlined),
            tooltip: l10n.subTrackerAddSubscription,
            onPressed: () => context.push(AppRoutes.subscriptionTrackerCreate),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Search field
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: ListenableBuilder(
              listenable: _searchController,
              builder: (context, _) {
                return TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: l10n.subTrackerSearchHint,
                    prefixIcon: const Icon(Icons.search_outlined),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: _searchController.clear,
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: Row(
                spacing: HoomiSpacing.sm,
                children: [
                  for (final status in _statusValues)
                    FilterChip(
                      label: Text(_statusLabel(status, l10n)),
                      selected: status == 'all'
                          ? _activeStatusFilter == null
                          : _activeStatusFilter == status,
                      onSelected: (_) => _applyStatusFilter(status),
                    ),
                  const VerticalDivider(width: 1),
                  for (final cat in _categoryValues)
                    FilterChip(
                      label: Text(
                        cat.substring(0, 1).toUpperCase() + cat.substring(1),
                      ),
                      selected: _activeCategoryFilter == cat,
                      onSelected: (selected) =>
                          _applyCategoryFilter(selected ? cat : null),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: _buildBody(
              context: context,
              state: state,
              colors: colors,
              l10n: l10n,
              density: density,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required SubscriptionTrackerListState state,
    required HoomiColors colors,
    required AppLocalizations l10n,
    required HoomiDensity density,
  }) {
    final isLoading =
        state.status == SubscriptionTrackerListStatus.loading ||
        state.status == SubscriptionTrackerListStatus.initial;
    final hasError = state.error != null;
    final items = state.filteredSubscriptions;

    if (isLoading && items.isEmpty) {
      return LoadingView(message: l10n.subTrackerLoadingSubscriptions);
    }

    if (hasError && items.isEmpty) {
      return ErrorView(
        message: l10n.subTrackerErrorList,
        onRetry: () => ref
            .read(subscriptionTrackerListControllerProvider.notifier)
            .refresh(),
      );
    }

    if (items.isEmpty) {
      if (_isFiltered) {
        return Center(
          child: EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.subTrackerNoResults,
            subtitle: l10n.subTrackerEmptyBodyFiltered,
          ),
        );
      }
      return Center(
        child: EmptyStateView(
          icon: Icons.receipt_long_outlined,
          title: l10n.subTrackerNoSubscriptions,
          subtitle: l10n.subTrackerEmptyBodyList,
          action: FilledButton(
            onPressed: () => context.push(AppRoutes.subscriptionTrackerCreate),
            child: Text(l10n.subTrackerAddSubscription),
          ),
        ),
      );
    }

    final sorted = _sorted(items);
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.xl2),
      itemCount: sorted.length,
      separatorBuilder: (context, index) =>
          Divider(height: 1, color: colors.hairlineSoft),
      itemBuilder: (context, index) {
        final sub = sorted[index];
        return SubscriptionCard(
          subscription: sub,
          density: density,
          onTap: () => context.push(
            AppRoutes.subscriptionTrackerDetail(sub.id),
          ),
        );
      },
    );
  }
}
