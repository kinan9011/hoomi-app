import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/supplies_batches_controller.dart';
import '../models/supplies_models.dart';
import 'widgets/supplies_formatters.dart';
import 'widgets/supplies_one_ui.dart';

enum _BatchViewMode { list, grid, table }

enum _BatchFilter { all, priced, unpriced, withLot, withManufacturer }

enum _BatchSortKey { batchNumber, quantity, price, manufacturer }

enum _BatchAction { edit, delete }

class SuppliesBatchesScreen extends ConsumerStatefulWidget {
  const SuppliesBatchesScreen({
    super.key,
    required this.itemId,
    this.showAppBar = true,
  });

  final String itemId;
  final bool showAppBar;

  @override
  ConsumerState<SuppliesBatchesScreen> createState() =>
      _SuppliesBatchesScreenState();
}

class _SuppliesBatchesScreenState extends ConsumerState<SuppliesBatchesScreen> {
  final TextEditingController _searchController = TextEditingController();

  _BatchViewMode _viewMode = _BatchViewMode.list;
  _BatchFilter _filter = _BatchFilter.all;
  _BatchSortKey _sortKey = _BatchSortKey.batchNumber;
  bool _ascending = true;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(suppliesBatchesControllerProvider(widget.itemId));
    final controller = ref.read(
      suppliesBatchesControllerProvider(widget.itemId).notifier,
    );
    final isWide = MediaQuery.sizeOf(context).width >= 760;

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              leading: const BackButton(),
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
            )
          : null,
      body: SafeArea(
        top: !widget.showAppBar,
        child: _buildBody(context, state, controller),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    SuppliesBatchesState state,
    SuppliesBatchesController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;

    if (state.status == SuppliesBatchesStatus.loading &&
        state.batches.isEmpty) {
      return LoadingView(
        message: l10n.pantryBatchesLoading,
        semanticsLabel: l10n.pantryBatchesLoading,
      );
    }

    if (state.status == SuppliesBatchesStatus.failure &&
        state.batches.isEmpty) {
      return ErrorView(
        message: l10n.pantryBatchesError,
        retryLabel: l10n.retry,
        onRetry: controller.load,
      );
    }

    if (state.status == SuppliesBatchesStatus.empty || state.batches.isEmpty) {
      return _EmptyBatchesState(
        onAdd: () => _openAddSheet(context, controller),
      );
    }

    final filteredBatches = _filterAndSort(state.batches);

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: CustomScrollView(
        key: PageStorageKey<String>('supply-batches-${widget.itemId}'),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (state.status == SuppliesBatchesStatus.loading)
            const SliverToBoxAdapter(
              child: LinearProgressIndicator(minHeight: 2),
            ),
          SliverToBoxAdapter(
            child: _ResponsiveContent(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  0,
                  SuppliesOneUi.sectionSpacing,
                  0,
                  0,
                ),
                child: _BatchSummary(
                  batches: state.batches,
                  onFilterSelected: (filter) {
                    setState(() => _filter = filter);
                  },
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _ResponsiveContent(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  0,
                  SuppliesOneUi.sectionSpacing,
                  0,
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
          if (state.status == SuppliesBatchesStatus.failure)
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
            ..._buildResultsSlivers(context, filteredBatches, controller),
          const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl)),
        ],
      ),
    );
  }

  Widget _buildToolbar(
    BuildContext context, {
    required int totalCount,
    required int shownCount,
    required SuppliesBatchesController controller,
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
            FilledButton.tonalIcon(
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
            _FilterBar(
              selected: _filter,
              onSelected: (filter) => setState(() => _filter = filter),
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
                  FilledButton.tonalIcon(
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
    List<SupplyItemBatchOut> batches,
    SuppliesBatchesController controller,
  ) {
    final effectiveViewMode =
        SuppliesOneUi.isLargeText(context) && _viewMode == _BatchViewMode.grid
        ? _BatchViewMode.list
        : _viewMode;
    final horizontalPadding = SuppliesOneUi.horizontalInset(
      context,
      maxWidth: 1440,
    );

    switch (effectiveViewMode) {
      case _BatchViewMode.list:
        return [
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(
              horizontalPadding,
              SuppliesOneUi.sectionSpacing,
              horizontalPadding,
              0,
            ),
            sliver: SliverList.separated(
              itemCount: batches.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (context, index) {
                final batch = batches[index];
                return _BatchCard(
                  batch: batch,
                  compact: true,
                  onTap: () => _openEditSheet(context, controller, batch),
                  onEdit: () => _openEditSheet(context, controller, batch),
                  onDelete: () => _confirmDelete(context, controller, batch),
                );
              },
            ),
          ),
        ];
      case _BatchViewMode.grid:
        return [
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(
              horizontalPadding,
              SuppliesOneUi.sectionSpacing,
              horizontalPadding,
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
                return _BatchCard(
                  batch: batch,
                  compact: false,
                  onTap: () => _openEditSheet(context, controller, batch),
                  onEdit: () => _openEditSheet(context, controller, batch),
                  onDelete: () => _confirmDelete(context, controller, batch),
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
                  0,
                  SuppliesOneUi.sectionSpacing,
                  0,
                  0,
                ),
                child: _BatchTable(
                  batches: batches,
                  onOpen: (batch) => _openEditSheet(context, controller, batch),
                  onEdit: (batch) => _openEditSheet(context, controller, batch),
                  onDelete: (batch) =>
                      _confirmDelete(context, controller, batch),
                ),
              ),
            ),
          ),
        ];
    }
  }

  List<SupplyItemBatchOut> _filterAndSort(List<SupplyItemBatchOut> source) {
    final query = _searchController.text.trim().toLowerCase();
    final filtered = source
        .where((batch) {
          final matchesQuery =
              query.isEmpty ||
              batch.batchNumber.toLowerCase().contains(query) ||
              batch.lotNumber.toLowerCase().contains(query) ||
              batch.manufacturer.toLowerCase().contains(query) ||
              batch.notes.toLowerCase().contains(query);
          if (!matchesQuery) return false;

          return switch (_filter) {
            _BatchFilter.all => true,
            _BatchFilter.priced => batch.price != null,
            _BatchFilter.unpriced => batch.price == null,
            _BatchFilter.withLot => batch.lotNumber.trim().isNotEmpty,
            _BatchFilter.withManufacturer =>
              batch.manufacturer.trim().isNotEmpty,
          };
        })
        .toList(growable: false);

    final sorted = filtered.toList(growable: true)
      ..sort((first, second) {
        final comparison = switch (_sortKey) {
          _BatchSortKey.batchNumber => _normalizedBatchName(
            first,
          ).compareTo(_normalizedBatchName(second)),
          _BatchSortKey.quantity => first.quantity.compareTo(second.quantity),
          _BatchSortKey.price => _compareNullableNumbers(
            first.price,
            second.price,
          ),
          _BatchSortKey.manufacturer =>
            first.manufacturer.toLowerCase().compareTo(
              second.manufacturer.toLowerCase(),
            ),
        };
        if (comparison != 0) return _ascending ? comparison : -comparison;
        return first.id.compareTo(second.id);
      });
    return sorted;
  }

  bool get _hasActiveFilters =>
      _searchController.text.isNotEmpty || _filter != _BatchFilter.all;

  void _clearFilters() {
    _searchController.clear();
    setState(() => _filter = _BatchFilter.all);
  }

  Future<void> _openSortSheet(BuildContext context) async {
    final result =
        await showModalBottomSheet<({_BatchSortKey key, bool ascending})>(
          context: context,
          showDragHandle: true,
          useSafeArea: true,
          constraints: const BoxConstraints(maxWidth: 620),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(SuppliesOneUi.focusBlockRadius),
            ),
          ),
          builder: (_) => _BatchSortSheet(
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
    SuppliesBatchesController controller,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SuppliesOneUi.focusBlockRadius),
        ),
      ),
      builder: (sheetContext) => PantryBatchFormSheet(
        mode: PantryBatchFormMode.addBatch,
        kind: PantryBatchKind.supplies,
        onBatchSubmit: (food, supplies) async {
          if (supplies == null) return;
          await controller.addBatch(supplies);
          if (!sheetContext.mounted) return;
          Navigator.of(sheetContext).pop();
        },
        onRestockSubmit: null,
      ),
    );
  }

  void _openEditSheet(
    BuildContext context,
    SuppliesBatchesController controller,
    SupplyItemBatchOut batch,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SuppliesOneUi.focusBlockRadius),
        ),
      ),
      builder: (sheetContext) => PantryBatchFormSheet(
        mode: PantryBatchFormMode.editBatch,
        kind: PantryBatchKind.supplies,
        initialBatch: batch,
        onBatchSubmit: (food, supplies) async {
          if (supplies == null) return;
          await controller.updateBatch(
            batch.id,
            SupplyItemBatchUpdate(
              quantity: supplies.quantity,
              price: supplies.price,
              batchNumber: supplies.batchNumber,
              lotNumber: supplies.lotNumber,
              manufacturer: supplies.manufacturer,
              purchaseDate: supplies.purchaseDate,
              notes: supplies.notes,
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
    SuppliesBatchesController controller,
    SupplyItemBatchOut batch,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SuppliesOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline_rounded,
        title: l10n.pantryBatchDeleteTitle,
        description: l10n.pantryBatchDeleteDescription,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.cancel,
        onConfirm: () => controller.deleteBatch(batch.id),
      ),
    );
  }
}

