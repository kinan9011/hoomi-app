import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/food_batches_controller.dart';
import '../models/food_models.dart';

enum _BatchViewMode { list, grid, table }

enum _BatchStatusFilter { all, active, expiringSoon, expired, consumed }

enum _BatchSortKey { batchNumber, expiry, quantity, price }

enum _BatchAction { edit, delete }

class FoodBatchesScreen extends ConsumerStatefulWidget {
  const FoodBatchesScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<FoodBatchesScreen> createState() =>
      _FoodBatchesScreenState();
}

class _FoodBatchesScreenState extends ConsumerState<FoodBatchesScreen> {
  final TextEditingController _searchController = TextEditingController();

  _BatchViewMode _viewMode = _BatchViewMode.list;
  _BatchStatusFilter _statusFilter = _BatchStatusFilter.all;
  _BatchSortKey _sortKey = _BatchSortKey.expiry;
  bool _ascending = true;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodBatchesControllerProvider(widget.itemId));
    final controller = ref.read(
      foodBatchesControllerProvider(widget.itemId).notifier,
    );
    final isWide = MediaQuery.sizeOf(context).width >= 760;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.pantryBatchesTitle),
        scrolledUnderElevation: 1,
        actions: [
          if (!isWide)
            IconButton(
              icon: const Icon(Icons.add_rounded),
              tooltip: l10n.pantryBatchesEmptyCta,
              onPressed: () => _openAddSheet(context, controller),
            ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: _buildBody(context, state, controller),
      ),
    );
  }

  Widget _buildBody(
      BuildContext context,
      FoodBatchesState state,
      FoodBatchesController controller,
      ) {
    final l10n = AppLocalizations.of(context)!;

    if (state.status == FoodBatchesStatus.loading && state.batches.isEmpty) {
      return LoadingView(
        message: l10n.pantryBatchesLoading,
        semanticsLabel: l10n.pantryBatchesLoading,
      );
    }

    if (state.status == FoodBatchesStatus.failure && state.batches.isEmpty) {
      return ErrorView(
        message: l10n.pantryBatchesError,
        retryLabel: l10n.retry,
        onRetry: controller.load,
      );
    }

    if (state.status == FoodBatchesStatus.empty || state.batches.isEmpty) {
      return _EmptyBatchesState(
        onAdd: () => _openAddSheet(context, controller),
      );
    }

    final filteredBatches = _filterAndSort(state.batches);

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: CustomScrollView(
        key: PageStorageKey<String>('food-batches-${widget.itemId}'),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (state.status == FoodBatchesStatus.loading)
            const SliverToBoxAdapter(child: LinearProgressIndicator()),
          SliverToBoxAdapter(
            child: _ResponsiveContent(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  0,
                ),
                child: _BatchSummary(
                  batches: state.batches,
                  onFilterSelected: (filter) {
                    setState(() => _statusFilter = filter);
                  },
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _ResponsiveContent(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  0,
                ),
                child: _buildToolbar(
                  context,
                  totalCount: state.batches.length,
                  shownCount: filteredBatches.length,
                  controller: controller,
                ),
              ),
            ),
          ),
          if (state.status == FoodBatchesStatus.failure)
            SliverToBoxAdapter(
              child: _ResponsiveContent(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    0,
                  ),
                  child: _InlineLoadError(onRetry: controller.load),
                ),
              ),
            ),
          if (filteredBatches.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: _NoResultsState(onClear: _clearFilters),
            )
          else
            ..._buildResultsSlivers(
              context,
              filteredBatches,
              controller,
            ),
          const SliverToBoxAdapter(
            child: SizedBox(height: HoomiSpacing.xl),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar(
      BuildContext context, {
        required int totalCount,
        required int shownCount,
        required FoodBatchesController controller,
      }) {
    final l10n = AppLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 760;
        final search = SearchBar(
          controller: _searchController,
          hintText: l10n.pantryBatchesSearchHint,
          leading: const Icon(Icons.search_rounded),
          trailing: [
            if (_searchController.text.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.close_rounded),
                tooltip: l10n.pantryBatchesClearFilters,
                onPressed: () {
                  _searchController.clear();
                  setState(() {});
                },
              ),
          ],
          onChanged: (_) => setState(() {}),
        );

        final utilityControls = Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: () => _openSortSheet(context),
              icon: const Icon(Icons.sort_rounded),
              label: Text(l10n.pantryBatchesSortButton),
            ),
            _ViewModeSelector(
              selected: _viewMode,
              onSelected: (mode) => setState(() => _viewMode = mode),
            ),
            if (isWide)
              FilledButton.icon(
                onPressed: () => _openAddSheet(context, controller),
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.pantryBatchesEmptyCta),
              ),
          ],
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: search),
                  const SizedBox(width: HoomiSpacing.md),
                  utilityControls,
                ],
              )
            else ...[
              search,
              const SizedBox(height: HoomiSpacing.sm),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: utilityControls,
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
            _StatusFilterBar(
              selected: _statusFilter,
              onSelected: (filter) {
                setState(() => _statusFilter = filter);
              },
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.pantryBatchesShowingCount(shownCount, totalCount),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(
                        context,
                      ).extension<HoomiColors>()!.inkSoft,
                    ),
                  ),
                ),
                if (_hasActiveFilters)
                  TextButton.icon(
                    onPressed: _clearFilters,
                    icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                    label: Text(l10n.pantryBatchesClearFilters),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }

  List<Widget> _buildResultsSlivers(
      BuildContext context,
      List<FoodItemBatchOut> batches,
      FoodBatchesController controller,
      ) {
    switch (_viewMode) {
      case _BatchViewMode.list:
        return [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
              0,
            ),
            sliver: SliverList.separated(
              itemCount: batches.length,
              separatorBuilder: (_, _) =>
              const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (context, index) {
                final batch = batches[index];
                return _AnimatedBatchEntry(
                  index: index,
                  child: _BatchCard(
                    batch: batch,
                    compact: true,
                    onTap: () => _openEditSheet(context, controller, batch),
                    onEdit: () => _openEditSheet(context, controller, batch),
                    onDelete: () =>
                        _confirmDelete(context, controller, batch),
                  ),
                );
              },
            ),
          ),
        ];
      case _BatchViewMode.grid:
        return [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
              0,
            ),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 390,
                mainAxisExtent: 276,
                crossAxisSpacing: HoomiSpacing.md,
                mainAxisSpacing: HoomiSpacing.md,
              ),
              itemCount: batches.length,
              itemBuilder: (context, index) {
                final batch = batches[index];
                return _AnimatedBatchEntry(
                  index: index,
                  child: _BatchCard(
                    batch: batch,
                    compact: false,
                    onTap: () => _openEditSheet(context, controller, batch),
                    onEdit: () => _openEditSheet(context, controller, batch),
                    onDelete: () =>
                        _confirmDelete(context, controller, batch),
                  ),
                );
              },
            ),
          ),
        ];
      case _BatchViewMode.table:
        return [
          SliverToBoxAdapter(
            child: _ResponsiveContent(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  0,
                ),
                child: _BatchTable(
                  batches: batches,
                  onOpen: (batch) =>
                      _openEditSheet(context, controller, batch),
                  onEdit: (batch) =>
                      _openEditSheet(context, controller, batch),
                  onDelete: (batch) =>
                      _confirmDelete(context, controller, batch),
                ),
              ),
            ),
          ),
        ];
    }
  }

  List<FoodItemBatchOut> _filterAndSort(List<FoodItemBatchOut> source) {
    final query = _searchController.text.trim().toLowerCase();
    final filtered = source.where((batch) {
      final matchesQuery = query.isEmpty ||
          batch.batchNumber.toLowerCase().contains(query) ||
          batch.lotNumber.toLowerCase().contains(query) ||
          batch.manufacturer.toLowerCase().contains(query) ||
          batch.notes.toLowerCase().contains(query);
      if (!matchesQuery) return false;

      final days = _daysUntilExpiry(batch.expiryDate);
      return switch (_statusFilter) {
        _BatchStatusFilter.all => true,
        _BatchStatusFilter.active =>
        batch.consumedAt == null && (days == null || days >= 0),
        _BatchStatusFilter.expiringSoon =>
        batch.consumedAt == null && days != null && days >= 0 && days <= 7,
        _BatchStatusFilter.expired =>
        batch.consumedAt == null && days != null && days < 0,
        _BatchStatusFilter.consumed => batch.consumedAt != null,
      };
    }).toList(growable: false);

    final sorted = filtered.toList(growable: true)
      ..sort((a, b) {
        return switch (_sortKey) {
          _BatchSortKey.batchNumber => _applySortDirection(
            _normalizedBatchName(a).compareTo(_normalizedBatchName(b)),
            ascending: _ascending,
          ),
          _BatchSortKey.expiry => _compareNullableDates(
            a.expiryDate,
            b.expiryDate,
            ascending: _ascending,
          ),
          _BatchSortKey.quantity => _applySortDirection(
            a.quantity.compareTo(b.quantity),
            ascending: _ascending,
          ),
          _BatchSortKey.price => _compareNullableNumbers(
            a.price,
            b.price,
            ascending: _ascending,
          ),
        };
      });
    return sorted;
  }

  bool get _hasActiveFilters =>
      _searchController.text.isNotEmpty ||
          _statusFilter != _BatchStatusFilter.all;

  void _clearFilters() {
    _searchController.clear();
    setState(() => _statusFilter = _BatchStatusFilter.all);
  }

  Future<void> _openSortSheet(BuildContext context) async {
    final result = await showModalBottomSheet<
        ({_BatchSortKey key, bool ascending})>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) => _BatchSortSheet(
        initialKey: _sortKey,
        initialAscending: _ascending,
      ),
    );
    if (result == null || !mounted) return;
    setState(() {
      _sortKey = result.key;
      _ascending = result.ascending;
    });
  }

  void _openAddSheet(
      BuildContext context,
      FoodBatchesController controller,
      ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => PantryBatchFormSheet(
        mode: PantryBatchFormMode.addBatch,
        kind: PantryBatchKind.food,
        onBatchSubmit: (food, supplies) async {
          if (food == null) return;
          await controller.addBatch(food);
          if (!sheetContext.mounted) return;
          Navigator.of(sheetContext).pop();
        },
        onRestockSubmit: null,
      ),
    );
  }

  void _openEditSheet(
      BuildContext context,
      FoodBatchesController controller,
      FoodItemBatchOut batch,
      ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => PantryBatchFormSheet(
        mode: PantryBatchFormMode.editBatch,
        kind: PantryBatchKind.food,
        initialBatch: batch,
        onBatchSubmit: (food, supplies) async {
          if (food == null) return;
          await controller.updateBatch(
            batch.id,
            FoodItemBatchUpdate(
              quantity: food.quantity,
              expiryDate: food.expiryDate,
              price: food.price,
              batchNumber: food.batchNumber,
              lotNumber: food.lotNumber,
              manufacturer: food.manufacturer,
              purchaseDate: food.purchaseDate,
              notes: food.notes,
            ),
          );
          if (!sheetContext.mounted) return;
          Navigator.of(sheetContext).pop();
        },
        onRestockSubmit: null,
      ),
    );
  }

  Future<void> _confirmDelete(
      BuildContext context,
      FoodBatchesController controller,
      FoodItemBatchOut batch,
      ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.delete_outline_rounded),
        title: Text(l10n.pantryBatchDeleteTitle),
        content: Text(l10n.pantryBatchDeleteDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.deleteBatch(batch.id);
    }
  }
}

