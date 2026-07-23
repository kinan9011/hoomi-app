import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/data/items_controller.dart';
import '../../items/models/item_models.dart';
import '../../items/ui/widgets/active_filter_chips.dart';
import '../../items/ui/widgets/bulk_selection_bar.dart';
import '../../items/ui/widgets/items_filter_sheet.dart';
import '../../items/ui/widgets/items_inline_error.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../../items/ui/widgets/items_results_grid.dart';
import '../../items/ui/widgets/items_search_field.dart';
import '../../items/ui/widgets/items_table_view.dart';
import '../data/location_detail_controller.dart';
import '../models/location_models.dart';
import 'widgets/catalog_chips.dart';
import 'widgets/location_bulk_action_sheet.dart';
import 'widgets/location_bulk_progress_dialog.dart';
import 'widgets/location_delete_dialog.dart';
import 'widgets/location_form_sheet.dart';
import 'widgets/location_items_header.dart';
import 'widgets/location_label_dialog.dart';

class LocationDetailScreen extends ConsumerStatefulWidget {
  const LocationDetailScreen({super.key, required this.locationId});

  final String locationId;

  @override
  ConsumerState<LocationDetailScreen> createState() =>
      _LocationDetailScreenState();
}

class _LocationDetailScreenState extends ConsumerState<LocationDetailScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;
  List<String> _filterItemTypes = const <String>[];
  List<String> _filterAssignedModules = const <String>[];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      locationDetailControllerProvider(widget.locationId),
    );
    final controller = ref.read(
      locationDetailControllerProvider(widget.locationId).notifier,
    );
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    ref.listen<String>(
      locationDetailControllerProvider(
        widget.locationId,
      ).select((state) => state.query.search),
      (_, value) {
        if (_searchController.text == value) return;
        _searchController.value = TextEditingValue(
          text: value,
          selection: TextSelection.collapsed(offset: value.length),
        );
      },
    );

    if ((state.status == LocationDetailStatus.initial ||
            state.status == LocationDetailStatus.loading) &&
        state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: AppBar(backgroundColor: colors.bg),
        body: const SafeArea(
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    if (state.status == LocationDetailStatus.notFound) {
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: AppBar(backgroundColor: colors.bg),
        body: SafeArea(
          child: Center(
            child: EmptyStateView(
              icon: Icons.location_off_outlined,
              title: l10n.couldNotLoadLocation,
              action: FilledButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('Go back'),
              ),
            ),
          ),
        ),
      );
    }

    if (state.status == LocationDetailStatus.failure &&
        state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: AppBar(backgroundColor: colors.bg),
        body: SafeArea(
          child: ErrorView(
            message: l10n.couldNotLoadLocation,
            onRetry: controller.reload,
            retryLabel: l10n.itemsRetry,
          ),
        ),
      );
    }

    final location = state.location!;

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
        child: Scaffold(
          backgroundColor: colors.bg,
          appBar: AppBar(
            backgroundColor: colors.bg,
            title: Text(location.name),
            actions: [
              IconButton(
                icon: const Icon(Icons.qr_code_2),
                tooltip: l10n.locationLabelAction,
                onPressed: () => _showLabelDialog(context, location),
              ),
              _LocationActionsMenu(
                locationId: widget.locationId,
                location: location,
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(56),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.md,
                  0,
                  HoomiSpacing.md,
                  HoomiSpacing.sm,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: ItemsSearchField(
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      hintText: l10n.locationSearchHint,
                      filterTooltip: l10n.locationFilterTooltip,
                      sortTooltip: l10n.locationSortTooltip,
                      onChanged: controller.updateSearch,
                      onFilterTap: () => _showFilterSheet(context),
                      onSortSelected: controller.applySort,
                      selectedSort: state.query.sort,
                    ),
                  ),
                ),
              ),
            ),
          ),
          floatingActionButton: AnimatedScale(
            scale: state.isSelectionMode ? 0 : 1,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            child: FloatingActionButton.extended(
              backgroundColor: colors.accent,
              foregroundColor: colors.accentInk,
              icon: const Icon(Icons.add_outlined),
              label: Text(
                'Create item here',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              onPressed: () => context.push(
                Uri(
                  path: Routes.itemsNew_,
                  queryParameters: {'locationId': widget.locationId},
                ).toString(),
              ),
            ),
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final hPad = switch (constraints.breakpoint) {
                  LayoutBreakpoint.compact => HoomiSpacing.md,
                  LayoutBreakpoint.medium => HoomiSpacing.lg,
                  LayoutBreakpoint.expanded => HoomiSpacing.xl,
                };

                return RefreshIndicator(
                  onRefresh: controller.reload,
                  child: CustomScrollView(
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
                              if (state.isRefreshing)
                                const LinearProgressIndicator(),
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
                                    : LocationItemsHeader(
                                        key: const ValueKey('header_bar'),
                                        shownCount: state.items.length,
                                        total: state.total,
                                        viewMode: state.viewMode,
                                        onViewModeChanged:
                                            controller.setViewMode,
                                      ),
                              ),
                              const SizedBox(height: HoomiSpacing.sm),
                              CatalogBadges(
                                itemTypes: location.itemTypes,
                                assignedModules: location.assignedModules,
                              ),
                              const SizedBox(height: HoomiSpacing.sm),
                              CatalogChips(
                                itemTypes: _filterItemTypes,
                                assignedModules: _filterAssignedModules,
                                onItemTypesChanged: (v) {
                                  setState(() => _filterItemTypes = v);
                                  controller.applyFilters(itemTypes: v);
                                },
                                onAssignedModulesChanged: (v) {
                                  setState(() => _filterAssignedModules = v);
                                  controller.applyFilters(assignedModules: v);
                                },
                              ),
                              const SizedBox(height: HoomiSpacing.sm),
                              ActiveFilterChips(
                                query: state.query,
                                // Location is locked to this screen's locationId; chip cannot be removed.
                                onRemoveLocation: (_) {},
                                onRemoveTag: (id) => controller.applyFilters(
                                  tagIds: state.query.tagIds
                                      .where((tagId) => tagId != id)
                                      .toList(growable: false),
                                ),
                                onClearAll: () {
                                  setState(() {
                                    _filterItemTypes = const <String>[];
                                    _filterAssignedModules = const <String>[];
                                  });
                                  controller.clearFilters();
                                },
                                onRemoveCustomFieldFilter: (filter) =>
                                    controller.applyFilters(
                                      customFieldFilters: state
                                          .query
                                          .customFieldFilters
                                          .where((value) => value != filter)
                                          .toList(growable: false),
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
                                  onRetry: controller.reload,
                                ),
                              ],
                              const SizedBox(height: HoomiSpacing.md),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: _buildMainContent(
                                  context,
                                  state,
                                  controller,
                                ),
                              ),
                              const SizedBox(height: HoomiSpacing.md),
                              ItemsPaginationFooter(
                                hasMore: state.hasMore,
                                isLoadingMore: state.isLoadingMore,
                                appendError: null,
                                onLoadMore: controller.loadMore,
                                onRetryLoadMore: controller.loadMore,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(
    BuildContext context,
    LocationDetailState state,
    LocationDetailController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;

    if (state.status == LocationDetailStatus.loading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.items.isEmpty) {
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

    if (state.viewMode == ItemsViewMode.table && !context.isCompact) {
      return ItemsTableView(
        key: const ValueKey('table_view'),
        items: state.items,
        sort: state.query.sort,
        onSort: controller.applySort,
        onRowTap: (id) => context.push(Routes.itemsDetail_(id: id)),
      );
    }

    return ItemsResultsGrid(
      key: const ValueKey('grid_view'),
      items: state.items,
      selectedItemIds: state.selectedItemIds,
      isSelectionMode: state.isSelectionMode,
      onLongPressItem: controller.enterSelection,
      onTapSelectedItem: controller.toggleSelection,
      onOpenItem: (id) => context.push(Routes.itemsDetail_(id: id)),
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(locationDetailControllerProvider(widget.locationId));
    final controller = ref.read(
      locationDetailControllerProvider(widget.locationId).notifier,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => ItemsFilterSheet(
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
            }) => controller.applyFilters(
              tagIds: tagIds,
              includeArchived: includeArchived,
              photoFilter: photoFilter,
              pageSize: pageSize,
              negateTags: negateTags,
              customFieldFilters: customFieldFilters,
              itemTypes: itemTypes,
              assignedModules: assignedModules,
            ),
      ),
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
      builder: (context) {
        final state = ref.read(
          locationDetailControllerProvider(widget.locationId),
        );
        return LocationBulkActionSheet(
          locationId: widget.locationId,
          selectedCount: state.selectedItemIds.length,
        );
      },
    );

    if (!context.mounted) return;
    final state = ref.read(locationDetailControllerProvider(widget.locationId));
    if (state.bulkProgress == null) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => LocationBulkProgressDialog(locationId: widget.locationId),
    );
  }

  Future<void> _showLabelDialog(
    BuildContext context,
    LocationSummary location,
  ) {
    return LocationLabelDialog.show(
      context,
      location: location,
      breadcrumb: _breadcrumb(location),
      itemCount: location.itemCount,
    );
  }

  String _breadcrumb(LocationSummary location) {
    final parent = location.parent;
    if (parent == null) return location.name;
    return '${parent.name} / ${location.name}';
  }
}

class _LocationActionsMenu extends ConsumerWidget {
  const _LocationActionsMenu({
    required this.locationId,
    required this.location,
  });

  final String locationId;
  final LocationSummary location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(
      locationDetailControllerProvider(locationId).notifier,
    );

    return PopupMenuButton<String>(
      onSelected: (value) async {
        switch (value) {
          case 'edit':
            await showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => LocationFormSheet(
                editingLocationId: locationId,
                initialName: location.name,
                initialParentId: location.parent?.id,
                initialItemTypes: location.itemTypes,
                initialAssignedModules: location.assignedModules,
              ),
            );
            if (context.mounted) controller.reload();
          case 'printLabel':
            await LocationLabelDialog.show(
              context,
              location: location,
              breadcrumb: location.name,
              itemCount: location.itemCount,
            );
          case 'delete':
            LocationDeleteDialog.show(
              context,
              locationName: location.name,
              childCount: location.children.length,
              itemCount: location.itemCount,
              onConfirm: () => controller.deleteLocation(context),
            );
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit_outlined, size: 18, color: colors.ink),
              const SizedBox(width: HoomiSpacing.sm),
              const Text('Edit location'),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'printLabel',
          child: Row(
            children: [
              Icon(Icons.qr_code_2, size: 18, color: colors.ink),
              const SizedBox(width: HoomiSpacing.sm),
              Text(l10n.locationLabelAction),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete_outline, size: 18, color: colors.danger),
              const SizedBox(width: HoomiSpacing.sm),
              Text('Delete location', style: TextStyle(color: colors.danger)),
            ],
          ),
        ),
      ],
    );
  }
}
