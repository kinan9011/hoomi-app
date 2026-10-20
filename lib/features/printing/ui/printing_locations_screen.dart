import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../data/printing_kanban_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_filter_sheet.dart';
import 'widgets/printing_list_enums.dart';

const double _maxListContentWidth = 1280;
const double _mobileColumnWidthFactor = 0.88;
const double _desktopColumnWidthFactor = 0.34;
const double _minimumKanbanColumnWidth = 280;
const double _largeSpacing = 24;
const double _itemGap = 10;
const double _microSpacing = 4;
const double _maximumKanbanColumnWidth = 360;

/// Same cut-off as the inventory list's "low stock" filter.
const double _lowStockFraction = 0.10;

/// Backend `percentRemaining` is 0–100; the UI works in 0–1.
double _remainingFraction(SpoolOut item) =>
    (item.percentRemaining / 100).clamp(0.0, 1.0).toDouble();

const Map<String, IconData> _availableIcons = <String, IconData>{
  'location_on': Icons.location_on_outlined,
  'inventory': Icons.inventory_2_outlined,
  'archive': Icons.archive_outlined,
  'print': Icons.print_outlined,
  'home': Icons.home_outlined,
  'business': Icons.business_outlined,
  'kitchen': Icons.kitchen_outlined,
  'garage': Icons.garage_outlined,
  'weekend': Icons.weekend_outlined,
  'work': Icons.work_outline,
};

const Map<String, MaterialColor> _availableColorSwatches =
    <String, MaterialColor>{
      'red': Colors.red,
      'blue': Colors.blue,
      'green': Colors.green,
      'orange': Colors.orange,
      'purple': Colors.purple,
      'teal': Colors.teal,
      'pink': Colors.pink,
      'brown': Colors.brown,
      'grey': Colors.grey,
    };

class PrintingLocationsScreen extends ConsumerStatefulWidget {
  const PrintingLocationsScreen({super.key});

  @override
  ConsumerState<PrintingLocationsScreen> createState() =>
      _PrintingLocationsScreenState();
}