class _ResponsiveContent extends StatelessWidget {
  const _ResponsiveContent({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1440),
        child: child,
      ),
    );
  }
}

class _BatchSummary extends StatelessWidget {
  const _BatchSummary({
    required this.batches,
    required this.onFilterSelected,
  });

  final List<FoodItemBatchOut> batches;
  final ValueChanged<_BatchStatusFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final active = batches.where((batch) {
      final days = _daysUntilExpiry(batch.expiryDate);
      return batch.consumedAt == null && (days == null || days >= 0);
    }).length;
    final expiring = batches.where((batch) {
      final days = _daysUntilExpiry(batch.expiryDate);
      return batch.consumedAt == null &&
          days != null &&
          days >= 0 &&
          days <= 7;
    }).length;
    final expired = batches.where((batch) {
      final days = _daysUntilExpiry(batch.expiryDate);
      return batch.consumedAt == null && days != null && days < 0;
    }).length;

    final entries = [
      (
      label: l10n.pantryBatchesSummaryTotal,
      value: batches.length,
      icon: Icons.inventory_2_outlined,
      filter: _BatchStatusFilter.all,
      ),
      (
      label: l10n.pantryBatchesSummaryActive,
      value: active,
      icon: Icons.check_circle_outline_rounded,
      filter: _BatchStatusFilter.active,
      ),
      (
      label: l10n.pantryBatchesSummaryExpiring,
      value: expiring,
      icon: Icons.schedule_outlined,
      filter: _BatchStatusFilter.expiringSoon,
      ),
      (
      label: l10n.pantryBatchesSummaryExpired,
      value: expired,
      icon: Icons.event_busy_outlined,
      filter: _BatchStatusFilter.expired,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 980
            ? 4
            : constraints.maxWidth >= 360
            ? 2
            : 1;
        final itemWidth =
            (constraints.maxWidth - (columns - 1) * HoomiSpacing.sm) / columns;

        return Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: [
            for (final entry in entries)
              SizedBox(
                width: itemWidth,
                child: _SummaryCard(
                  label: entry.label,
                  value: entry.value,
                  icon: entry.icon,
                  onTap: () => onFilterSelected(entry.filter),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final int value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            child: Icon(icon, color: theme.colorScheme.onPrimaryContainer),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  NumberFormat.decimalPattern(
                    Localizations.localeOf(context).toString(),
                  ).format(value),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ViewModeSelector extends StatelessWidget {
  const _ViewModeSelector({required this.selected, required this.onSelected});

  final _BatchViewMode selected;
  final ValueChanged<_BatchViewMode> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SegmentedButton<_BatchViewMode>(
      segments: [
        ButtonSegment(
          value: _BatchViewMode.list,
          icon: const Icon(Icons.view_agenda_outlined),
          label: Text(l10n.pantryBatchesViewList),
        ),
        ButtonSegment(
          value: _BatchViewMode.grid,
          icon: const Icon(Icons.grid_view_outlined),
          label: Text(l10n.pantryBatchesViewGrid),
        ),
        ButtonSegment(
          value: _BatchViewMode.table,
          icon: const Icon(Icons.table_rows_outlined),
          label: Text(l10n.pantryBatchesViewTable),
        ),
      ],
      selected: {selected},
      showSelectedIcon: false,
      onSelectionChanged: (selection) => onSelected(selection.first),
    );
  }
}

class _StatusFilterBar extends StatelessWidget {
  const _StatusFilterBar({required this.selected, required this.onSelected});

  final _BatchStatusFilter selected;
  final ValueChanged<_BatchStatusFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entries = [
      (_BatchStatusFilter.all, l10n.pantryBatchesFilterAll),
      (_BatchStatusFilter.active, l10n.pantryBatchesFilterActive),
      (
      _BatchStatusFilter.expiringSoon,
      l10n.pantryBatchesFilterExpiringSoon,
      ),
      (_BatchStatusFilter.expired, l10n.pantryBatchesFilterExpired),
      (_BatchStatusFilter.consumed, l10n.pantryBatchesFilterConsumed),
    ];

    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: entries.length,
        separatorBuilder: (_, _) => const SizedBox(width: HoomiSpacing.sm),
        itemBuilder: (context, index) {
          final entry = entries[index];
          return FilterChip(
            label: Text(entry.$2),
            selected: selected == entry.$1,
            onSelected: (_) => onSelected(entry.$1),
          );
        },
      ),
    );
  }
}

class _BatchCard extends StatelessWidget {
  const _BatchCard({
    required this.batch,
    required this.compact,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final FoodItemBatchOut batch;
  final bool compact;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final name = batch.batchNumber.trim().isEmpty
        ? l10n.foodBatchUnnamed
        : batch.batchNumber.trim();
    final quantity = NumberFormat.decimalPattern(locale).format(batch.quantity);

    return Semantics(
      container: true,
      button: true,
      label: '$name, $quantity',
      child: HoomiCard(
        onTap: onTap,
        child: compact
            ? Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _BatchLeadingIcon(batch: batch),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(child: _BatchDetails(batch: batch)),
            const SizedBox(width: HoomiSpacing.sm),
            _BatchActions(
              onEdit: onEdit,
              onDelete: onDelete,
            ),
          ],
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BatchLeadingIcon(batch: batch),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        l10n.pantryBatchesQuantityValue(quantity),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                _BatchActions(
                  onEdit: onEdit,
                  onDelete: onDelete,
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            Expanded(child: _BatchDetails(batch: batch, showTitle: false)),
          ],
        ),
      ),
    );
  }
}

class _BatchLeadingIcon extends StatelessWidget {
  const _BatchLeadingIcon({required this.batch});