class _ResponsiveContent extends StatelessWidget {
  const _ResponsiveContent({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SuppliesOneUiResponsiveContent(maxWidth: 1440, child: child);
  }
}

class _BatchSummary extends StatelessWidget {
  const _BatchSummary({required this.batches, required this.onFilterSelected});

  final List<SupplyItemBatchOut> batches;
  final ValueChanged<_BatchFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final priced = batches.where((batch) => batch.price != null).length;
    final withLot = batches
        .where((batch) => batch.lotNumber.trim().isNotEmpty)
        .length;
    final withManufacturer = batches
        .where((batch) => batch.manufacturer.trim().isNotEmpty)
        .length;
    final entries = [
      (
        label: l10n.pantrySuppliesBatchesSummaryTotal,
        value: batches.length,
        icon: Icons.inventory_2_outlined,
        filter: _BatchFilter.all,
      ),
      (
        label: l10n.pantrySuppliesBatchesSummaryPriced,
        value: priced,
        icon: Icons.payments_outlined,
        filter: _BatchFilter.priced,
      ),
      (
        label: l10n.pantrySuppliesBatchesSummaryWithLot,
        value: withLot,
        icon: Icons.confirmation_number_outlined,
        filter: _BatchFilter.withLot,
      ),
      (
        label: l10n.pantrySuppliesBatchesSummaryWithManufacturer,
        value: withManufacturer,
        icon: Icons.factory_outlined,
        filter: _BatchFilter.withManufacturer,
      ),
    ];