class _PrintingLocationsScreenState
    extends ConsumerState<PrintingLocationsScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  PrintingFilterType _filterType = PrintingFilterType.all;
  PrintingStockFilter _filterStock = PrintingStockFilter.all;

  bool get _hasQuery => _searchController.text.trim().isNotEmpty;

  bool get _hasStructuredFilters =>
      _filterType != PrintingFilterType.all ||
      _filterStock != PrintingStockFilter.all;

  int get _activeFilterCount => <bool>[
    _filterType != PrintingFilterType.all,
    _filterStock != PrintingStockFilter.all,
  ].where((bool value) => value).length;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode()..addListener(_onSearchFocusChanged);
  }

  void _onSearchFocusChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _clearSearch() {
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      setState(() {});
      return;
    }
    _searchFocusNode.unfocus();
  }

  void _clearFilters() {
    if (!_hasStructuredFilters) {
      return;
    }
    setState(() {
      _filterType = PrintingFilterType.all;
      _filterStock = PrintingStockFilter.all;
    });
  }

  void _clearSearchAndFilters() {
    _searchController.clear();
    _searchFocusNode.unfocus();
    setState(() {
      _filterType = PrintingFilterType.all;
      _filterStock = PrintingStockFilter.all;
    });
  }

  void _handleEscape() {
    if (_searchController.text.isNotEmpty) {
      _clearSearch();
      return;
    }
    _searchFocusNode.unfocus();
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (BuildContext sheetContext) => PrintingFilterSheet(
        initialType: _filterType,
        initialStock: _filterStock,
        onApply: (PrintingFilterType type, PrintingStockFilter stock) {
          if (!mounted) {
            return;
          }
          setState(() {
            _filterType = type;
            _filterStock = stock;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final PrintingKanbanState state = ref.watch(
      printingKanbanControllerProvider,
    );
    final PrintingKanbanController controller = ref.read(
      printingKanbanControllerProvider.notifier,
    );

    final List<PrintingLocationColumn> filteredColumns = _filterColumns(
      state.columns,
    );
    final int visibleItemCount = filteredColumns.fold<int>(
      0,
      (int total, PrintingLocationColumn column) =>
          total + column.spools.length,
    );
    final bool isListView = state.viewMode == 'list';
    final bool isRefreshing =
        state.status == PrintingKanbanStatus.loading &&
        state.columns.isNotEmpty;

    // The shell draws the top bar for this route (manifest
    // `show_back_button`), so the screen starts with the big title.
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.keyF, control: true):
            _searchFocusNode.requestFocus,
        const SingleActivator(LogicalKeyboardKey.keyF, meta: true):
            _searchFocusNode.requestFocus,
        const SingleActivator(LogicalKeyboardKey.escape): _handleEscape,
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: GlassScreen(
            onRefresh: controller.refresh,
            children: <Widget>[
              _LocationsHeader(
                searchController: _searchController,
                searchFocusNode: _searchFocusNode,
                isListView: isListView,
                isRefreshing: isRefreshing,
                activeFilterCount: _activeFilterCount,
                visibleLocationCount: filteredColumns.length,
                visibleItemCount: visibleItemCount,
                showSummary: state.columns.isNotEmpty,
                hasStructuredFilters: _hasStructuredFilters,
                onSearchChanged: (_) => setState(() {}),
                onClearSearch: _clearSearch,
                onRefresh: controller.refresh,
                onOpenFilters: () => _showFilterSheet(context),
                onClearFilters: _clearFilters,
                onChangeViewMode: (bool showList) {
                  controller.setViewMode(showList ? 'list' : 'kanban');
                },
              ),
              if (isRefreshing) const LinearProgressIndicator(minHeight: 2),
              ..._buildBody(
                state: state,
                controller: controller,
                l10n: l10n,
                filteredColumns: filteredColumns,
                isListView: isListView,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<PrintingLocationColumn> _filterColumns(
    List<PrintingLocationColumn> columns,
  ) {
    final String query = _searchController.text.trim().toLowerCase();
    final bool hasQuery = query.isNotEmpty;
    final bool hasTypeFilter = _filterType != PrintingFilterType.all;
    final bool hasStockFilter = _filterStock != PrintingStockFilter.all;

    return columns
        .map((PrintingLocationColumn column) {
          final bool locationMatches =
              hasQuery && column.location.name.toLowerCase().contains(query);

          final List<SpoolOut> matchingItems = column.spools
              .where((SpoolOut item) {
                if (hasTypeFilter && !_matchesTypeFilter(item)) {
                  return false;
                }
                if (hasStockFilter && !_matchesStockFilter(item)) {
                  return false;
                }
                if (!hasQuery || locationMatches) {
                  return true;
                }
                return (item.filament?.name ?? '').toLowerCase().contains(
                  query,
                );
              })
              .toList(growable: false);

          return column.copyWith(spools: matchingItems);
        })
        .where((PrintingLocationColumn column) {
          if (column.spools.isNotEmpty) {
            return true;
          }

          if (!hasQuery && !hasTypeFilter && !hasStockFilter) {
            return true;
          }

          final bool locationMatches =
              hasQuery && column.location.name.toLowerCase().contains(query);
          return locationMatches && !hasTypeFilter && !hasStockFilter;
        })
        .toList(growable: false);
  }

  bool _matchesTypeFilter(SpoolOut item) {
    if (_filterType == PrintingFilterType.spools) {
      return item.filament?.type == 'filament';
    }
    if (_filterType == PrintingFilterType.bottles) {
      return item.filament?.type == 'bottle';
    }
    return true;
  }

  bool _matchesStockFilter(SpoolOut item) {
    if (_filterStock == PrintingStockFilter.low) {
      return _remainingFraction(item) < _lowStockFraction;
    }
    return true;
  }

  List<Widget> _buildBody({
    required PrintingKanbanState state,
    required PrintingKanbanController controller,
    required AppLocalizations l10n,
    required List<PrintingLocationColumn> filteredColumns,
    required bool isListView,
  }) {
    final bool isInitialLoading =
        state.status == PrintingKanbanStatus.loading && state.columns.isEmpty;
    if (isInitialLoading) {
      return <Widget>[
        SizedBox(
          height: 320,
          child: LoadingView(
            message: l10n.locationsLoading,
            semanticsLabel: l10n.locationsLoading,
          ),
        ),
      ];
    }

    final bool isInitialFailure =
        state.status == PrintingKanbanStatus.failure && state.columns.isEmpty;
    if (isInitialFailure) {
      return <Widget>[
        SizedBox(
          height: 320,
          child: ErrorView(
            message: l10n.locationsLoadError,
            retryLabel: l10n.locationsReloadAction,
            onRetry: controller.refresh,
          ),
        ),
      ];
    }

    if (state.columns.isEmpty) {
      return <Widget>[
        EmptyStateView(
          icon: Icons.location_off_outlined,
          title: l10n.printingLocationsEmptyTitle,
          subtitle: l10n.printingLocationsEmptyDescription,
          action: HButton(
            onPressed: controller.refresh,
            icon: Icons.refresh_rounded,
            label: l10n.locationsReloadAction,
          ),
        ),
      ];
    }

    final bool hasPartialFailure =
        state.status == PrintingKanbanStatus.failure &&
        state.columns.isNotEmpty;

    return <Widget>[
      if (hasPartialFailure)
        HBanner(
          tone: HTone.warn,
          icon: Icons.warning_amber_rounded,
          title: l10n.printingLocationsPartialLoadError,
          actionLabel: l10n.locationsReloadAction,
          onAction: controller.refresh,
          margin: const EdgeInsets.only(bottom: 12),
        ),
      if (filteredColumns.isEmpty)
        EmptyStateView(
          icon: Icons.search_off_outlined,
          title: l10n.printingLocationsNoResultsTitle,
          subtitle: l10n.printingLocationsNoResultsDescription,
          action: HButton.tonal(
            onPressed: _clearSearchAndFilters,
            icon: Icons.filter_alt_off_outlined,
            label: l10n.printingLocationsClearFilters,
          ),
        )
      else
        _LocationsBoard(
          columns: filteredColumns,
          allColumns: state.columns,
          isListView: isListView,
          canReorder: !_hasQuery && !_hasStructuredFilters,
          onReorder: controller.reorderColumns,
          onMoveItem: (String itemId, String sourceId, String targetId) async {
            final bool moved = await controller.moveItem(
              itemId,
              sourceId,
              targetId,
            );
            if (moved || !mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.printingSpoolMoveFailed)),
            );
          },
          onEditLocation: (PrintingLocationColumn column) {
            _showCustomizationDialog(context, column, controller);
          },
        ),
    ];
  }

  Future<void> _showCustomizationDialog(
    BuildContext context,
    PrintingLocationColumn column,
    PrintingKanbanController controller,
  ) {
    return showDialog<void>(
      context: context,
      useSafeArea: true,
      builder: (BuildContext dialogContext) {
        return _LocationCustomizationDialog(
          initialColorKey: column.localColorHex,
          initialIconKey: column.localIconName,
          onSave: (String? colorKey, String? iconKey) {
            controller.setLocationCustomizations(
              column.location.id,
              colorKey,
              iconKey,
            );
          },
        );
      },
    );
  }
}

/// Big title, summary, search pill and the filter / view / refresh controls.
class _LocationsHeader extends StatelessWidget {
  const _LocationsHeader({
    required this.searchController,
    required this.searchFocusNode,
    required this.isListView,
    required this.isRefreshing,
    required this.activeFilterCount,
    required this.visibleLocationCount,
    required this.visibleItemCount,
    required this.showSummary,
    required this.hasStructuredFilters,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onRefresh,
    required this.onOpenFilters,
    required this.onClearFilters,
    required this.onChangeViewMode,
  });

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final bool isListView;
  final bool isRefreshing;
  final int activeFilterCount;
  final int visibleLocationCount;
  final int visibleItemCount;
  final bool showSummary;
  final bool hasStructuredFilters;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final Future<void> Function() onRefresh;
  final VoidCallback onOpenFilters;
  final VoidCallback onClearFilters;
  final ValueChanged<bool> onChangeViewMode;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final String filterLabel = activeFilterCount > 0
        ? l10n.printingLocationsFilterCount(activeFilterCount)
        : l10n.printingKanbanFilter;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        BigTitle(
          title: l10n.printingLocationsTitle,
          subtitle: showSummary
              ? l10n.printingLocationsResultsSummary(
                  visibleLocationCount,
                  visibleItemCount,
                )
              : null,
          module: HoomiModule.printing,
        ),
        _SearchField(
          controller: searchController,
          focusNode: searchFocusNode,
          onChanged: onSearchChanged,
          onClear: onClearSearch,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            HIconButton(
              icon: Icons.tune_rounded,
              label: filterLabel,
              badge: activeFilterCount > 0,
              badgeCount: activeFilterCount,
              onPressed: onOpenFilters,
            ),
            HoomiViewToggle<bool>(
              options: <HoomiViewOption<bool>>[
                HoomiViewOption<bool>(
                  value: true,
                  icon: Icons.view_list_rounded,
                  label: l10n.printingViewList,
                ),
                HoomiViewOption<bool>(
                  value: false,
                  icon: Icons.view_kanban_outlined,
                  label: l10n.printingViewKanban,
                ),
              ],
              selected: isListView,
              showLabels: false,
              onChanged: onChangeViewMode,
            ),
            HIconButton(
              icon: Icons.refresh_rounded,
              label: l10n.printingLocationsRefresh,
              onPressed: isRefreshing ? null : () => onRefresh(),
            ),
            if (hasStructuredFilters)
              HButton.ghost(
                small: true,
                icon: Icons.filter_alt_off_outlined,
                label: l10n.printingLocationsClearFilters,
                onPressed: onClearFilters,
              ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

/// Glass search pill; like `HField` but with a [FocusNode] so Ctrl/Cmd+F and
/// Escape keep working.
class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final HoomiGlass g = context.glass;
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final bool showClear = controller.text.isNotEmpty || focusNode.hasFocus;

    return Semantics(
      textField: true,
      label: l10n.printingLocationsSearchLabel,
      child: Container(
        constraints: const BoxConstraints(minHeight: 52),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 8, 0),
        decoration: BoxDecoration(
          color: g.field,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: g.hair),
        ),
        child: Row(
          children: <Widget>[
            Icon(Icons.search_rounded, size: 22, color: g.inkMuted),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: onChanged,
                textInputAction: TextInputAction.search,
                style: hText(context, 16),
                cursorColor: g.accent,
                decoration: InputDecoration(
                  isDense: true,
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  hintText: l10n.printingLocationsSearchHint,
                  hintStyle: hText(
                    context,
                    16,
                    color: g.ink.withValues(alpha: 0.55),
                  ),
                ),
              ),
            ),
            if (showClear)
              IconButton(
                tooltip: l10n.printingLocationsClearSearch,
                onPressed: onClear,
                icon: Icon(Icons.cancel_rounded, size: 20, color: g.inkMuted),
              ),
          ],
        ),
      ),
    );
  }
}

class _LocationsBoard extends StatelessWidget {
  const _LocationsBoard({
    required this.columns,
    required this.allColumns,
    required this.isListView,
    required this.canReorder,
    required this.onReorder,
    required this.onMoveItem,
    required this.onEditLocation,
  });

  final List<PrintingLocationColumn> columns;
  final List<PrintingLocationColumn> allColumns;
  final bool isListView;
  final bool canReorder;
  final void Function(int oldIndex, int newIndex) onReorder;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;
  final ValueChanged<PrintingLocationColumn> onEditLocation;

  @override
  Widget build(BuildContext context) {
    if (isListView) {
      return _buildListBoard(context);
    }
    return _buildKanbanBoard(context);
  }

  Widget _buildListBoard(BuildContext context) {
    Widget buildColumn(BuildContext context, int index) {
      final PrintingLocationColumn column = columns[index];
      return Align(
        key: ValueKey<String>(column.location.id),
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxListContentWidth),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _LocationSection(
              index: index,
              column: column,
              allColumns: allColumns,
              isKanban: false,
              isReorderable: canReorder,
              onMoveItem: onMoveItem,
              onEditLocation: () => onEditLocation(column),
            ),
          ),
        ),
      );
    }

    if (canReorder) {
      return ReorderableListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        buildDefaultDragHandles: false,
        itemCount: columns.length,
        onReorder: onReorder,
        itemBuilder: buildColumn,
      );
    }
    return Column(
      children: <Widget>[
        for (int i = 0; i < columns.length; i++) buildColumn(context, i),
      ],
    );
  }

  Widget _buildKanbanBoard(BuildContext context) {
    final double boardHeight = (MediaQuery.sizeOf(context).height * 0.6)
        .clamp(420.0, 760.0)
        .toDouble();
    return SizedBox(
      height: boardHeight,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final bool compact = constraints.maxWidth < 700;
          final double widthFactor = compact
              ? _mobileColumnWidthFactor
              : _desktopColumnWidthFactor;
          final double columnWidth = (constraints.maxWidth * widthFactor)
              .clamp(_minimumKanbanColumnWidth, _maximumKanbanColumnWidth)
              .toDouble();

          Widget buildColumn(BuildContext context, int index) {
            final PrintingLocationColumn column = columns[index];
            return Padding(
              key: ValueKey<String>(column.location.id),
              padding: const EdgeInsetsDirectional.only(end: 12),
              child: SizedBox(
                width: columnWidth,
                child: _LocationSection(
                  index: index,
                  column: column,
                  allColumns: allColumns,
                  isKanban: true,
                  isReorderable: canReorder,
                  onMoveItem: onMoveItem,
                  onEditLocation: () => onEditLocation(column),
                ),
              ),
            );
          }

          return canReorder
              ? ReorderableListView.builder(
                  scrollDirection: Axis.horizontal,
                  buildDefaultDragHandles: false,
                  itemCount: columns.length,
                  onReorder: onReorder,
                  itemBuilder: buildColumn,
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: columns.length,
                  itemBuilder: buildColumn,
                );
        },
      ),
    );
  }
}

