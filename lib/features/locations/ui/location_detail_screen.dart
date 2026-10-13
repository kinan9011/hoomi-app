import 'package:flutter/foundation.dart';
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
import '../../../core/widgets/loading_view.dart';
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
import 'widgets/location_permissions.dart';

/// Content never stretches wider than this on desktop.
const double _kMaxContentWidth = 1200;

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
  bool _progressDialogOpen = false;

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

  LocationDetailController get _controller =>
      ref.read(locationDetailControllerProvider(widget.locationId).notifier);

  /// Leaves the detail screen, falling back to the locations root when it
  /// was opened directly (deep link / QR label) with nothing to pop.
  void _leave(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.locations_);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = locationDetailControllerProvider(widget.locationId);
    final state = ref.watch(provider);
    final controller = _controller;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    ref.listen<String>(provider.select((state) => state.query.search), (
      _,
      value,
    ) {
      if (_searchController.text == value) return;
      _searchController.value = TextEditingValue(
        text: value,
        selection: TextSelection.collapsed(offset: value.length),
      );
    });

    // Per-item bulk runs (delete / duplicate / maintenance) report progress
    // through `bulkProgress`; show the modal while it is set. The dialog
    // closes itself when the run ends.
    ref.listen<bool>(provider.select((s) => s.bulkProgress != null), (
      previous,
      running,
    ) {
      if (!running || previous == true || _progressDialogOpen) return;
      _progressDialogOpen = true;
      LocationBulkProgressDialog.show(
        context,
        locationId: widget.locationId,
      ).whenComplete(() => _progressDialogOpen = false);
    });

    if ((state.status == LocationDetailStatus.initial ||
            state.status == LocationDetailStatus.loading) &&
        state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: AppBar(backgroundColor: colors.bg),
        body: const SafeArea(child: LoadingView()),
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
                onPressed: () => _leave(context),
                child: Text(l10n.locationsUiBackToLocations),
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
    final canCreateItems = canLocationAction(ref, LocationPerms.itemsCreate);
    final media = MediaQuery.of(context);
    // An extended FAB with a long translated label overflows on narrow
    // phones / large text; fall back to the icon FAB with a tooltip there.
    final extendedFab =
        media.size.width >= 400 && media.textScaler.scale(14) <= 14 * 1.3;
    final isMac = defaultTargetPlatform == TargetPlatform.macOS;

    return CallbackShortcuts(
      bindings: {
        SingleActivator(
          LogicalKeyboardKey.keyF,
          meta: isMac,
          control: !isMac,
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
                onPrintLabel: () => _showLabelDialog(context, location),
                onDeleted: () => _leave(context),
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
          floatingActionButton: !canCreateItems
              ? null
              : AnimatedScale(
                  scale: state.isSelectionMode ? 0 : 1,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  child: FloatingActionButton.extended(
                    heroTag: null,
                    isExtended: extendedFab,
                    tooltip: l10n.locationsUiAddItemHere,
                    backgroundColor: colors.accent,
                    foregroundColor: colors.accentInk,
                    icon: const Icon(Icons.add_outlined),
                    label: Text(
                      l10n.locationsUiAddItemHere,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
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
                      SliverToBoxAdapter(
                        child: Align(
                          alignment: AlignmentDirectional.topCenter,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxWidth: _kMaxContentWidth,
                            ),
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(
                                hPad,
                                HoomiSpacing.sm,
                                hPad,
                                // Clear the FAB.
                                96,
                              ),
                              child: _buildBody(context, state),
                            ),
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

  Widget _buildBody(BuildContext context, LocationDetailState state) {
    final l10n = AppLocalizations.of(context)!;
    final controller = _controller;
    final location = state.location!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.isRefreshing) const LinearProgressIndicator(),
        _LocationContext(location: location),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: state.isSelectionMode
              ? BulkSelectionBar(
                  key: const ValueKey('bulk_bar'),
                  selectedCount: state.selectedItemIds.length,
                  isBusy: state.bulkProgress != null,
                  onClearSelection: controller.clearSelection,
                  onSelectAll: state.selectedItemIds.length < state.items.length
                      ? controller.selectAll
                      : null,
                  onChooseAction: () => _showBulkActionSheet(context),
                )
              : LocationItemsHeader(
                  key: const ValueKey('header_bar'),
                  shownCount: state.items.length,
                  total: state.total,
                  viewMode: state.viewMode,
                  onViewModeChanged: controller.setViewMode,
                ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        CatalogBadges(
          itemTypes: location.itemTypes,
          assignedModules: location.assignedModules,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        // Bound to the query so it stays in sync with the filter sheet.
        CatalogChips(
          itemTypes: state.query.itemTypes,
          assignedModules: state.query.assignedModules,
          onItemTypesChanged: (v) => controller.applyFilters(itemTypes: v),
          onAssignedModulesChanged: (v) =>
              controller.applyFilters(assignedModules: v),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ActiveFilterChips(
          query: state.query,
          // Location is locked to this screen's locationId; chip cannot be
          // removed.
          onRemoveLocation: (_) {},
          onRemoveTag: (id) => controller.applyFilters(
            tagIds: state.query.tagIds
                .where((tagId) => tagId != id)
                .toList(growable: false),
          ),
          onClearAll: controller.clearFilters,
          onRemoveCustomFieldFilter: (filter) => controller.applyFilters(
            customFieldFilters: state.query.customFieldFilters
                .where((value) => value != filter)
                .toList(growable: false),
          ),
          onToggleNegateTags: () =>
              controller.applyFilters(negateTags: !state.query.negateTags),
        ),
        if (state.error != null && state.items.isNotEmpty) ...[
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
          child: _buildMainContent(context, state, controller),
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
    );
  }

  Widget _buildMainContent(
    BuildContext context,
    LocationDetailState state,
    LocationDetailController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;

    if (state.status == LocationDetailStatus.loading && state.items.isEmpty) {
      return const LoadingView();
    }

    if (state.items.isEmpty) {
      if (state.error != null) {
        return ErrorView(
          key: const ValueKey('items_error'),
          message: l10n.itemsQueryError,
          retryLabel: l10n.itemsRetry,
          onRetry: controller.reload,
        );
      }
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
    final controller = _controller;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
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

  Future<void> _showBulkActionSheet(BuildContext context) {
    final selected = ref
        .read(locationDetailControllerProvider(widget.locationId))
        .selectedItemIds
        .length;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => LocationBulkActionSheet(
        locationId: widget.locationId,
        selectedCount: selected,
      ),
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

/// Parent breadcrumb + sub-location chips: lets users walk the hierarchy
/// from the detail screen without going back to the tree.
class _LocationContext extends StatelessWidget {
  const _LocationContext({required this.location});

  final LocationSummary location;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final parent = location.parent;
    final children = location.children;
    final description = location.description?.trim() ?? '';
    if (parent == null && children.isEmpty && description.isEmpty) {
      return const SizedBox.shrink();
    }

    Widget chip(LocationRelationSummary target, IconData icon, String label) {
      return ActionChip(
        avatar: Icon(icon, size: 18),
        label: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 260),
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        onPressed: () => context.push(Routes.locationDetail_(id: target.id)),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (parent != null)
            chip(
              parent,
              Icons.arrow_upward,
              l10n.locationsUiInParent(parent.name),
            ),
          if (description.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(description, style: theme.textTheme.bodyMedium),
          ],
          if (children.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.locationsUiSubLocations,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.xs,
              children: [
                for (final child in children)
                  chip(child, Icons.place_outlined, child.name),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

enum _DetailAction { edit, addChild, floorPlan, printLabel, delete }

class _LocationActionsMenu extends ConsumerWidget {
  const _LocationActionsMenu({
    required this.locationId,
    required this.location,
    required this.onPrintLabel,
    required this.onDeleted,
  });

  final String locationId;
  final LocationSummary location;
  final VoidCallback onPrintLabel;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final canCreate = canLocationAction(ref, LocationPerms.create);
    final canEdit = canLocationAction(ref, LocationPerms.edit);
    final canDelete = canLocationAction(ref, LocationPerms.delete);

    PopupMenuItem<_DetailAction> item(
      _DetailAction value,
      IconData icon,
      String label, {
      Color? color,
    }) {
      return PopupMenuItem(
        value: value,
        child: Row(
          children: [
            Icon(icon, size: 20, color: color ?? colors.ink),
            const SizedBox(width: HoomiSpacing.md),
            Flexible(
              child: Text(label, style: TextStyle(color: color)),
            ),
          ],
        ),
      );
    }

    return PopupMenuButton<_DetailAction>(
      tooltip: l10n.locationsMoreOptions,
      onSelected: (value) => _onSelected(context, ref, value),
      itemBuilder: (_) => [
        if (canEdit)
          item(_DetailAction.edit, Icons.edit_outlined, l10n.locationsUiEdit),
        if (canCreate)
          item(
            _DetailAction.addChild,
            Icons.add_location_alt_outlined,
            l10n.locationsUiAddChild,
          ),
        item(
          _DetailAction.floorPlan,
          Icons.map_outlined,
          l10n.locationsFloorPlan,
        ),
        item(
          _DetailAction.printLabel,
          Icons.qr_code_2,
          l10n.locationLabelAction,
        ),
        if (canDelete) ...[
          const PopupMenuDivider(),
          item(
            _DetailAction.delete,
            Icons.delete_outline,
            l10n.locationsUiDelete,
            color: colors.danger,
          ),
        ],
      ],
    );
  }

  Future<void> _onSelected(
    BuildContext context,
    WidgetRef ref,
    _DetailAction value,
  ) async {
    final controller = ref.read(
      locationDetailControllerProvider(locationId).notifier,
    );
    switch (value) {
      case _DetailAction.edit:
        final saved = await LocationFormSheet.show(
          context,
          editingLocationId: locationId,
          initialName: location.name,
          initialDescription: location.description ?? '',
          initialParentId: location.parent?.id,
          initialItemTypes: location.itemTypes,
          initialAssignedModules: location.assignedModules,
        );
        if (saved) controller.refreshLocation();
      case _DetailAction.addChild:
        final saved = await LocationFormSheet.show(
          context,
          initialParentId: locationId,
        );
        if (saved) controller.refreshLocation();
      case _DetailAction.floorPlan:
        context.push(
          Routes.locationFloorPlan_(id: locationId),
          extra: location.name,
        );
      case _DetailAction.printLabel:
        onPrintLabel();
      case _DetailAction.delete:
        await _confirmDelete(context, ref, controller);
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    LocationDetailController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final items = await LocationDeleteDialog.show(
      context,
      locationName: location.name,
      childCount: location.children.length,
      itemCount: location.itemCount,
      parentName: location.parent?.name,
    );
    if (items == null) return;
    final ok = await controller.deleteLocation(items: items);
    final error = ok || !context.mounted
        ? null
        : ref.read(locationDetailControllerProvider(locationId)).error;
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            ok
                ? l10n.locationsUiDeleted
                : LocationDeleteDialog.errorMessage(l10n, error),
          ),
        ),
      );
    if (ok && context.mounted) onDeleted();
  }
}
