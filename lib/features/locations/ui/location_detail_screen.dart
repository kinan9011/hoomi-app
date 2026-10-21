import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/data/items_controller.dart';
import '../../items/models/item_models.dart';
import '../../items/ui/widgets/active_filter_chips.dart';
import '../../items/ui/widgets/bulk_selection_bar.dart';
import '../../items/ui/widgets/item_card.dart';
import '../../items/ui/widgets/items_filter_sheet.dart';
import '../../items/ui/widgets/items_inline_error.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../../items/ui/widgets/items_results_grid.dart';
import '../../items/ui/widgets/items_search_field.dart';
import '../../items/ui/widgets/items_table_view.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/floor_plan_controller.dart';
import '../data/location_detail_controller.dart';
import '../data/taxonomy_controller.dart';
import '../models/location_models.dart';
import 'widgets/catalog_chips.dart';
import 'widgets/location_bulk_action_sheet.dart';
import 'widgets/location_bulk_progress_dialog.dart';
import 'widgets/location_delete_dialog.dart';
import 'widgets/location_form_sheet.dart';
import 'widgets/location_items_header.dart';
import 'widgets/location_label_dialog.dart';
import 'widgets/location_permissions.dart';
import 'widgets/room_identity.dart';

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

  /// Selected spot (direct child) whose items are listed; null = the room
  /// itself ("Everywhere").
  String? _spotId;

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

  /// Location whose items are listed: the selected spot or this location.
  /// A spot uses its own detail controller, so its items come from the
  /// server's location filter, not from filtering this page client-side.
  String get _itemsLocationId => _spotId ?? widget.locationId;

  LocationDetailController get _itemsController =>
      ref.read(locationDetailControllerProvider(_itemsLocationId).notifier);

  void _selectSpot(String? id) {
    if (id == _spotId) return;
    // Bulk actions must never act on items that are no longer shown.
    _itemsController.clearSelection();
    setState(() => _spotId = id);
    _syncSearchText();
  }

  /// Shows the newly listed controller's own search text.
  void _syncSearchText() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final search = ref
          .read(locationDetailControllerProvider(_itemsLocationId))
          .query
          .search;
      if (_searchController.text != search) _searchController.text = search;
    });
  }

  /// Leaves the detail screen, falling back to the locations root when it
  /// was opened directly (deep link / QR label) with nothing to pop.
  void _leave(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.locations_);
    }
  }

  GlassTopBar _topBar(BuildContext context, {List<Widget>? actions}) =>
      GlassTopBar(
        leading: TopBarLeading.back,
        onLeading: () => _leave(context),
        actions: actions ?? const [],
      );

  /// Loading / error states keep a top bar so the user is never stuck.
  Widget _bare(BuildContext context, Widget body) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Column(
      children: [
        _topBar(context),
        Expanded(child: body),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final provider = locationDetailControllerProvider(widget.locationId);
    final state = ref.watch(provider);
    // A spot renamed away, moved or deleted falls back to "Everywhere".
    final spots = state.location?.children;
    if (_spotId != null &&
        spots != null &&
        !spots.any((spot) => spot.id == _spotId)) {
      _spotId = null;
      _syncSearchText();
    }
    final itemsProvider = locationDetailControllerProvider(_itemsLocationId);
    final items = _spotId == null ? state : ref.watch(itemsProvider);
    final controller = _controller;
    final l10n = AppLocalizations.of(context)!;

    ref.listen<String>(itemsProvider.select((state) => state.query.search), (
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
    ref.listen<bool>(itemsProvider.select((s) => s.bulkProgress != null), (
      previous,
      running,
    ) {
      if (!running || previous == true || _progressDialogOpen) return;
      _progressDialogOpen = true;
      LocationBulkProgressDialog.show(
        context,
        locationId: _itemsLocationId,
      ).whenComplete(() => _progressDialogOpen = false);
    });

    if ((state.status == LocationDetailStatus.initial ||
            state.status == LocationDetailStatus.loading) &&
        state.location == null) {
      return _bare(context, const LoadingView());
    }

    if (state.status == LocationDetailStatus.notFound) {
      return _bare(
        context,
        Center(
          child: EmptyStateView(
            icon: Icons.location_off_outlined,
            title: l10n.couldNotLoadLocation,
            action: FilledButton(
              onPressed: () => _leave(context),
              child: Text(l10n.locationsUiBackToLocations),
            ),
          ),
        ),
      );
    }

    if (state.status == LocationDetailStatus.failure &&
        state.location == null) {
      return _bare(
        context,
        ErrorView(
          message: l10n.couldNotLoadLocation,
          onRetry: controller.reload,
          retryLabel: l10n.itemsRetry,
        ),
      );
    }

    final location = state.location!;
    final canCreateItems = canLocationAction(ref, LocationPerms.itemsCreate);
    final isMac = defaultTargetPlatform == TargetPlatform.macOS;
    void addItem() => context.push(
      Uri(
        path: Routes.itemsNew_,
        queryParameters: {'locationId': _itemsLocationId},
      ).toString(),
    );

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
          backgroundColor: Colors.transparent,
          floatingActionButton: !canCreateItems || items.isSelectionMode
              ? null
              : HFab(label: l10n.locationsUiAddItemHere, onPressed: addItem),
          body: GlassScreen(
            top: _topBar(
              context,
              actions: [
                HIconButton(
                  icon: Icons.qr_code_2_rounded,
                  label: l10n.locationLabelAction,
                  onPressed: () => _showLabelDialog(context, location),
                ),
                _LocationActionsMenu(
                  locationId: widget.locationId,
                  location: location,
                  onPrintLabel: () => _showLabelDialog(context, location),
                  onDeleted: () => _leave(context),
                ),
              ],
            ),
            onRefresh: () async {
              await Future.wait([
                controller.reload(),
                if (_spotId != null) _itemsController.reload(),
              ]);
            },
            children: _buildBody(context, state, items),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildBody(
    BuildContext context,
    LocationDetailState state,
    LocationDetailState items,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final controller = _itemsController;
    final location = state.location!;
    final description = location.description?.trim() ?? '';
    final room = roomFor(ref.watch(taxonomyControllerProvider), location.id);
    final hue = roomHue(room?.room.id ?? location.id);
    final parent = location.parent;

    return [
      if (state.isRefreshing || items.isRefreshing)
        const LinearProgressIndicator(),
      const SizedBox(height: 4),
      Row(
        children: [
          HThumb(icon: kRoomIcon, hue: hue, size: 68),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    location.name,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: hText(
                      context,
                      30,
                      weight: FontWeight.w800,
                      letterSpacing: -0.6,
                      height: 1.1,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.locationItemCountLabel(
                    room?.place.recursiveItemCount ?? location.itemCount,
                  ),
                  style: hText(context, 15, color: g.inkSoft),
                ),
              ],
            ),
          ),
        ],
      ),
      if (parent != null) ...[
        const SizedBox(height: 12),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: HChip(
            icon: Icons.arrow_upward_rounded,
            label: l10n.locationsUiInParent(parent.name),
            onTap: () => context.push(Routes.locationDetail_(id: parent.id)),
          ),
        ),
      ],
      if (description.isNotEmpty) ...[
        const SizedBox(height: 12),
        Text(description, style: hText(context, 15, color: g.inkSoft)),
      ],
      if (location.children.isNotEmpty) ...[
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(
            l10n.roomsSpotsTitle,
            style: hText(
              context,
              14,
              weight: FontWeight.w800,
              color: g.inkSoft,
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HChip(
              label: l10n.roomsEverywhere,
              selected: _spotId == null,
              onTap: () => _selectSpot(null),
            ),
            for (final spot in location.children)
              _SpotChip(
                spot: spot,
                selected: _spotId == spot.id,
                onTap: () => _selectSpot(spot.id),
              ),
          ],
        ),
      ],
      const SizedBox(height: 16),
      ItemsSearchField(
        controller: _searchController,
        focusNode: _searchFocusNode,
        hintText: l10n.locationSearchHint,
        filterTooltip: l10n.locationFilterTooltip,
        sortTooltip: l10n.locationSortTooltip,
        onChanged: controller.updateSearch,
        onFilterTap: () => _showFilterSheet(context),
        onSortSelected: controller.applySort,
        selectedSort: items.query.sort,
      ),
      const SizedBox(height: HoomiSpacing.sm),
      CatalogBadges(
        itemTypes: location.itemTypes,
        assignedModules: location.assignedModules,
      ),
      const SizedBox(height: HoomiSpacing.sm),
      // Bound to the query so it stays in sync with the filter sheet.
      CatalogChips(
        itemTypes: items.query.itemTypes,
        assignedModules: items.query.assignedModules,
        onItemTypesChanged: (v) => controller.applyFilters(itemTypes: v),
        onAssignedModulesChanged: (v) =>
            controller.applyFilters(assignedModules: v),
      ),
      const SizedBox(height: HoomiSpacing.sm),
      ActiveFilterChips(
        query: items.query,
        // Location is locked to the listed location; chip cannot be removed.
        onRemoveLocation: (_) {},
        onRemoveTag: (id) => controller.applyFilters(
          tagIds: items.query.tagIds
              .where((tagId) => tagId != id)
              .toList(growable: false),
        ),
        onClearAll: controller.clearFilters,
        onRemoveCustomFieldFilter: (filter) => controller.applyFilters(
          customFieldFilters: items.query.customFieldFilters
              .where((value) => value != filter)
              .toList(growable: false),
        ),
        onToggleNegateTags: () =>
            controller.applyFilters(negateTags: !items.query.negateTags),
      ),
      if (items.error != null && items.items.isNotEmpty) ...[
        const SizedBox(height: HoomiSpacing.md),
        ItemsInlineError(
          message: l10n.itemsQueryError,
          retryLabel: l10n.itemsRetry,
          onRetry: controller.reload,
        ),
      ],
      if (!items.hasActiveQuery && !items.isSelectionMode)
        SecTitle(title: l10n.roomsRecentlyAdded)
      else
        const SizedBox(height: HoomiSpacing.md),
      AnimatedSwitcher(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 300),
        child: items.isSelectionMode
            ? BulkSelectionBar(
                key: const ValueKey('bulk_bar'),
                selectedCount: items.selectedItemIds.length,
                isBusy: items.bulkProgress != null,
                onClearSelection: controller.clearSelection,
                onSelectAll: items.selectedItemIds.length < items.items.length
                    ? controller.selectAll
                    : null,
                onChooseAction: () => _showBulkActionSheet(context),
              )
            : LocationItemsHeader(
                key: const ValueKey('header_bar'),
                shownCount: items.items.length,
                total: items.total,
                viewMode: items.viewMode,
                onViewModeChanged: controller.setViewMode,
              ),
      ),
      const SizedBox(height: HoomiSpacing.sm),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _buildMainContent(context, items, controller),
      ),
      const SizedBox(height: HoomiSpacing.md),
      ItemsPaginationFooter(
        hasMore: items.hasMore,
        isLoadingMore: items.isLoadingMore,
        appendError: null,
        onLoadMore: controller.loadMore,
        onRetryLoadMore: controller.loadMore,
      ),
      SecTitle(title: l10n.locationsFloorPlan),
      _FloorPlanCard(
        locationId: widget.locationId,
        locationName: location.name,
        plan: state.floorPlan,
      ),
      // Clear the FAB.
      const SizedBox(height: 72),
    ];
  }

  Widget _buildMainContent(
    BuildContext context,
    LocationDetailState state,
    LocationDetailController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;

    if (state.items.isEmpty) {
      // A spot's controller starts in `initial` while its first page loads.
      if (state.status == LocationDetailStatus.initial ||
          state.status == LocationDetailStatus.loading) {
        return const LoadingView();
      }
      if (state.error != null ||
          state.status == LocationDetailStatus.failure ||
          state.status == LocationDetailStatus.notFound) {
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

    // No query: "Recently added here" reads as the design's list of rows,
    // whatever view the toggle remembers; a query keeps grid / table.
    final recent = !state.hasActiveQuery;
    if (!recent &&
        state.viewMode == ItemsViewMode.table &&
        !context.isCompact) {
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
      layout: recent ? ItemCardLayout.row : null,
      // Read-only users get no Select / Duplicate / Save as template.
      canSelect:
          canLocationAction(ref, LocationPerms.itemsEdit) ||
          canLocationAction(ref, LocationPerms.itemsDelete),
      canCreate: canLocationAction(ref, LocationPerms.itemsCreate),
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(locationDetailControllerProvider(_itemsLocationId));
    final controller = _itemsController;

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
        .read(locationDetailControllerProvider(_itemsLocationId))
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
        locationId: _itemsLocationId,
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

/// A spot (direct child) chip: tap lists its items, long-press opens it.
class _SpotChip extends StatelessWidget {
  const _SpotChip({
    required this.spot,
    required this.selected,
    required this.onTap,
  });

  final LocationRelationSummary spot;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    void open() => context.push(Routes.locationDetail_(id: spot.id));
    return Semantics(
      onLongPress: open,
      onLongPressHint: AppLocalizations.of(context)!.roomsSpotOpenHint,
      child: GestureDetector(
        onLongPress: open,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 260),
          child: HChip(
            icon: Icons.shelves,
            label: spot.name,
            selected: selected,
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}

/// Floor plan preview (`hoomi-screens1.jsx:208`): the plan image, or a
/// placeholder inviting an upload; opens the floor plan screen.
class _FloorPlanCard extends ConsumerWidget {
  const _FloorPlanCard({
    required this.locationId,
    required this.locationName,
    required this.plan,
  });

  final String locationId;
  final String locationName;
  final FloorPlan? plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    const height = 150.0;
    final plan = this.plan;
    final Widget preview;
    if (plan == null) {
      preview = HPlaceholder(
        label: canLocationAction(ref, LocationPerms.edit)
            ? l10n.floorPlanAddPreview
            : l10n.locationsFloorPlanEmpty,
        height: height,
      );
    } else {
      final image = ref.watch(floorPlanImageProvider((locationId, plan.id)));
      preview =
          image.whenOrNull(
            data: (img) => Image.memory(
              img.bytes,
              height: height,
              width: double.infinity,
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
          ) ??
          HPlaceholder(label: l10n.locationsFloorPlan, height: height);
    }
    return Semantics(
      label: l10n.locationsFloorPlan,
      child: GlassCard(
        padding: EdgeInsets.zero,
        onTap: () => context.push(
          Routes.locationFloorPlan_(id: locationId),
          extra: locationName,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(g.radius),
          child: preview,
        ),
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
      icon: const Icon(Icons.more_horiz_rounded),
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