    return SuppliesOneUiFocusBlock(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 860
              ? 4
              : constraints.maxWidth >= 420
              ? 2
              : 1;
          final width =
              (constraints.maxWidth -
                  (columns - 1) * SuppliesOneUi.internalPadding) /
              columns;
          return Wrap(
            spacing: SuppliesOneUi.internalPadding,
            runSpacing: SuppliesOneUi.internalPadding,
            children: [
              for (final entry in entries)
                SizedBox(
                  width: width,
                  child: _SummaryMetric(
                    label: entry.label,
                    value: entry.value,
                    icon: entry.icon,
                    onTap: () => onFilterSelected(entry.filter),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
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
    final colorScheme = theme.colorScheme;
    final formatted = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    ).format(value);

    return Semantics(
      button: true,
      label: '$label, $formatted',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(
          SuppliesOneUi.compactThumbnailRadius,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: SuppliesOneUi.minimumTouchTarget,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(
                      SuppliesOneUi.compactThumbnailRadius,
                    ),
                  ),
                  child: Icon(icon, color: colorScheme.onPrimaryContainer),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        formatted,
                        style: SuppliesOneUi.title(
                          context,
                        )?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: SuppliesOneUi.subList(
                          context,
                        )?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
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

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.selected, required this.onSelected});

  final _BatchFilter selected;
  final ValueChanged<_BatchFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entries = [
      (_BatchFilter.all, l10n.pantrySuppliesBatchesFilterAll),
      (_BatchFilter.priced, l10n.pantrySuppliesBatchesFilterPriced),
      (_BatchFilter.unpriced, l10n.pantrySuppliesBatchesFilterUnpriced),
      (_BatchFilter.withLot, l10n.pantrySuppliesBatchesFilterWithLot),
      (
        _BatchFilter.withManufacturer,
        l10n.pantrySuppliesBatchesFilterWithManufacturer,
      ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var index = 0; index < entries.length; index++) ...[
            if (index > 0) const SizedBox(width: 8),
            FilterChip(
              label: Text(entries[index].$2),
              selected: selected == entries[index].$1,
              onSelected: (_) => onSelected(entries[index].$1),
            ),
          ],
        ],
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

  final SupplyItemBatchOut batch;
  final bool compact;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final name = batch.batchNumber.trim().isEmpty
        ? l10n.pantrySuppliesBatchUnnamed
        : batch.batchNumber.trim();
    final quantity = NumberFormat.decimalPattern(locale).format(batch.quantity);
    final radius = compact
        ? SuppliesOneUi.focusBlockRadius
        : SuppliesOneUi.mediumGridRadius;

    return Semantics(
      container: true,
      button: true,
      label: l10n.pantrySuppliesBatchSemantics(name, quantity),
      child: Material(
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(SuppliesOneUi.internalPadding),
            child: compact
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _BatchLeadingIcon(),
                      const SizedBox(width: 16),
                      Expanded(child: _BatchDetails(batch: batch)),
                      const SizedBox(width: 8),
                      _BatchActions(onEdit: onEdit, onDelete: onDelete),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _BatchLeadingIcon(),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: SuppliesOneUi.mainList(
                                    context,
                                  )?.copyWith(fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.pantryBatchesQuantityValue(quantity),
                                  style: SuppliesOneUi.subList(context)
                                      ?.copyWith(
                                        color:
                                            theme.colorScheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          _BatchActions(onEdit: onEdit, onDelete: onDelete),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: _BatchDetails(batch: batch, showTitle: false),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _BatchLeadingIcon extends StatelessWidget {
  const _BatchLeadingIcon();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(
          SuppliesOneUi.compactThumbnailRadius,
        ),
      ),
      child: Icon(
        Icons.inventory_2_outlined,
        color: theme.colorScheme.onPrimaryContainer,
      ),
    );
  }
}

class _BatchDetails extends StatelessWidget {
  const _BatchDetails({required this.batch, this.showTitle = true});

  final SupplyItemBatchOut batch;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final name = batch.batchNumber.trim().isEmpty
        ? l10n.pantrySuppliesBatchUnnamed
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
            style: SuppliesOneUi.mainList(
              context,
            )?.copyWith(fontWeight: FontWeight.w500),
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
            ),
            if (batch.price != null)
              _MetaChip(
                icon: Icons.payments_outlined,
                label: formatSupplyPrice(
                  context,
                  batch.price,
                  unavailable: l10n.foodAuditNotAvailable,
                ),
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
            break;
          case _BatchAction.delete:
            onDelete();
            break;
        }
      },
      itemBuilder: (_) => [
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
              style: TextStyle(color: colors.danger),
            ),
          ),
        ),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        border: Border.all(color: colors.hairlineSoft),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colors.inkSoft),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: SuppliesOneUi.subList(
                context,
              )?.copyWith(color: colors.inkSoft, fontWeight: FontWeight.w500),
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