  final FoodItemBatchOut batch;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final days = _daysUntilExpiry(batch.expiryDate);
    final isExpired = days != null && days < 0;
    final isExpiring = days != null && days >= 0 && days <= 7;
    final tone = batch.consumedAt != null
        ? colors.inkMuted
        : isExpired
        ? colors.danger
        : isExpiring
        ? colors.warning
        : colors.success;
    final icon = batch.consumedAt != null
        ? Icons.check_circle_outline_rounded
        : isExpired
        ? Icons.event_busy_outlined
        : Icons.inventory_2_outlined;

    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Icon(icon, color: _semanticForeground(context, tone)),
    );
  }
}

class _BatchDetails extends StatelessWidget {
  const _BatchDetails({required this.batch, this.showTitle = true});

  final FoodItemBatchOut batch;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final name = batch.batchNumber.trim().isEmpty
        ? l10n.foodBatchUnnamed
        : batch.batchNumber.trim();
    final quantity = NumberFormat.decimalPattern(locale).format(batch.quantity);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showTitle) ...[
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
        ],
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: [
            _MetaChip(
              icon: Icons.scale_outlined,
              label: l10n.pantryBatchesQuantityValue(quantity),
              color: colors.inkSoft,
            ),
            if (batch.expiryDate != null)
              _ExpiryChip(expiryDate: batch.expiryDate!),
            if (batch.price != null)
              _MetaChip(
                icon: Icons.payments_outlined,
                label: NumberFormat.simpleCurrency(
                  locale: locale,
                ).format(batch.price),
                color: colors.inkSoft,
              ),
            if (batch.consumedAt != null)
              _MetaChip(
                icon: Icons.check_circle_outline_rounded,
                label: l10n.foodBatchConsumed,
                color: colors.inkMuted,
              ),
          ],
        ),
        if (batch.lotNumber.isNotEmpty || batch.manufacturer.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            [
              if (batch.lotNumber.isNotEmpty)
                '${l10n.pantryBatchLotLabel}: ${batch.lotNumber}',
              if (batch.manufacturer.isNotEmpty)
                '${l10n.pantryBatchManufacturerLabel}: ${batch.manufacturer}',
            ].join(' • '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
          ),
        ],
        if (batch.notes.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            batch.notes,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
        ],
      ],
    );
  }
}