class _LocationSection extends StatelessWidget {
  const _LocationSection({
    required this.index,
    required this.column,
    required this.allColumns,
    required this.isKanban,
    required this.isReorderable,
    required this.onMoveItem,
    required this.onEditLocation,
  });

  final int index;
  final PrintingLocationColumn column;
  final List<PrintingLocationColumn> allColumns;
  final bool isKanban;
  final bool isReorderable;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;
  final VoidCallback onEditLocation;

  @override
  Widget build(BuildContext context) {
    final HoomiGlass g = context.glass;
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final Color locationColor = _resolveLocationColor(
      context,
      column.localColorHex,
    );
    final IconData locationIcon =
        _availableIcons[column.localIconName] ?? Icons.location_on_outlined;

    return DragTarget<_ItemDragData>(
      onWillAcceptWithDetails: (DragTargetDetails<_ItemDragData> details) {
        return details.data.sourceLocationId != column.location.id;
      },
      onAcceptWithDetails: (DragTargetDetails<_ItemDragData> details) {
        onMoveItem(
          details.data.itemId,
          details.data.sourceLocationId,
          column.location.id,
        );
      },
      builder:
          (
            BuildContext context,
            List<_ItemDragData?> candidateData,
            List<dynamic> rejectedData,
          ) {
            final bool isDropTargetActive = candidateData.isNotEmpty;

            return DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(g.radius),
                border: isDropTargetActive
                    ? Border.all(color: g.accent, width: 2)
                    : null,
              ),
              child: GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  mainAxisSize: isKanban ? MainAxisSize.max : MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _LocationHeader(
                      index: index,
                      isReorderable: isReorderable,
                      name: column.location.name,
                      itemCount: column.spools.length,
                      icon: locationIcon,
                      color: locationColor,
                      onEdit: onEditLocation,
                    ),
                    Divider(height: 1, color: g.hair),
                    if (isKanban)
                      Expanded(
                        child: _KanbanLocationItems(
                          items: column.spools,
                          sourceLocationId: column.location.id,
                          allColumns: allColumns,
                          onMoveItem: onMoveItem,
                        ),
                      )
                    else if (column.spools.isEmpty)
                      _LocationEmptyState(
                        message: l10n.printingLocationEmptyDescription,
                      )
                    else
                      _ResponsiveItemWrap(
                        items: column.spools,
                        sourceLocationId: column.location.id,
                        allColumns: allColumns,
                        onMoveItem: onMoveItem,
                      ),
                  ],
                ),
              ),
            );
          },
    );
  }
}

