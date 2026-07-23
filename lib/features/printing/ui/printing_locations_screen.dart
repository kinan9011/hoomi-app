import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_kanban_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_filter_sheet.dart';
import 'widgets/printing_list_enums.dart';

const Map<String, IconData> _availableIcons = {
  'location_on': Icons.location_on,
  'inventory': Icons.inventory,
  'archive': Icons.archive,
  'print': Icons.print,
  'home': Icons.home,
  'business': Icons.business,
  'kitchen': Icons.kitchen,
  'garage': Icons.garage,
  'weekend': Icons.weekend,
  'work': Icons.work,
};

const Map<String, Color> _availableColors = {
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

  Future<void> _showFilterSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingFilterSheet(
        initialType: _filterType,
        initialStock: _filterStock,
        onApply: (type, stock) {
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
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingKanbanControllerProvider);
    final controller = ref.read(printingKanbanControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    final isListView = state.viewMode == 'list';

    final activeFilterCount = [
      _filterType != PrintingFilterType.all,
      _filterStock != PrintingStockFilter.all,
    ].where((v) => v).length;

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                0,
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: colors.ink),
                    onPressed: () => context.pop(),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      decoration: InputDecoration(
                        hintText: l10n.printingLocationsTitle,
                        prefixIcon: const Icon(Icons.search_outlined),
                        suffixIcon: _searchFocusNode.hasFocus || _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  if (_searchController.text.isNotEmpty) {
                                    _searchController.clear();
                                  } else {
                                    _searchFocusNode.unfocus();
                                  }
                                  setState(() {});
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: colors.surfaceAlt,
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    child: _searchFocusNode.hasFocus
                        ? const SizedBox(width: 0)
                        : SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const NeverScrollableScrollPhysics(),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(width: HoomiSpacing.xs),
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.tune_outlined),
                                      tooltip: l10n.printingKanbanFilter,
                                      onPressed: () => _showFilterSheet(context),
                                    ),
                                    if (activeFilterCount > 0)
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: Container(
                                          width: 16,
                                          height: 16,
                                          decoration: BoxDecoration(
                                            color: colors.accent,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Center(
                                            child: Text(
                                              '$activeFilterCount',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w700,
                                                color: colors.accentInk,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                IconButton(
                                  icon: Icon(isListView ? Icons.view_kanban : Icons.view_list),
                                  tooltip: isListView ? l10n.printingViewKanban : l10n.printingViewList,
                                  onPressed: () {
                                    controller.setViewMode(isListView ? 'kanban' : 'list');
                                  },
                                ),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.refresh,
                child: _buildBody(state, controller, l10n, colors, density),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    PrintingKanbanState state,
    PrintingKanbanController controller,
    AppLocalizations l10n,
    HoomiColors colors,
    HoomiDensity density,
  ) {
    if (state.status == PrintingKanbanStatus.loading && state.columns.isEmpty) {
      return LoadingView(
        message: l10n.locationsLoading,
        semanticsLabel: l10n.locationsLoading,
      );
    }

    if (state.status == PrintingKanbanStatus.failure && state.columns.isEmpty) {
      return ErrorView(
        message: l10n.locationsLoadError,
        retryLabel: l10n.locationsReloadAction,
        onRetry: controller.refresh,
      );
    }

    if (state.columns.isEmpty) {
      return EmptyStateView(
        icon: Icons.place_outlined,
        title: l10n.printingLocationPickerEmpty,
        subtitle: l10n.printingLocationPickerEmpty,
        action: FilledButton(
          onPressed: controller.refresh,
          child: Text(l10n.locationsReloadAction),
        ),
      );
    }

    final query = _searchController.text.trim().toLowerCase();
    
    bool itemFilter(SpoolOut item) {
      if (query.isNotEmpty && !(item.filament?.name ?? '').toLowerCase().contains(query)) return false;
      if (_filterType == PrintingFilterType.spools && item.filament?.type != 'filament') return false;
      if (_filterType == PrintingFilterType.bottles && item.filament?.type != 'bottle') return false;
      if (_filterStock == PrintingStockFilter.low && item.percentRemaining > 0.10) return false;
      return true;
    }

    final filteredColumns = state.columns.map((col) {
      return col.copyWith(spools: col.spools.where(itemFilter).toList());
    }).where((col) {
      if (col.spools.isNotEmpty) return true;
      if (query.isEmpty && _filterType == PrintingFilterType.all && _filterStock == PrintingStockFilter.all) return true;
      if (query.isNotEmpty && col.location.name.toLowerCase().contains(query) && _filterType == PrintingFilterType.all && _filterStock == PrintingStockFilter.all) return true;
      return false;
    }).toList();

    final isListView = state.viewMode == 'list';

    return LayoutBuilder(
      builder: (context, constraints) {
        if (query.isEmpty && _filterType == PrintingFilterType.all && _filterStock == PrintingStockFilter.all) {
          return ReorderableListView(
            scrollDirection: isListView ? Axis.vertical : Axis.horizontal,
            padding: EdgeInsets.all(HoomiSpacing.md),
            buildDefaultDragHandles: false,
            onReorder: (oldIndex, newIndex) {
              controller.reorderColumns(oldIndex, newIndex);
            },
            children: [
              for (int i = 0; i < filteredColumns.length; i++)
                isListView
                    ? _ListSection(
                        key: ValueKey(filteredColumns[i].location.id),
                        index: i,
                        column: filteredColumns[i],
                        colors: colors,
                        density: density,
                        l10n: l10n,
                        onMoveItem: controller.moveItem,
                        onEditLocation: () => _showCustomizationDialog(
                          context,
                          filteredColumns[i],
                          controller,
                          l10n,
                          colors,
                        ),
                      )
                    : _KanbanColumn(
                        key: ValueKey(filteredColumns[i].location.id),
                        index: i,
                        column: filteredColumns[i],
                        colors: colors,
                        density: density,
                        l10n: l10n,
                        onMoveItem: controller.moveItem,
                        onEditLocation: () => _showCustomizationDialog(
                          context,
                          filteredColumns[i],
                          controller,
                          l10n,
                          colors,
                        ),
                      ),
            ],
          );
        }

        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: isListView
              ? Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int i = 0; i < filteredColumns.length; i++)
                        _ListSection(
                          key: ValueKey(filteredColumns[i].location.id),
                          index: -1,
                          column: filteredColumns[i],
                          colors: colors,
                          density: density,
                          l10n: l10n,
                          onMoveItem: controller.moveItem,
                          onEditLocation: () => _showCustomizationDialog(
                            context,
                            filteredColumns[i],
                            controller,
                            l10n,
                            colors,
                          ),
                        ),
                    ],
                  ),
                )
              : ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                    maxHeight: constraints.maxHeight,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.all(HoomiSpacing.md),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (int i = 0; i < filteredColumns.length; i++)
                          _KanbanColumn(
                            key: ValueKey(filteredColumns[i].location.id),
                            index: -1,
                            column: filteredColumns[i],
                            colors: colors,
                            density: density,
                            l10n: l10n,
                            onMoveItem: controller.moveItem,
                            onEditLocation: () => _showCustomizationDialog(
                              context,
                              filteredColumns[i],
                              controller,
                              l10n,
                              colors,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Future<void> _showCustomizationDialog(
    BuildContext context,
    PrintingLocationColumn column,
    PrintingKanbanController controller,
    AppLocalizations l10n,
    HoomiColors colors,
  ) async {
    String? selectedColor = column.localColorHex;
    String? selectedIcon = column.localIconName;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: colors.surface,
              title: Text(
                l10n.printingEditLocation,
                style: TextStyle(color: colors.ink),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.printingLocationColor,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _availableColors.entries.map((e) {
                        final isSelected = selectedColor == e.key;
                        return InkWell(
                          onTap: () => setState(
                            () => selectedColor = isSelected ? null : e.key,
                          ),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: e.value,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? colors.ink
                                    : Colors.transparent,
                                width: 3,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.printingLocationIcon,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _availableIcons.entries.map((e) {
                        final isSelected = selectedIcon == e.key;
                        return InkWell(
                          onTap: () => setState(
                            () => selectedIcon = isSelected ? null : e.key,
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? colors.bgRaised
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              e.value,
                              color: isSelected ? colors.ink : colors.inkMuted,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    l10n.cancel,
                    style: TextStyle(color: colors.inkMuted),
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    controller.setLocationCustomizations(
                      column.location.id,
                      selectedColor,
                      selectedIcon,
                    );
                    context.pop();
                  },
                  child: Text(l10n.save),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _ListSection extends StatelessWidget {
  const _ListSection({
    super.key,
    required this.index,
    required this.column,
    required this.colors,
    required this.density,
    required this.l10n,
    required this.onMoveItem,
    required this.onEditLocation,
  });

  final int index;
  final PrintingLocationColumn column;
  final HoomiColors colors;
  final HoomiDensity density;
  final AppLocalizations l10n;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;
  final VoidCallback onEditLocation;

  @override
  Widget build(BuildContext context) {
    final filteredItems = column.spools;

    final locationColor =
        _availableColors[column.localColorHex] ?? colors.inkMuted;
    final locationIcon =
        _availableIcons[column.localIconName] ?? Icons.location_on;

    return DragTarget<Map<String, String>>(
      onWillAcceptWithDetails: (details) {
        return details.data['sourceId'] != column.location.id;
      },
      onAcceptWithDetails: (details) {
        onMoveItem(
          details.data['itemId']!,
          details.data['sourceId']!,
          column.location.id,
        );
      },
      builder: (context, candidateData, rejectedData) {
        final isHovered = candidateData.isNotEmpty;
        return Container(
          margin: EdgeInsets.only(bottom: HoomiSpacing.md),
          decoration: BoxDecoration(
            color: isHovered
                ? colors.bgRaised.withValues(alpha: 0.8)
                : colors.bgRaised,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            border: Border.all(
              color: isHovered ? colors.accent : colors.hairlineSoft,
              width: isHovered ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.all(HoomiSpacing.md),
                child: Row(
                  children: [
                    if (index >= 0)
                      ReorderableDragStartListener(
                        index: index,
                        child: MouseRegion(
                          cursor: SystemMouseCursors.grab,
                          child: Icon(
                            Icons.drag_indicator,
                            size: 20,
                            color: colors.inkMuted,
                          ),
                        ),
                      ),
                    if (index >= 0) SizedBox(width: HoomiSpacing.xs),
                    Icon(locationIcon, size: 20, color: locationColor),
                    SizedBox(width: HoomiSpacing.xs),
                    Expanded(
                      child: Text(
                        column.location.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: colors.ink,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusXs,
                        ),
                      ),
                      child: Text(
                        '${filteredItems.length}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colors.inkMuted,
                        ),
                      ),
                    ),
                    SizedBox(width: HoomiSpacing.xs),
                    IconButton(
                      icon: Icon(Icons.edit, size: 18, color: colors.inkMuted),
                      onPressed: onEditLocation,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              if (filteredItems.isNotEmpty) ...[
                Divider(height: 1, color: colors.hairlineSoft),
                Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final cardWidth = constraints.maxWidth < 400
                          ? constraints.maxWidth
                          : 320.0;
                      return Wrap(
                        spacing: HoomiSpacing.md,
                        runSpacing: HoomiSpacing.md,
                        children: filteredItems.map((item) {
                          return SizedBox(
                            width: cardWidth,
                            child: Draggable<Map<String, String>>(
                              data: {
                                'itemId': item.id,
                                'sourceId': column.location.id,
                              },
                              feedback: Material(
                                color: Colors.transparent,
                                child: _ItemCard(
                                  item: item,
                                  colors: colors,
                                  l10n: l10n,
                                  isDragging: true,
                                ),
                              ),
                              childWhenDragging: Opacity(
                                opacity: 0.5,
                                child: _ItemCard(
                                  item: item,
                                  colors: colors,
                                  l10n: l10n,
                                ),
                              ),
                              child: _ItemCard(
                                item: item,
                                colors: colors,
                                l10n: l10n,
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _KanbanColumn extends StatelessWidget {
  const _KanbanColumn({
    super.key,
    required this.index,
    required this.column,
    required this.colors,
    required this.density,
    required this.l10n,
    required this.onMoveItem,
    required this.onEditLocation,
  });

  final int index;
  final PrintingLocationColumn column;
  final HoomiColors colors;
  final HoomiDensity density;
  final AppLocalizations l10n;
  final void Function(String itemId, String sourceId, String targetId)
  onMoveItem;
  final VoidCallback onEditLocation;

  @override
  Widget build(BuildContext context) {
    final filteredItems = column.spools;

    final locationColor =
        _availableColors[column.localColorHex] ?? colors.inkMuted;
    final locationIcon =
        _availableIcons[column.localIconName] ?? Icons.location_on;

    return DragTarget<Map<String, String>>(
      onWillAcceptWithDetails: (details) {
        return details.data['sourceId'] != column.location.id;
      },
      onAcceptWithDetails: (details) {
        onMoveItem(
          details.data['itemId']!,
          details.data['sourceId']!,
          column.location.id,
        );
      },
      builder: (context, candidateData, rejectedData) {
        final isHovered = candidateData.isNotEmpty;
        return Container(
          width: 320,
          margin: EdgeInsets.only(right: HoomiSpacing.md),
          decoration: BoxDecoration(
            color: isHovered
                ? colors.bgRaised.withValues(alpha: 0.8)
                : colors.bgRaised,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            border: Border.all(
              color: isHovered ? colors.accent : colors.hairlineSoft,
              width: isHovered ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.all(HoomiSpacing.md),
                child: Row(
                  children: [
                    if (index >= 0)
                      ReorderableDragStartListener(
                        index: index,
                        child: MouseRegion(
                          cursor: SystemMouseCursors.grab,
                          child: Icon(
                            Icons.drag_indicator,
                            size: 20,
                            color: colors.inkMuted,
                          ),
                        ),
                      ),
                    if (index >= 0) SizedBox(width: HoomiSpacing.xs),
                    Icon(locationIcon, size: 20, color: locationColor),
                    SizedBox(width: HoomiSpacing.xs),
                    Expanded(
                      child: Text(
                        column.location.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: colors.ink,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusXs,
                        ),
                      ),
                      child: Text(
                        '${filteredItems.length}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colors.inkMuted,
                        ),
                      ),
                    ),
                    SizedBox(width: HoomiSpacing.xs),
                    IconButton(
                      icon: Icon(Icons.edit, size: 18, color: colors.inkMuted),
                      onPressed: onEditLocation,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: colors.hairlineSoft),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  itemCount: filteredItems.length,
                  separatorBuilder: (_, _) => SizedBox(height: density.gap),
                  itemBuilder: (context, index) {
                    final item = filteredItems[index];
                    return Draggable<Map<String, String>>(
                      data: {'itemId': item.id, 'sourceId': column.location.id},
                      feedback: Material(
                        color: Colors.transparent,
                        child: _ItemCard(
                          item: item,
                          colors: colors,
                          l10n: l10n,
                          isDragging: true,
                        ),
                      ),
                      childWhenDragging: Opacity(
                        opacity: 0.5,
                        child: _ItemCard(
                          item: item,
                          colors: colors,
                          l10n: l10n,
                        ),
                      ),
                      child: _ItemCard(item: item, colors: colors, l10n: l10n),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({
    required this.item,
    required this.colors,
    required this.l10n,
    this.isDragging = false,
  });

  final SpoolOut item;
  final HoomiColors colors;
  final AppLocalizations l10n;
  final bool isDragging;

  @override
  Widget build(BuildContext context) {
    final filamentColorHex = item.filament?.colors.isNotEmpty == true
        ? item.filament!.colors.first
        : null;
    final displayColor = _parseColor(filamentColorHex);
    final typeName = item.filament?.type == 'bottle'
        ? l10n.printingItemTypeBottle
        : l10n.printingItemTypeFilament;
    final remainingPct = (item.percentRemaining * 100).round();

    return Container(
      width: isDragging ? 288 : null,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
        boxShadow: isDragging
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          onTap: () {
            context.push('/items/${item.id}');
          },
          child: Padding(
            padding: EdgeInsets.all(HoomiSpacing.md),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: displayColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.hairlineSoft),
                  ),
                ),
                SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.filament?.name ?? l10n.printingUnknownMaterial,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: colors.ink,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            typeName,
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.inkMuted,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: colors.inkMuted,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.printingRemaining(remainingPct.toString()),
                            style: TextStyle(
                              fontSize: 12,
                              color: remainingPct < 20
                                  ? colors.danger
                                  : colors.inkMuted,
                              fontWeight: remainingPct < 20
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(Icons.drag_indicator, size: 16, color: colors.inkMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _parseColor(String? hex) {
    if (hex == null || hex.isEmpty) return colors.inkMuted;
    try {
      final buffer = StringBuffer();
      if (hex.length == 6 || hex.length == 7) buffer.write('ff');
      buffer.write(hex.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return colors.inkMuted;
    }
  }
}
