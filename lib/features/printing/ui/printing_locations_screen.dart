import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_kanban_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_filter_sheet.dart';
import 'widgets/printing_list_enums.dart';

const double _maxScreenWidth = 1600;
const double _maxListContentWidth = 1280;
const double _wideHeaderBreakpoint = 840;
const double _mobileColumnWidthFactor = 0.88;
const double _desktopColumnWidthFactor = 0.34;
const double _minimumKanbanColumnWidth = 280;
const double _largeSpacing = 24;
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
    final HoomiDensity density = ref.watch(
      appearanceNotifierProvider.select((appearance) => appearance.density),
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
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxScreenWidth),
                child: Column(
                  children: <Widget>[
                    _LocationsHeader(
                      searchController: _searchController,
                      searchFocusNode: _searchFocusNode,
                      isListView: isListView,
                      isRefreshing: isRefreshing,
                      activeFilterCount: _activeFilterCount,
                      visibleLocationCount: filteredColumns.length,
                      visibleItemCount: visibleItemCount,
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
                    if (isRefreshing)
                      const LinearProgressIndicator(minHeight: 2),
                    Expanded(
                      child: _buildBody(
                        state: state,
                        controller: controller,
                        l10n: l10n,
                        density: density,
                        filteredColumns: filteredColumns,
                        isListView: isListView,
                      ),
                    ),
                  ],
                ),
              ),
            ),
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

  Widget _buildBody({
    required PrintingKanbanState state,
    required PrintingKanbanController controller,
    required AppLocalizations l10n,
    required HoomiDensity density,
    required List<PrintingLocationColumn> filteredColumns,
    required bool isListView,
  }) {
    final bool isInitialLoading =
        state.status == PrintingKanbanStatus.loading && state.columns.isEmpty;
    if (isInitialLoading) {
      return LoadingView(
        message: l10n.locationsLoading,
        semanticsLabel: l10n.locationsLoading,
      );
    }

    final bool isInitialFailure =
        state.status == PrintingKanbanStatus.failure && state.columns.isEmpty;
    if (isInitialFailure) {
      return ErrorView(
        message: l10n.locationsLoadError,
        retryLabel: l10n.locationsReloadAction,
        onRetry: controller.refresh,
      );
    }

    if (state.columns.isEmpty) {
      return _RefreshableEmptyBody(
        onRefresh: controller.refresh,
        child: EmptyStateView(
          icon: Icons.location_off_outlined,
          title: l10n.printingLocationsEmptyTitle,
          subtitle: l10n.printingLocationsEmptyDescription,
          action: FilledButton.icon(
            onPressed: controller.refresh,
            icon: const Icon(Icons.refresh),
            label: Text(l10n.locationsReloadAction),
          ),
        ),
      );
    }

    final bool hasNoFilteredResults = filteredColumns.isEmpty;
    final bool hasPartialFailure =
        state.status == PrintingKanbanStatus.failure &&
        state.columns.isNotEmpty;

    return Column(
      children: <Widget>[
        if (hasPartialFailure)
          _PartialErrorBanner(
            message: l10n.printingLocationsPartialLoadError,
            retryLabel: l10n.locationsReloadAction,
            onRetry: controller.refresh,
          ),
        Expanded(
          child: hasNoFilteredResults
              ? _RefreshableEmptyBody(
                  onRefresh: controller.refresh,
                  child: EmptyStateView(
                    icon: Icons.search_off_outlined,
                    title: l10n.printingLocationsNoResultsTitle,
                    subtitle: l10n.printingLocationsNoResultsDescription,
                    action: FilledButton.tonalIcon(
                      onPressed: _clearSearchAndFilters,
                      icon: const Icon(Icons.filter_alt_off_outlined),
                      label: Text(l10n.printingLocationsClearFilters),
                    ),
                  ),
                )
              : _LocationsBoard(
                  columns: filteredColumns,
                  allColumns: state.columns,
                  isListView: isListView,
                  canReorder: !_hasQuery && !_hasStructuredFilters,
                  density: density,
                  onRefresh: controller.refresh,
                  onReorder: controller.reorderColumns,
                  onMoveItem:
                      (String itemId, String sourceId, String targetId) async {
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
        ),
      ],
    );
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

class _LocationsHeader extends StatelessWidget {
  const _LocationsHeader({
    required this.searchController,
    required this.searchFocusNode,
    required this.isListView,
    required this.isRefreshing,
    required this.activeFilterCount,
    required this.visibleLocationCount,
    required this.visibleItemCount,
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
  final bool hasStructuredFilters;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final Future<void> Function() onRefresh;
  final VoidCallback onOpenFilters;
  final VoidCallback onClearFilters;
  final ValueChanged<bool> onChangeViewMode;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final TextTheme textTheme = theme.textTheme;
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return Material(
      color: colorScheme.surface,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.sm,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isWide = constraints.maxWidth >= _wideHeaderBreakpoint;

            final Widget search = Semantics(
              textField: true,
              label: l10n.printingLocationsSearchLabel,
              child: TextField(
                controller: searchController,
                focusNode: searchFocusNode,
                onChanged: onSearchChanged,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  labelText: l10n.printingLocationsSearchLabel,
                  hintText: l10n.printingLocationsSearchHint,
                  prefixIcon: const Icon(Icons.search_outlined),
                  suffixIcon:
                      searchController.text.isNotEmpty ||
                          searchFocusNode.hasFocus
                      ? IconButton(
                          tooltip: l10n.printingLocationsClearSearch,
                          onPressed: onClearSearch,
                          icon: const Icon(Icons.close),
                        )
                      : null,
                  filled: true,
                  fillColor: colorScheme.surfaceContainerHigh,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                    borderSide: BorderSide(color: colorScheme.outlineVariant),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                    borderSide: BorderSide(
                      color: colorScheme.primary,
                      width: 2,
                    ),
                  ),
                ),
              ),
            );

            final Widget controls = Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                _FilterButton(
                  activeFilterCount: activeFilterCount,
                  onPressed: onOpenFilters,
                ),
                _ViewModeControl(
                  isListView: isListView,
                  onChanged: onChangeViewMode,
                ),
              ],
            );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // No back button here: the shell AppBar
                    // (show_back_button) already provides one.
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              l10n.printingLocationsTitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.headlineMedium?.copyWith(
                                color: colorScheme.onSurface,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.printingLocationsRefresh,
                      onPressed: isRefreshing ? null : () => onRefresh(),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                if (isWide)
                  Row(
                    children: <Widget>[
                      Expanded(child: search),
                      const SizedBox(width: HoomiSpacing.sm),
                      controls,
                    ],
                  )
                else ...<Widget>[
                  search,
                  const SizedBox(height: HoomiSpacing.sm),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: controls,
                  ),
                ],
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    if (hasStructuredFilters)
                      TextButton.icon(
                        onPressed: onClearFilters,
                        icon: const Icon(Icons.filter_alt_off_outlined),
                        label: Text(l10n.printingLocationsClearFilters),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({
    required this.activeFilterCount,
    required this.onPressed,
  });

  final int activeFilterCount;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final String tooltip = activeFilterCount > 0
        ? l10n.printingLocationsFilterCount(activeFilterCount)
        : l10n.printingKanbanFilter;

    return Tooltip(
      message: tooltip,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          IconButton.filledTonal(
            tooltip: tooltip,
            onPressed: onPressed,
            icon: const Icon(Icons.tune_outlined),
          ),
          if (activeFilterCount > 0)
            PositionedDirectional(
              top: -2,
              end: -2,
              child: Semantics(
                label: l10n.printingLocationsFilterCount(activeFilterCount),
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 20,
                    minHeight: 20,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: colorScheme.surface, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$activeFilterCount',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ViewModeControl extends StatelessWidget {
  const _ViewModeControl({required this.isListView, required this.onChanged});

  final bool isListView;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return Material(
      color: colorScheme.surfaceContainerHigh,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _ViewModeButton(
            selected: isListView,
            tooltip: l10n.printingViewList,
            icon: Icons.view_list_outlined,
            onPressed: () => onChanged(true),
          ),
          _ViewModeButton(
            selected: !isListView,
            tooltip: l10n.printingViewKanban,
            icon: Icons.view_kanban_outlined,
            onPressed: () => onChanged(false),
          ),
        ],
      ),
    );
  }
}

class _ViewModeButton extends StatelessWidget {
  const _ViewModeButton({
    required this.selected,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final bool selected;
  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      selected: selected,
      button: true,
      label: tooltip,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: selected
              ? colorScheme.primaryContainer
              : Colors.transparent,
          foregroundColor: selected
              ? colorScheme.onPrimaryContainer
              : colorScheme.onSurfaceVariant,
          minimumSize: const Size(48, 48),
        ),
        icon: Icon(icon),
      ),
    );
  }
}

class _PartialErrorBanner extends StatelessWidget {
  const _PartialErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: Material(
        color: colorScheme.errorContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Row(
            children: <Widget>[
              Icon(Icons.warning_amber_rounded, color: colorScheme.error),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onErrorContainer,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              TextButton.icon(
                onPressed: () => onRetry(),
                icon: const Icon(Icons.refresh),
                label: Text(retryLabel),
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.onErrorContainer,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RefreshableEmptyBody extends StatelessWidget {
  const _RefreshableEmptyBody({required this.onRefresh, required this.child});

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return RefreshIndicator(
          onRefresh: onRefresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(_largeSpacing),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: (constraints.maxHeight - (_largeSpacing * 2))
                    .clamp(0.0, double.infinity)
                    .toDouble(),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LocationsBoard extends StatelessWidget {
  const _LocationsBoard({
    required this.columns,
    required this.allColumns,
    required this.isListView,
    required this.canReorder,
    required this.density,
    required this.onRefresh,
    required this.onReorder,
    required this.onMoveItem,
    required this.onEditLocation,
  });

  final List<PrintingLocationColumn> columns;
  final List<PrintingLocationColumn> allColumns;
  final bool isListView;
  final bool canReorder;
  final HoomiDensity density;
  final Future<void> Function() onRefresh;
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
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              0,
              HoomiSpacing.md,
              HoomiSpacing.md,
            ),
            child: _LocationSection(
              index: index,
              column: column,
              allColumns: allColumns,
              isKanban: false,
              isReorderable: canReorder,
              density: density,
              onMoveItem: onMoveItem,
              onEditLocation: () => onEditLocation(column),
            ),
          ),
        ),
      );
    }

    final Widget list = canReorder
        ? ReorderableListView.builder(
            padding: const EdgeInsets.only(top: HoomiSpacing.sm),
            physics: const AlwaysScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: columns.length,
            onReorder: onReorder,
            itemBuilder: buildColumn,
          )
        : ListView.builder(
            padding: const EdgeInsets.only(top: HoomiSpacing.sm),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: columns.length,
            itemBuilder: buildColumn,
          );

    return RefreshIndicator(onRefresh: onRefresh, child: list);
  }

  Widget _buildKanbanBoard(BuildContext context) {
    return LayoutBuilder(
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
            padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.md),
            child: SizedBox(
              width: columnWidth,
              child: _LocationSection(
                index: index,
                column: column,
                allColumns: allColumns,
                isKanban: true,
                isReorderable: canReorder,
                density: density,
                onMoveItem: onMoveItem,
                onEditLocation: () => onEditLocation(column),
              ),
            ),
          );
        }

        final Widget horizontalBoard = canReorder
            ? ReorderableListView.builder(
                scrollDirection: Axis.horizontal,
                // ReorderableListView only takes EdgeInsets; resolve for RTL.
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiSpacing.md,
                  HoomiSpacing.sm,
                  0,
                  HoomiSpacing.md,
                ).resolve(Directionality.of(context)),
                buildDefaultDragHandles: false,
                itemCount: columns.length,
                onReorder: onReorder,
                itemBuilder: buildColumn,
              )
            : ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiSpacing.md,
                  HoomiSpacing.sm,
                  0,
                  HoomiSpacing.md,
                ),
                itemCount: columns.length,
                itemBuilder: buildColumn,
              );

        return RefreshIndicator(
          onRefresh: onRefresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: constraints.maxHeight,
              child: horizontalBoard,
            ),
          ),
        );
      },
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
    required this.density,
    required this.onMoveItem,
    required this.onEditLocation,
  });

  final int index;
  final PrintingLocationColumn column;
  final List<PrintingLocationColumn> allColumns;
  final bool isKanban;
  final bool isReorderable;
  final HoomiDensity density;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;
  final VoidCallback onEditLocation;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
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

            return AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              curve: Curves.easeOutCubic,
              decoration: BoxDecoration(
                color: isDropTargetActive
                    ? colorScheme.primaryContainer.withValues(alpha: 0.72)
                    : colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                border: Border.all(
                  color: isDropTargetActive
                      ? colorScheme.primary
                      : colorScheme.outlineVariant,
                  width: isDropTargetActive ? 2 : 1,
                ),
                boxShadow: isDropTargetActive
                    ? <BoxShadow>[
                        BoxShadow(
                          color: colorScheme.shadow.withValues(alpha: 0.12),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ]
                    : const <BoxShadow>[],
              ),
              clipBehavior: Clip.antiAlias,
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
                  Divider(height: 1, color: colorScheme.outlineVariant),
                  if (isKanban)
                    Expanded(
                      child: _KanbanLocationItems(
                        items: column.spools,
                        sourceLocationId: column.location.id,
                        allColumns: allColumns,
                        density: density,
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
                      density: density,
                      onMoveItem: onMoveItem,
                    ),
                ],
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
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    // In a narrow kanban column (≥280 px) drag handle + icon tile + count +
    // edit left the name ~70 px, wrapping German names letter by letter.
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool showIconTile =
            constraints.maxWidth >= 340 &&
            MediaQuery.textScalerOf(context).scale(16) <= 20;
        return Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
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
                        child: Icon(
                          Icons.drag_indicator,
                          color: colorScheme.onSurfaceVariant,
                        ),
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
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: HoomiSpacing.sm),
              ] else ...<Widget>[
                Icon(icon, color: color, size: 20),
                const SizedBox(width: HoomiSpacing.xs),
              ],
              Expanded(
                child: Text(
                  name,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Semantics(
                label: l10n.printingLocationItemCount(itemCount),
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 34,
                    minHeight: 30,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$itemCount',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.printingLocationEditTooltip(name),
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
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
    required this.density,
    required this.onMoveItem,
  });

  final List<SpoolOut> items;
  final String sourceLocationId;
  final List<PrintingLocationColumn> allColumns;
  final HoomiDensity density;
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
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      itemCount: items.length,
      separatorBuilder: (BuildContext context, int index) =>
          SizedBox(height: density.gap),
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
    required this.density,
    required this.onMoveItem,
  });

  final List<SpoolOut> items;
  final String sourceLocationId;
  final List<PrintingLocationColumn> allColumns;
  final HoomiDensity density;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final int columnCount = constraints.maxWidth >= 1040
              ? 3
              : constraints.maxWidth >= 680
              ? 2
              : 1;
          final double totalGap = density.gap * (columnCount - 1);
          final double itemWidth =
              (constraints.maxWidth - totalGap) / columnCount;

          return Wrap(
            spacing: density.gap,
            runSpacing: density.gap,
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
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(_largeSpacing),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.move_down_outlined,
              color: colorScheme.onSurfaceVariant,
              size: 32,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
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
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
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
    final Color displayColor = _parseHexColor(
      filamentColorHex,
      colorScheme.onSurfaceVariant,
    );
    final List<PrintingLocationColumn> moveTargets = allColumns
        .where(
          (PrintingLocationColumn column) =>
              column.location.id != sourceLocationId,
        )
        .toList(growable: false);

    final Widget card = HoomiCard(
      style: isDragging ? HoomiCardStyle.elevated : HoomiCardStyle.outlined,
      padding: const EdgeInsets.all(HoomiSpacing.sm),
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
                  border: Border.all(
                    color: colorScheme.outlineVariant,
                    width: 2,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      itemName,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: _microSpacing),
                    Text(
                      typeName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Tooltip(
                message: l10n.printingItemDragLabel(itemName),
                child: ExcludeSemantics(
                  child: Icon(
                    Icons.drag_indicator,
                    color: colorScheme.onSurfaceVariant,
                  ),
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
                              const SizedBox(width: HoomiSpacing.sm),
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
                icon: const Icon(Icons.more_vert),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          // Wrap: the low-stock chip drops below the label in narrow
          // kanban columns instead of overflowing.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: HoomiSpacing.xs,
            runSpacing: _microSpacing,
            children: <Widget>[
              Text(
                l10n.printingRemaining(remainingPercent.toString()),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: isLowStock
                      ? colorScheme.error
                      : colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (isLowStock)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.xs,
                    vertical: _microSpacing,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l10n.printingLowStock,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.onErrorContainer,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: remaining,
              minHeight: 7,
              backgroundColor: colorScheme.surfaceContainerHighest,
              color: isLowStock ? colorScheme.error : colorScheme.primary,
              semanticsLabel: l10n.printingRemaining(
                remainingPercent.toString(),
              ),
            ),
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
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final List<MapEntry<String, MaterialColor>> colorEntries =
        _availableColorSwatches.entries.toList(growable: false);
    final List<MapEntry<String, IconData>> iconEntries = _availableIcons.entries
        .toList(growable: false);

    return AlertDialog(
      backgroundColor: colorScheme.surfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(HoomiSpacing.md),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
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
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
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
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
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
        TextButton.icon(
          onPressed: () {
            setState(() {
              _selectedColorKey = null;
              _selectedIconKey = null;
            });
          },
          icon: const Icon(Icons.restart_alt),
          label: Text(l10n.printingLocationResetCustomization),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            widget.onSave(_selectedColorKey, _selectedIconKey);
            Navigator.of(context).pop();
          },
          child: Text(l10n.save),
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
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        Icon(icon, color: colorScheme.primary),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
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
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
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
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected
                    ? colorScheme.onSurface
                    : colorScheme.outlineVariant,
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
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: selected,
      label: semanticsLabel,
      child: Tooltip(
        message: semanticsLabel,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: selected
                  ? colorScheme.primaryContainer
                  : colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              border: Border.all(
                color: selected
                    ? colorScheme.primary
                    : colorScheme.outlineVariant,
                width: selected ? 2 : 1,
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              icon,
              color: selected
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onSurfaceVariant,
            ),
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
