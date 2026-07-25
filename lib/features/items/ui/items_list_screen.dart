import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../data/items_controller.dart';
import '../models/item_models.dart';
import 'widgets/active_filter_chips.dart';
import 'widgets/bulk_action_sheet.dart';
import 'widgets/bulk_selection_bar.dart';
import 'widgets/items_filter_sheet.dart';
import 'widgets/items_inline_error.dart';
import 'widgets/items_pagination_footer.dart';
import 'widgets/items_results_grid.dart';
import 'widgets/items_search_field.dart';
import 'widgets/items_search_tips_sheet.dart';
import 'widgets/items_table_view.dart';
import 'conflict_review_sheet.dart';
import '../../shell/widgets/quick_create_fab.dart';

enum _AppBarAction { importCsv, exportCsv }

class ItemsListScreen extends ConsumerStatefulWidget {
  const ItemsListScreen({super.key});

  @override
  ConsumerState<ItemsListScreen> createState() => _ItemsListScreenState();
}

class _ItemsListScreenState extends ConsumerState<ItemsListScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;
  String? _lastHandledStaleFilterKey;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(_onSearchFocusChanged);
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  /// Sets up listeners for side-effects (snackbars, state syncing) outside of the build phase.
  void _setupListeners(BuildContext context, AppLocalizations l10n) {
    // 1. Sync Search Controller with State efficiently
    ref.listen<String>(
      itemsControllerProvider.select((state) => state.query.search),
      (previous, currentSearch) {
        if (_searchController.text != currentSearch) {
          _searchController.value = TextEditingValue(
            text: currentSearch,
            selection: TextSelection.collapsed(offset: currentSearch.length),
          );
        }
      },
    );

    // 2. Handle Stale Filters Side-Effects
    ref.listen<TaxonomyState>(taxonomyControllerProvider, (previous, current) {
      final query = ref.read(itemsControllerProvider).query;
      final staleIds = current.lastStaleIds;

      final hasRelevantStaleIds =
          staleIds.locationIds.any(query.locationIds.contains) ||
          staleIds.tagIds.any(query.tagIds.contains);

      if (current.mutationNote?.type !=
              TaxonomyMutationNoteType.staleFiltersPruned ||
          !hasRelevantStaleIds) {
        return;
      }

      final staleKey = [
        ...staleIds.locationIds,
        '|',
        ...staleIds.tagIds,
      ].join(',');
      if (_lastHandledStaleFilterKey == staleKey) return;

      _lastHandledStaleFilterKey = staleKey;

      // Apply new filters removing the stale ones
      ref
          .read(itemsControllerProvider.notifier)
          .applyFilters(
            locationIds: query.locationIds
                .where((id) => !staleIds.locationIds.contains(id))
                .toList(growable: false),
            tagIds: query.tagIds
                .where((id) => !staleIds.tagIds.contains(id))
                .toList(growable: false),
          );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.itemsTaxonomyFiltersUpdated)));
      ref.read(taxonomyControllerProvider.notifier).clearMutationNote();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(itemsControllerProvider);
    final controller = ref.read(itemsControllerProvider.notifier);

    // Attach side-effect listeners
    _setupListeners(context, l10n);

    // Early Returns with AnimatedSwitchers for smooth full-page transitions
    if (state.status == ItemsStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.itemsLoading,
            semanticsLabel: l10n.itemsLoading,
          ),
        ),
      );
    }

    if (state.status == ItemsStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.itemsError,
            retryLabel: l10n.itemsRetry,
            onRetry: controller.retry,
          ),
        ),
      );
    }

    return CallbackShortcuts(
      bindings: {
        SingleActivator(
          LogicalKeyboardKey.keyF,
          meta: Platform.isMacOS,
          control: !Platform.isMacOS,
        ): () =>
            _searchFocusNode.requestFocus(),
      },
      child: Focus(
        autofocus: true,
        child: GestureDetector(
          onTap: () {
            if (_searchFocusNode.hasFocus) {
              _searchFocusNode.unfocus();
            }
          },
          child: Scaffold(
            // Smoothly hide FAB when in Selection Mode to avoid UI clutter
            floatingActionButton: AnimatedScale(
              scale: state.isSelectionMode ? 0.0 : 1.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              child: const QuickCreateFab(),
            ),
            body: SafeArea(
              child: RefreshIndicator(
                onRefresh: controller.refresh,
                semanticsLabel: l10n.itemsRefreshing,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final breakpoint = constraints.breakpoint;
                    final hPad = switch (breakpoint) {
                      LayoutBreakpoint.compact => HoomiSpacing.md,
                      LayoutBreakpoint.medium => HoomiSpacing.lg,
                      LayoutBreakpoint.expanded => HoomiSpacing.xl,
                    };

                    return CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            hPad,
                            HoomiSpacing.sm,
                            hPad,
                            HoomiSpacing.xl,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: ItemsSearchField(
                                        controller: _searchController,
                                        focusNode: _searchFocusNode,
                                        isExpanded: _searchFocusNode.hasFocus,
                                        hintText: l10n.itemsSearchHint,
                                        filterTooltip: l10n.itemsFilterTooltip,
                                        sortTooltip: l10n.itemsSortTooltip,
                                        onChanged: controller.updateSearch,
                                        onFilterTap: () =>
                                            _showFilterSheet(context),
                                        onSortSelected: controller.applySort,
                                        selectedSort: state.query.sort,
                                        onInfoTap: () =>
                                            _showSearchTipsSheet(context),
                                        onSubmitted: _onSearchSubmitted,
                                      ),
                                    ),
                                    AnimatedSize(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      curve: Curves.easeOutCubic,
                                      child: _searchFocusNode.hasFocus
                                          ? const SizedBox(width: 0)
                                          : SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const SizedBox(
                                                    width: HoomiSpacing.xs,
                                                  ),
                                                  PopupMenuButton<
                                                    _AppBarAction
                                                  >(
                                                    icon: const Icon(
                                                      Icons.more_vert,
                                                    ),
                                                    onSelected: (action) {
                                                      switch (action) {
                                                        case _AppBarAction
                                                            .importCsv:
                                                          _onImportCsv(context);
                                                        case _AppBarAction
                                                            .exportCsv:
                                                          _onExportCsv(context);
                                                      }
                                                    },
                                                    itemBuilder: (_) => [
                                                      PopupMenuItem(
                                                        value: _AppBarAction
                                                            .importCsv,
                                                        child: Text(
                                                          l10n.itemsImportCsv,
                                                        ),
                                                      ),
                                                      PopupMenuItem(
                                                        value: _AppBarAction
                                                            .exportCsv,
                                                        child: Text(
                                                          l10n.itemsExportCsv,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: HoomiSpacing.md),
                                if (state.isRefreshing)
                                  const LinearProgressIndicator(),

                                // Header or Bulk Selection Bar with smooth transition
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  child: state.isSelectionMode
                                      ? BulkSelectionBar(
                                          key: const ValueKey('bulk_bar'),
                                          selectedCount:
                                              state.selectedItemIds.length,
                                          onClearSelection:
                                              controller.clearSelection,
                                          onChooseAction: () =>
                                              _showBulkActionSheet(context),
                                        )
                                      : _ItemsHeader(
                                          key: const ValueKey('header_bar'),
                                          resultCountLabel: l10n
                                              .itemsShownCount(
                                                state.shownCount,
                                                state.total,
                                              ),
                                          viewMode: state.viewMode,
                                          onViewModeChanged:
                                              controller.setViewMode,
                                        ),
                                ),
                                const SizedBox(height: HoomiSpacing.sm),

                                ActiveFilterChips(
                                  query: state.query,
                                  onRemoveLocation: (value) =>
                                      controller.applyFilters(
                                        locationIds: state.query.locationIds
                                            .where((item) => item != value)
                                            .toList(),
                                      ),
                                  onRemoveTag: (value) =>
                                      controller.applyFilters(
                                        tagIds: state.query.tagIds
                                            .where((item) => item != value)
                                            .toList(),
                                      ),
                                  onClearAll: controller.clearFilters,
                                  onRemoveCustomFieldFilter: (filter) =>
                                      controller.applyFilters(
                                        customFieldFilters: state
                                            .query
                                            .customFieldFilters
                                            .where((f) => f != filter)
                                            .toList(),
                                      ),
                                  onToggleNegateTags: () =>
                                      controller.applyFilters(
                                        negateTags: !state.query.negateTags,
                                      ),
                                ),

                                if (state.error != null &&
                                    state.items.isNotEmpty) ...[
                                  const SizedBox(height: HoomiSpacing.md),
                                  ItemsInlineError(
                                    message: l10n.itemsQueryError,
                                    retryLabel: l10n.itemsRetry,
                                    onRetry: controller.retry,
                                  ),
                                ],
                                const SizedBox(height: HoomiSpacing.md),

                                // CONFLICT-04: tappable banner above the
                                // items list when at least one conflict
                                // is unreviewed. Hidden when count is 0.
                                const UnreviewedConflictBanner(),

                                // Main Content Area with AnimatedSwitcher for UX polish
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  layoutBuilder:
                                      (currentChild, previousChildren) => Stack(
                                        alignment: Alignment.topCenter,
                                        children: <Widget>[
                                          ...previousChildren,
                                          if (currentChild != null)
                                            currentChild,
                                        ],
                                      ),
                                  child: _buildMainContent(
                                    state,
                                    l10n,
                                    controller,
                                  ),
                                ),

                                const SizedBox(height: HoomiSpacing.md),
                                ItemsPaginationFooter(
                                  hasMore: state.hasMore,
                                  isLoadingMore: state.isLoadingMore,
                                  appendError: state.appendError,
                                  onLoadMore: controller.loadMore,
                                  onRetryLoadMore: controller.retryLoadMore,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(
    ItemsState state,
    AppLocalizations l10n,
    ItemsController controller,
  ) {
    if (state.status == ItemsStatus.empty) {
      return EmptyStateView(
        key: const ValueKey('empty_state'),
        icon: Icons.inventory_2_outlined,
        title: state.hasActiveQuery
            ? l10n.itemsNoResultsTitle
            : l10n.itemsEmptyTitle,
        subtitle: state.hasActiveQuery
            ? l10n.itemsNoResultsBody
            : l10n.itemsEmptyBody,
      );
    }

    if (state.viewMode == ItemsViewMode.table) {
      return ItemsTableView(
        key: const ValueKey('table_view'),
        items: state.items,
        sort: state.query.sort,
        onSort: controller.applySort,
        onRowTap: (itemId) => context.go(Routes.itemsDetail_(id: itemId)),
      );
    }

    return ItemsResultsGrid(
      key: const ValueKey('grid_view'),
      items: state.items,
      selectedItemIds: state.selectedItemIds,
      isSelectionMode: state.isSelectionMode,
      onLongPressItem: controller.enterSelection,
      onTapSelectedItem: controller.toggleSelection,
      onOpenItem: (itemId) => context.go(Routes.itemsDetail_(id: itemId)),
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(itemsControllerProvider);
    final controller = ref.read(itemsControllerProvider.notifier);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) {
        return ItemsFilterSheet(
          initialQuery: state.query,
          onApply:
              ({
                required List<String> locationIds,
                required List<String> tagIds,
                required bool includeArchived,
                required PhotoFilter photoFilter,
                required int pageSize,
                required bool negateTags,
                required List<String> customFieldFilters,
                required List<String> itemTypes,
                required List<String> assignedModules,
              }) async {
                await controller.applyFilters(
                  locationIds: locationIds,
                  tagIds: tagIds,
                  includeArchived: includeArchived,
                  photoFilter: photoFilter,
                  pageSize: pageSize,
                  negateTags: negateTags,
                  customFieldFilters: customFieldFilters,
                  itemTypes: itemTypes,
                  assignedModules: assignedModules,
                );
              },
        );
      },
    );
  }

  Future<void> _showBulkActionSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) =>
          BulkActionSheet(onExport: () => _onExportSelected(context)),
    );
  }

  Future<void> _showSearchTipsSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => const ItemsSearchTipsSheet(),
    );
  }

  Future<void> _onSearchSubmitted(String value) async {
    if (!value.startsWith('#')) return;
    if (!mounted) return;

    final assetId = value.substring(1).trim();
    if (assetId.isEmpty) return;

    final l10n = AppLocalizations.of(context)!;
    final item = await ref
        .read(itemsControllerProvider.notifier)
        .lookupByAssetId(assetId);

    if (!mounted) return;

    if (item != null) {
      context.go(Routes.itemsDetail_(id: item.id));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.itemsAssetIdNotFound(assetId))),
      );
    }
  }

  Future<void> _onImportCsv(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );

    if (result == null ||
        result.files.isEmpty ||
        result.files.single.path == null) {
      return;
    }

    const int maxCsvBytes = 5 * 1024 * 1024; // 5 MB
    if (result.files.single.size > maxCsvBytes) {
      if (!mounted) return;
      final l10nErr = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10nErr.fileTooLargeCsv)));
      return;
    }

    final file = File(result.files.single.path!);
    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: HoomiSpacing.md),
            Text(l10n.itemsImporting),
          ],
        ),
      ),
    );

    try {
      final count = await ref
          .read(itemsControllerProvider.notifier)
          .importItems(file);
      if (!mounted) return;

      Navigator.of(context).pop(); // dismiss dialog
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.itemsImportSuccess(count))));
      ref.read(itemsControllerProvider.notifier).refresh();
    } catch (e) {
      printLog('[ItemsListScreen] _onImportCsv: $e');
      if (!mounted) return;

      Navigator.of(context).pop(); // dismiss dialog
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.itemsImportError)));
    }
  }

  Future<void> _onExportSelected(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    File? exportFile;
    try {
      final bytes = await ref
          .read(itemsControllerProvider.notifier)
          .exportSelected();
      if (!mounted) return;

      final dir = await getTemporaryDirectory();
      exportFile = File('${dir.path}/hoomi-selected-export.csv');
      await exportFile.writeAsBytes(bytes, flush: true);
      await Share.shareXFiles([XFile(exportFile.path)]);
    } catch (e) {
      printLog('[ItemsListScreen] _onExportSelected: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.itemsExportError)));
    } finally {
      try {
        await exportFile?.delete();
      } catch (e) {
        printLog('[ItemsListScreen] _onExportSelected cleanup: $e');
      }
    }
  }

  Future<void> _onExportCsv(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    File? exportFile;
    try {
      final bytes = await ref
          .read(itemsControllerProvider.notifier)
          .exportItems();
      if (!mounted) return;

      final dir = await getTemporaryDirectory();
      exportFile = File('${dir.path}/hoomi-export.csv');
      await exportFile.writeAsBytes(bytes, flush: true);
      await Share.shareXFiles([XFile(exportFile.path)]);
    } catch (e) {
      printLog('[ItemsListScreen] _onExportCsv: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.itemsExportError)));
    } finally {
      try {
        await exportFile?.delete();
      } catch (e) {
        printLog('[ItemsListScreen] _onExportCsv cleanup: $e');
      }
    }
  }
}

class _ItemsHeader extends StatelessWidget {
  const _ItemsHeader({
    super.key,
    required this.resultCountLabel,
    required this.viewMode,
    required this.onViewModeChanged,
  });

  final String resultCountLabel;
  final ItemsViewMode viewMode;
  final ValueChanged<ItemsViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            resultCountLabel,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.grid_view),
          color: viewMode == ItemsViewMode.grid
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurfaceVariant,
          tooltip: AppLocalizations.of(context)!.itemsViewToggleGrid,
          onPressed: () => onViewModeChanged(ItemsViewMode.grid),
        ),
        IconButton(
          icon: const Icon(Icons.table_rows),
          color: viewMode == ItemsViewMode.table
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurfaceVariant,
          tooltip: AppLocalizations.of(context)!.itemsViewToggleTable,
          onPressed: () => onViewModeChanged(ItemsViewMode.table),
        ),
      ],
    );
  }
}