class _LocationHeader extends StatelessWidget {
  const _LocationHeader({
    required this.index,
    required this.isReorderable,
    required this.name,
    required this.itemCount,
    required this.icon,
    required this.color,
    required this.onEdit,
  });

  final int index;
  final bool isReorderable;
  final String name;
  final int itemCount;
  final IconData icon;
  final Color color;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final HoomiGlass g = context.glass;
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    // In a narrow kanban column (≥280 px) drag handle + icon tile + count +
    // edit left the name ~70 px, wrapping German names letter by letter.
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool showIconTile =
            constraints.maxWidth >= 340 &&
            MediaQuery.textScalerOf(context).scale(16) <= 20;
        return Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: <Widget>[
              if (isReorderable) ...<Widget>[
                Tooltip(
                  message: l10n.printingLocationReorderTooltip(name),
                  child: ReorderableDragStartListener(
                    index: index,
                    child: MouseRegion(
                      cursor: SystemMouseCursors.grab,
                      child: SizedBox.square(
                        dimension: 48,
                        child: Icon(Icons.drag_indicator, color: g.inkMuted),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: _microSpacing),
              ],
              if (showIconTile) ...<Widget>[
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 10),
              ] else ...<Widget>[
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  name,
                  style: hText(context, 16, weight: FontWeight.w800),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Semantics(
                label: l10n.printingLocationItemCount(itemCount),
                child: ExcludeSemantics(child: HPill(label: '$itemCount')),
              ),
              IconButton(
                tooltip: l10n.printingLocationEditTooltip(name),
                onPressed: onEdit,
                icon: Icon(Icons.edit_outlined, color: g.inkMuted),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _KanbanLocationItems extends StatelessWidget {
  const _KanbanLocationItems({
    required this.items,
    required this.sourceLocationId,
    required this.allColumns,
    required this.onMoveItem,
  });

  final List<SpoolOut> items;
  final String sourceLocationId;
  final List<PrintingLocationColumn> allColumns;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    if (items.isEmpty) {
      return _LocationEmptyState(
        message: l10n.printingLocationEmptyDescription,
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: items.length,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(height: _itemGap),
      itemBuilder: (BuildContext context, int index) {
        final SpoolOut item = items[index];
        return _MovableItemCard(
          key: ValueKey<String>(item.id),
          item: item,
          sourceLocationId: sourceLocationId,
          allColumns: allColumns,
          onMoveItem: onMoveItem,
        );
      },
    );
  }
}

class _ResponsiveItemWrap extends StatelessWidget {
  const _ResponsiveItemWrap({
    required this.items,
    required this.sourceLocationId,
    required this.allColumns,
    required this.onMoveItem,
  });

  final List<SpoolOut> items;
  final String sourceLocationId;
  final List<PrintingLocationColumn> allColumns;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final int columnCount = constraints.maxWidth >= 1040
              ? 3
              : constraints.maxWidth >= 680
              ? 2
              : 1;
          final double totalGap = _itemGap * (columnCount - 1);
          final double itemWidth =
              (constraints.maxWidth - totalGap) / columnCount;

          return Wrap(
            spacing: _itemGap,
            runSpacing: _itemGap,
            children: items
                .map((SpoolOut item) {
                  return SizedBox(
                    key: ValueKey<String>(item.id),
                    width: itemWidth,
                    child: _MovableItemCard(
                      item: item,
                      sourceLocationId: sourceLocationId,
                      allColumns: allColumns,
                      onMoveItem: onMoveItem,
                    ),
                  );
                })
                .toList(growable: false),
          );
        },
      ),
    );
  }
}

class _LocationEmptyState extends StatelessWidget {
  const _LocationEmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final HoomiGlass g = context.glass;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(_largeSpacing),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(Icons.move_down_outlined, color: g.inkMuted, size: 32),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: hText(context, 14, color: g.inkSoft),
            ),
          ],
        ),
      ),
    );
  }
}