class _BatchActions extends StatelessWidget {
  const _BatchActions({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return PopupMenuButton<_BatchAction>(
      tooltip: l10n.actions,
      onSelected: (action) {
        switch (action) {
          case _BatchAction.edit:
            onEdit();
          case _BatchAction.delete:
            onDelete();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _BatchAction.edit,
          child: ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.edit_outlined),
            title: Text(l10n.pantryBatchEditAction),
          ),
        ),
        PopupMenuItem(
          value: _BatchAction.delete,
          child: ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.delete_outline, color: colors.danger),
            title: Text(
              l10n.pantryBatchDeleteAction,
              style: TextStyle(color: _semanticForeground(context, colors.danger)),
            ),
          ),
        ),
      ],
    );
  }
}

class _ExpiryChip extends StatelessWidget {
  const _ExpiryChip({required this.expiryDate});

  final DateTime expiryDate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final days = _daysUntilExpiry(expiryDate)!;
    final label = switch (days) {
      < 0 => l10n.foodBatchExpired,
      0 => l10n.foodBatchExpiresToday,
      1 => l10n.foodBatchExpiresTomorrow,
      <= 7 => l10n.foodBatchExpiresInDays(days),
      _ => l10n.foodBatchExpiresOn(
        DateFormat.yMMMd(locale).format(expiryDate),
      ),
    };
    final color = days < 0
        ? colors.danger
        : days <= 7
        ? colors.warning
        : colors.success;

