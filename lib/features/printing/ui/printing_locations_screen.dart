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
import '../../locations/models/location_models.dart';

class PrintingLocationsScreen extends ConsumerStatefulWidget {
  const PrintingLocationsScreen({super.key});

  @override
  ConsumerState<PrintingLocationsScreen> createState() =>
      _PrintingLocationsScreenState();
}

class _PrintingLocationsScreenState
    extends ConsumerState<PrintingLocationsScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingKanbanControllerProvider);
    final controller = ref.read(printingKanbanControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: Text(
          l10n.printingLocationsTitle,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: colors.ink,
          ),
        ),
        backgroundColor: colors.bgRaised,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.ink),
          onPressed: () => context.pop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: l10n.printingKanbanSearchHint,
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: colors.surface,
                      contentPadding: EdgeInsets.zero,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                        borderSide: BorderSide(color: colors.hairlineSoft),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                        borderSide: BorderSide(color: colors.hairlineSoft),
                      ),
                    ),
                    onChanged: (val) => setState(() => _searchQuery = val),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                IconButton.filledTonal(
                  onPressed: () {
                    // Open filter sheet if necessary
                  },
                  icon: const Icon(Icons.filter_list),
                  tooltip: l10n.printingKanbanFilter,
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: _buildBody(state, controller, l10n, colors, density),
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
    if (state.status == PrintingKanbanStatus.loading &&
        state.locations.isEmpty) {
      return LoadingView(
        message: l10n.locationsLoading,
        semanticsLabel: l10n.locationsLoading,
      );
    }

    if (state.status == PrintingKanbanStatus.failure &&
        state.locations.isEmpty) {
      return ErrorView(
        message: l10n.locationsLoadError,
        retryLabel: l10n.locationsReloadAction,
        onRetry: controller.refresh,
      );
    }

    if (state.locations.isEmpty) {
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

    final query = _searchQuery.toLowerCase();
    final filteredLocations = state.locations.where((loc) {
      if (query.isEmpty) return true;
      if (loc.name.toLowerCase().contains(query)) return true;
      return loc.items.any((item) => item.name.toLowerCase().contains(query));
    }).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        if (query.isEmpty) {
          return ReorderableListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.all(HoomiSpacing.md),
            buildDefaultDragHandles: false,
            onReorder: (oldIndex, newIndex) {
              controller.reorderColumns(oldIndex, newIndex);
            },
            children: [
              for (int i = 0; i < filteredLocations.length; i++)
                _KanbanColumn(
                  key: ValueKey(filteredLocations[i].id),
                  index: i,
                  location: filteredLocations[i],
                  searchQuery: query,
                  colors: colors,
                  density: density,
                  onMoveItem: (itemId, sourceId, targetId) {
                    controller.moveItem(itemId, sourceId, targetId);
                  },
                ),
            ],
          );
        }

        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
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
                  for (int i = 0; i < filteredLocations.length; i++)
                    _KanbanColumn(
                      key: ValueKey(filteredLocations[i].id),
                      index: -1,
                      location: filteredLocations[i],
                      searchQuery: query,
                      colors: colors,
                      density: density,
                      onMoveItem: (itemId, sourceId, targetId) {
                        controller.moveItem(itemId, sourceId, targetId);
                      },
                    ),
                ],
              ),
            ),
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
    required this.location,
    required this.searchQuery,
    required this.colors,
    required this.density,
    required this.onMoveItem,
  });

  final int index;
  final LocationTreeNode location;
  final String searchQuery;
  final HoomiColors colors;
  final HoomiDensity density;
  final void Function(String itemId, String sourceId, String targetId) onMoveItem;

  @override
  Widget build(BuildContext context) {
    final filteredItems = location.items.where((item) {
      if (searchQuery.isEmpty) return true;
      return item.name.toLowerCase().contains(searchQuery);
    }).toList();

    return DragTarget<Map<String, String>>(
      onWillAcceptWithDetails: (details) {
        final data = details.data;
        return data['sourceId'] != location.id;
      },
      onAcceptWithDetails: (details) {
        final data = details.data;
        onMoveItem(data['itemId']!, data['sourceId']!, location.id);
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
                          child: Icon(Icons.drag_indicator, size: 20, color: colors.inkMuted),
                        ),
                      ),
                    if (index >= 0) SizedBox(width: HoomiSpacing.xs),
                    Icon(Icons.location_on, size: 20, color: colors.inkMuted),
                    SizedBox(width: HoomiSpacing.xs),
                    Expanded(
                      child: Text(
                        location.name,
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
                        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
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
                      data: {'itemId': item.id, 'sourceId': location.id},
                      feedback: Material(
                        color: Colors.transparent,
                        child: _KanbanCard(
                          item: item,
                          colors: colors,
                          isDragging: true,
                        ),
                      ),
                      childWhenDragging: Opacity(
                        opacity: 0.5,
                        child: _KanbanCard(item: item, colors: colors),
                      ),
                      child: _KanbanCard(item: item, colors: colors),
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

class _KanbanCard extends StatelessWidget {
  const _KanbanCard({
    required this.item,
    required this.colors,
    this.isDragging = false,
  });

  final ItemTreeNode item;
  final HoomiColors colors;
  final bool isDragging;

  @override
  Widget build(BuildContext context) {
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
                )
              ]
            : null,
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: 0,
        ),
        title: Text(
          item.name,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: colors.ink,
          ),
        ),
        trailing: Icon(Icons.drag_indicator, size: 16, color: colors.inkMuted),
        onTap: () {
          context.push('/items/${item.id}');
        },
      ),
    );
  }
}