  final List<SupplyItemBatchOut> batches;
  final ValueChanged<SupplyItemBatchOut> onOpen;
  final ValueChanged<SupplyItemBatchOut> onEdit;
  final ValueChanged<SupplyItemBatchOut> onDelete;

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
        borderRadius: BorderRadius.circular(SuppliesOneUi.mediumGridRadius),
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
            DataColumn(label: Text(l10n.price), numeric: true),
            DataColumn(label: Text(l10n.pantryBatchLotLabel)),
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
                            ? l10n.pantrySuppliesBatchUnnamed
                            : batch.batchNumber.trim(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      NumberFormat.decimalPattern(
                        locale,
                      ).format(batch.quantity),
                    ),
                  ),
                  DataCell(
                    Text(
                      formatSupplyPrice(
                        context,
                        batch.price,
                        unavailable: l10n.foodAuditNotAvailable,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      batch.lotNumber.isEmpty
                          ? l10n.foodAuditNotAvailable
                          : batch.lotNumber,
                    ),
                  ),
                  DataCell(
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 220),
                      child: Text(
                        batch.manufacturer.isEmpty
                            ? l10n.foodAuditNotAvailable
                            : batch.manufacturer,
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
                          color: colors.danger,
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
      _BatchSortKey.quantity: l10n.quantity,
      _BatchSortKey.price: l10n.price,
      _BatchSortKey.manufacturer: l10n.pantryBatchManufacturerLabel,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        SuppliesOneUi.minimumSideMargin,
        0,
        SuppliesOneUi.minimumSideMargin,
        SuppliesOneUi.sectionSpacing,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.pantryBatchesSortBy,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Roboto',
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          RadioGroup<_BatchSortKey>(
            groupValue: _selectedKey,
            onChanged: (value) => setState(() => _selectedKey = value!),
            child: Column(
              children: [
                for (final key in _BatchSortKey.values)
                  RadioListTile<_BatchSortKey>(
                    value: key,
                    title: Text(labels[key]!),
                    contentPadding: EdgeInsets.zero,
                  ),
              ],
            ),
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
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.cancel),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () => Navigator.of(
                  context,
                ).pop((key: _selectedKey, ascending: _ascending)),
                child: Text(l10n.pantryBatchesSortApply),
              ),
            ],
          ),
        ],
      ),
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
                l10n.pantrySuppliesBatchesEmptyTitle,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.pantrySuppliesBatchesEmptyBody,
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
            FilledButton.tonalIcon(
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
            FilledButton.tonal(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}

String _normalizedBatchName(SupplyItemBatchOut batch) {
  final value = batch.batchNumber.trim();
  return (value.isEmpty ? batch.id : value).toLowerCase();
}

int _compareNullableNumbers(num? first, num? second) {
  if (first == null && second == null) return 0;
  if (first == null) return 1;
  if (second == null) return -1;
  return first.compareTo(second);
}