    return _MetaChip(
      icon: days < 0 ? Icons.event_busy_outlined : Icons.event_outlined,
      label: label,
      color: color,
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final foreground = _semanticForeground(context, color);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.28)),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foreground),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BatchTable extends StatelessWidget {
  const _BatchTable({
    required this.batches,
    required this.onOpen,
    required this.onEdit,
    required this.onDelete,
  });

  final List<FoodItemBatchOut> batches;
  final ValueChanged<FoodItemBatchOut> onOpen;
  final ValueChanged<FoodItemBatchOut> onEdit;
  final ValueChanged<FoodItemBatchOut> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          showCheckboxColumn: false,
          headingRowColor: WidgetStatePropertyAll(colors.surfaceAlt),
          columns: [
            DataColumn(label: Text(l10n.pantryBatchNumberLabel)),
            DataColumn(label: Text(l10n.quantity), numeric: true),
            DataColumn(label: Text(l10n.expiry)),
            DataColumn(label: Text(l10n.price), numeric: true),
            DataColumn(label: Text(l10n.pantryBatchManufacturerLabel)),
            DataColumn(label: Text(l10n.actions)),
          ],
          rows: [
            for (final batch in batches)
              DataRow(
                onSelectChanged: (_) => onOpen(batch),
                cells: [
                  DataCell(
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 240),
                      child: Text(
                        batch.batchNumber.trim().isEmpty
                            ? l10n.foodBatchUnnamed
                            : batch.batchNumber.trim(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  DataCell(
                    Text(NumberFormat.decimalPattern(locale).format(batch.quantity)),
                  ),
                  DataCell(
                    batch.expiryDate == null
                        ? Text(l10n.pantryBatchExpiryDateNotSet)
                        : _ExpiryChip(expiryDate: batch.expiryDate!),
                  ),
                  DataCell(
                    Text(
                      batch.price == null
                          ? '—'
                          : NumberFormat.simpleCurrency(
                        locale: locale,
                      ).format(batch.price),
                    ),
                  ),
                  DataCell(
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 220),
                      child: Text(
                        batch.manufacturer.isEmpty ? '—' : batch.manufacturer,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  DataCell(
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: l10n.pantryBatchEditAction,
                          onPressed: () => onEdit(batch),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          color: _semanticForeground(context, colors.danger),
                          tooltip: l10n.pantryBatchDeleteAction,
                          onPressed: () => onDelete(batch),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _BatchSortSheet extends StatefulWidget {
  const _BatchSortSheet({
    required this.initialKey,
    required this.initialAscending,
  });

  final _BatchSortKey initialKey;
  final bool initialAscending;

  @override
  State<_BatchSortSheet> createState() => _BatchSortSheetState();
}

class _BatchSortSheetState extends State<_BatchSortSheet> {
  late _BatchSortKey _selectedKey;
  late bool _ascending;

  @override
  void initState() {
    super.initState();
    _selectedKey = widget.initialKey;
    _ascending = widget.initialAscending;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final labels = {
      _BatchSortKey.batchNumber: l10n.pantryBatchNumberLabel,
      _BatchSortKey.expiry: l10n.expiry,
      _BatchSortKey.quantity: l10n.quantity,
      _BatchSortKey.price: l10n.price,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.pantryBatchesSortBy,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          for (final key in _BatchSortKey.values)
            RadioListTile<_BatchSortKey>(
              value: key,
              groupValue: _selectedKey,
              title: Text(labels[key]!),
              contentPadding: EdgeInsets.zero,
              onChanged: (value) {
                if (value != null) setState(() => _selectedKey = value);
              },
            ),
          const Divider(),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(
                value: true,
                icon: const Icon(Icons.arrow_upward_rounded),
                label: Text(l10n.pantryBatchesSortAscending),
              ),
              ButtonSegment(
                value: false,
                icon: const Icon(Icons.arrow_downward_rounded),
                label: Text(l10n.pantryBatchesSortDescending),
              ),
            ],
            selected: {_ascending},
            onSelectionChanged: (selection) {
              setState(() => _ascending = selection.first);
            },
          ),
          const SizedBox(height: HoomiSpacing.lg),
          FilledButton(
            onPressed: () => Navigator.of(context).pop((
            key: _selectedKey,
            ascending: _ascending,
            )),
            child: Text(l10n.pantryBatchesSortApply),
          ),
        ],
      ),
    );
  }
}

class _AnimatedBatchEntry extends StatelessWidget {
  const _AnimatedBatchEntry({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(index),
      tween: Tween(begin: 0, end: 1),
      duration: Duration(
        milliseconds: 180 + (index.clamp(0, 6).toInt() * 35),
      ),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 10 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

class _EmptyBatchesState extends StatelessWidget {
  const _EmptyBatchesState({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 88,
                height: 88,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.inventory_2_outlined,
                  size: 42,
                  color: colors.inkMuted,
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Text(
                l10n.pantryBatchesEmptyTitle,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.pantryBatchesEmptyBody,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.pantryBatchesEmptyCta),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoResultsState extends StatelessWidget {
  const _NoResultsState({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off_rounded, size: 56, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.pantryBatchesNoResultsTitle,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.pantryBatchesNoResultsBody,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.md),
            OutlinedButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.filter_alt_off_outlined),
              label: Text(l10n.pantryBatchesClearFilters),
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineLoadError extends StatelessWidget {
  const _InlineLoadError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Material(
      color: colors.danger.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Row(
          children: [
            Icon(Icons.error_outline_rounded, color: colors.danger),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: Text(l10n.pantryBatchesError)),
            TextButton(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}

int? _daysUntilExpiry(DateTime? value) {
  if (value == null) return null;
  final today = DateUtils.dateOnly(DateTime.now());
  return DateUtils.dateOnly(value).difference(today).inDays;
}

String _normalizedBatchName(FoodItemBatchOut batch) {
  final value = batch.batchNumber.trim();
  return (value.isEmpty ? batch.id : value).toLowerCase();
}

int _applySortDirection(int comparison, {required bool ascending}) {
  return ascending ? comparison : -comparison;
}

int _compareNullableDates(
    DateTime? a,
    DateTime? b, {
      required bool ascending,
    }) {
  if (a == null && b == null) return 0;
  if (a == null) return 1;
  if (b == null) return -1;
  return _applySortDirection(a.compareTo(b), ascending: ascending);
}

int _compareNullableNumbers(
    num? a,
    num? b, {
      required bool ascending,
    }) {
  if (a == null && b == null) return 0;
  if (a == null) return 1;
  if (b == null) return -1;
  return _applySortDirection(a.compareTo(b), ascending: ascending);
}

Color _semanticForeground(BuildContext context, Color color) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  return Theme.of(context).brightness == Brightness.light
      ? Color.lerp(color, colors.ink, 0.58)!
      : color;
}