class _MovableItemCard extends StatelessWidget {
  const _MovableItemCard({
    super.key,
    required this.item,
    required this.sourceLocationId,
    required this.allColumns,
    required this.onMoveItem,
  });

  final SpoolOut item;
  final String sourceLocationId;
  final List<PrintingLocationColumn> allColumns;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;

  @override
  Widget build(BuildContext context) {
    final _ItemDragData dragData = _ItemDragData(
      itemId: item.id,
      sourceLocationId: sourceLocationId,
    );
    final Widget card = _ItemCard(
      item: item,
      sourceLocationId: sourceLocationId,
      allColumns: allColumns,
      onMoveItem: onMoveItem,
    );
    final Widget feedback = Material(
      color: Colors.transparent,
      child: SizedBox(
        width: 320,
        child: _ItemCard(
          item: item,
          sourceLocationId: sourceLocationId,
          allColumns: allColumns,
          onMoveItem: onMoveItem,
          isDragging: true,
        ),
      ),
    );

    if (_usesLongPressDrag(context)) {
      return LongPressDraggable<_ItemDragData>(
        data: dragData,
        feedback: feedback,
        childWhenDragging: Opacity(opacity: 0.45, child: card),
        child: card,
      );
    }

    return Draggable<_ItemDragData>(
      data: dragData,
      feedback: feedback,
      dragAnchorStrategy: pointerDragAnchorStrategy,
      childWhenDragging: Opacity(opacity: 0.45, child: card),
      child: card,
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({
    required this.item,
    required this.sourceLocationId,
    required this.allColumns,
    required this.onMoveItem,
    this.isDragging = false,
  });

  final SpoolOut item;
  final String sourceLocationId;
  final List<PrintingLocationColumn> allColumns;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;
  final bool isDragging;

  @override
  Widget build(BuildContext context) {
    final HoomiGlass g = context.glass;
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final String itemName = item.filament?.name ?? l10n.printingUnknownMaterial;
    final String typeName = item.filament?.type == 'bottle'
        ? l10n.printingItemTypeBottle
        : l10n.printingItemTypeFilament;
    final double remaining = _remainingFraction(item);
    final int remainingPercent = (remaining * 100).round();
    final bool isLowStock = remaining < _lowStockFraction;
    final String? filamentColorHex = item.filament?.colors.isNotEmpty == true
        ? item.filament!.colors.first
        : null;
    final Color displayColor = _parseHexColor(filamentColorHex, g.inkMuted);
    final List<PrintingLocationColumn> moveTargets = allColumns
        .where(
          (PrintingLocationColumn column) =>
              column.location.id != sourceLocationId,
        )
        .toList(growable: false);

    final Widget card = GlassCard(
      flat: !isDragging,
      padding: const EdgeInsets.all(10),
      onTap: () {
        context.push(Routes.printingSpoolDetail_(id: item.id));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: displayColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: g.hair, width: 2),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      itemName,
                      style: hText(context, 15, weight: FontWeight.w800),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: _microSpacing),
                    Text(
                      typeName,
                      style: hText(context, 13, color: g.inkSoft),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Tooltip(
                message: l10n.printingItemDragLabel(itemName),
                child: ExcludeSemantics(
                  child: Icon(Icons.drag_indicator, color: g.inkMuted),
                ),
              ),
              PopupMenuButton<String>(
                tooltip: l10n.printingItemMove,
                enabled: moveTargets.isNotEmpty,
                onSelected: (String targetLocationId) {
                  onMoveItem(item.id, sourceLocationId, targetLocationId);
                },
                itemBuilder: (BuildContext context) {
                  return moveTargets
                      .map((PrintingLocationColumn column) {
                        return PopupMenuItem<String>(
                          value: column.location.id,
                          child: Row(
                            children: <Widget>[
                              const Icon(Icons.drive_file_move_outline),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  l10n.printingItemMoveTo(column.location.name),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        );
                      })
                      .toList(growable: false);
                },
                icon: Icon(Icons.more_vert, color: g.inkMuted),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Wrap: the low-stock pill drops below the label in narrow
          // kanban columns instead of overflowing.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: _microSpacing,
            children: <Widget>[
              Text(
                l10n.printingRemaining(remainingPercent.toString()),
                style: hText(
                  context,
                  13,
                  weight: FontWeight.w700,
                  color: isLowStock ? g.danger.fg : g.inkSoft,
                ),
              ),
              if (isLowStock)
                HPill(label: l10n.printingLowStock, tone: HTone.danger),
            ],
          ),
          const SizedBox(height: 8),
          HBar(
            value: remaining,
            height: 7,
            // Danger hue when low, the module hue otherwise.
            hue: isLowStock ? 25 : HoomiModule.printing.hue,
            semanticLabel: l10n.printingRemaining(remainingPercent.toString()),
          ),
        ],
      ),
    );

    return Semantics(
      button: true,
      label: l10n.printingItemOpenDetails(itemName),
      child: card,
    );
  }
}

class _LocationCustomizationDialog extends StatefulWidget {
  const _LocationCustomizationDialog({
    required this.initialColorKey,
    required this.initialIconKey,
    required this.onSave,
  });

  final String? initialColorKey;
  final String? initialIconKey;
  final void Function(String? colorKey, String? iconKey) onSave;

  @override
  State<_LocationCustomizationDialog> createState() =>
      _LocationCustomizationDialogState();
}

class _LocationCustomizationDialogState
    extends State<_LocationCustomizationDialog> {
  late String? _selectedColorKey;
  late String? _selectedIconKey;

  @override
  void initState() {
    super.initState();
    _selectedColorKey = widget.initialColorKey;
    _selectedIconKey = widget.initialIconKey;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final List<MapEntry<String, MaterialColor>> colorEntries =
        _availableColorSwatches.entries.toList(growable: false);
    final List<MapEntry<String, IconData>> iconEntries = _availableIcons.entries
        .toList(growable: false);

    return AlertDialog(
      insetPadding: const EdgeInsets.all(16),
      title: Text(l10n.printingEditLocation),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _DialogSectionTitle(
                icon: Icons.palette_outlined,
                title: l10n.printingLocationColor,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List<Widget>.generate(colorEntries.length, (
                  int index,
                ) {
                  final MapEntry<String, MaterialColor> entry =
                      colorEntries[index];
                  final Color optionColor = _resolveMaterialColor(
                    context,
                    entry.value,
                  );
                  return _SelectableColorOption(
                    color: optionColor,
                    selected: _selectedColorKey == entry.key,
                    semanticsLabel: l10n.printingLocationColorOption(index + 1),
                    onTap: () {
                      setState(() {
                        _selectedColorKey = _selectedColorKey == entry.key
                            ? null
                            : entry.key;
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: _largeSpacing),
              _DialogSectionTitle(
                icon: Icons.category_outlined,
                title: l10n.printingLocationIcon,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List<Widget>.generate(iconEntries.length, (
                  int index,
                ) {
                  final MapEntry<String, IconData> entry = iconEntries[index];
                  return _SelectableIconOption(
                    icon: entry.value,
                    selected: _selectedIconKey == entry.key,
                    semanticsLabel: l10n.printingLocationIconOption(index + 1),
                    onTap: () {
                      setState(() {
                        _selectedIconKey = _selectedIconKey == entry.key
                            ? null
                            : entry.key;
                      });
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      actions: <Widget>[
        HButton.ghost(
          icon: Icons.restart_alt_rounded,
          label: l10n.printingLocationResetCustomization,
          onPressed: () {
            setState(() {
              _selectedColorKey = null;
              _selectedIconKey = null;
            });
          },
        ),
        HButton.ghost(
          label: l10n.cancel,
          onPressed: () => Navigator.of(context).pop(),
        ),
        HButton(
          label: l10n.save,
          onPressed: () {
            widget.onSave(_selectedColorKey, _selectedIconKey);
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}

class _DialogSectionTitle extends StatelessWidget {
  const _DialogSectionTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final HoomiGlass g = context.glass;
    return Row(
      children: <Widget>[
        Icon(icon, color: g.accentText),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: hText(context, 15, weight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}

class _SelectableColorOption extends StatelessWidget {
  const _SelectableColorOption({
    required this.color,
    required this.selected,
    required this.semanticsLabel,
    required this.onTap,
  });

  final Color color;
  final bool selected;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final HoomiGlass g = context.glass;
    final Color foreground =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? Colors.white
        : Colors.black;

    return Semantics(
      button: true,
      selected: selected,
      label: semanticsLabel,
      child: Tooltip(
        message: semanticsLabel,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? g.ink : g.hair,
                width: selected ? 3 : 1,
              ),
            ),
            alignment: Alignment.center,
            child: selected
                ? Icon(Icons.check_rounded, color: foreground)
                : null,
          ),
        ),
      ),
    );
  }
}

class _SelectableIconOption extends StatelessWidget {
  const _SelectableIconOption({
    required this.icon,
    required this.selected,
    required this.semanticsLabel,
    required this.onTap,
  });

  final IconData icon;
  final bool selected;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final HoomiGlass g = context.glass;

    return Semantics(
      button: true,
      selected: selected,
      label: semanticsLabel,
      child: Tooltip(
        message: semanticsLabel,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: selected ? g.accentSoft : g.field,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected ? g.accent : g.hair,
                width: selected ? 2 : 1,
              ),
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: selected ? g.accentText : g.inkMuted),
          ),
        ),
      ),
    );
  }
}

@immutable
class _ItemDragData {
  const _ItemDragData({required this.itemId, required this.sourceLocationId});

  final String itemId;
  final String sourceLocationId;
}

bool _usesLongPressDrag(BuildContext context) {
  if (kIsWeb) {
    return false;
  }

  switch (Theme.of(context).platform) {
    case TargetPlatform.android:
    case TargetPlatform.iOS:
    case TargetPlatform.fuchsia:
      return true;
    case TargetPlatform.linux:
    case TargetPlatform.macOS:
    case TargetPlatform.windows:
      return false;
  }
}

Color _resolveLocationColor(BuildContext context, String? colorKey) {
  final MaterialColor? swatch = _availableColorSwatches[colorKey];
  if (swatch == null) {
    return Theme.of(context).colorScheme.onSurfaceVariant;
  }
  return _resolveMaterialColor(context, swatch);
}

Color _resolveMaterialColor(BuildContext context, MaterialColor swatch) {
  final Brightness brightness = Theme.of(context).brightness;
  return brightness == Brightness.dark ? swatch.shade300 : swatch.shade700;
}

Color _parseHexColor(String? rawHex, Color fallback) {
  if (rawHex == null) {
    return fallback;
  }

  final String normalized = rawHex.trim().replaceAll('#', '');
  final String argb = normalized.length == 6 ? 'ff$normalized' : normalized;
  if (argb.length != 8) {
    return fallback;
  }

  final int? value = int.tryParse(argb, radix: 16);
  return value == null ? fallback : Color(value);
}
