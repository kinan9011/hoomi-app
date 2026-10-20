import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/taxonomy_controller.dart';
import '../models/location_models.dart';
import 'widgets/catalog_chips.dart';
import 'widgets/location_form_sheet.dart';
import 'widgets/location_permissions.dart';
import 'widgets/location_tree_row.dart';
import 'widgets/location_tree_section.dart';
import 'widgets/room_identity.dart';

enum _LocationMenuAction { expandAll, collapseAll, openTags }

enum _RoomsView { rooms, tree }

/// Rooms (`LocationsScreen`, `hoomi-screens1.jsx:164-183`): top-level
/// locations as room cards, with the full hierarchy one segment away.
class LocationsScreen extends ConsumerStatefulWidget {
  const LocationsScreen({super.key, this.openCreate = false});

  /// Opens the create-location sheet on first frame (quick-create entry,
  /// `/locations?create=1`).
  final bool openCreate;

  @override
  ConsumerState<LocationsScreen> createState() => _LocationsScreenState();
}

class _LocationsScreenState extends ConsumerState<LocationsScreen> {
  List<String> _itemTypes = const <String>[];
  List<String> _assignedModules = const <String>[];
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  _RoomsView _view = _RoomsView.rooms;

  @override
  void initState() {
    super.initState();
    if (widget.openCreate) _openCreateFromLink();
  }

  @override
  void didUpdateWidget(covariant LocationsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The shell keeps this branch alive, so a later `?create=1` arrives as a
    // widget update rather than a fresh initState.
    if (widget.openCreate && !oldWidget.openCreate) _openCreateFromLink();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCreateFromLink() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await LocationFormSheet.show(context);
      if (!mounted || !widget.openCreate) return;
      // Drop `?create=1` so the next quick-create link opens the sheet again.
      GoRouter.maybeOf(context)?.go(Routes.locations_);
    });
  }

  void _clearFilters() => setState(() {
    _itemTypes = const <String>[];
    _assignedModules = const <String>[];
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(taxonomyControllerProvider.notifier);
    final canCreate = canLocationAction(ref, LocationPerms.create);
    final rooms = state.locationTree;
    final hasTree = rooms.isNotEmpty;
    final isTree = hasTree && _view == _RoomsView.tree;

    final top = shellTopBar(
      context,
      actions: [_menu(context, l10n, controller, showTreeActions: isTree)],
    );
    final title = BigTitle(
      title: l10n.moduleShortRooms,
      subtitle: hasTree
          ? l10n.roomsSummary(
              rooms.length,
              rooms.fold(0, (sum, r) => sum + r.recursiveItemCount),
            )
          : null,
      module: HoomiModule.locations,
    );

    final List<Widget> body;
    if (state.locationsStatus == TaxonomyLoadStatus.loading && !hasTree) {
      body = [
        SizedBox(
          height: 320,
          child: LoadingView(
            message: l10n.locationsLoading,
            semanticsLabel: l10n.locationsLoading,
          ),
        ),
      ];
    } else if (state.locationsStatus == TaxonomyLoadStatus.failure &&
        !hasTree) {
      body = [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: ErrorView(
            message: l10n.locationsLoadErrorFull,
            retryLabel: l10n.locationsReload,
            onRetry: controller.load,
          ),
        ),
      ];
    } else {
      final isFiltering = _itemTypes.isNotEmpty || _assignedModules.isNotEmpty;
      body = [
        if (state.isRefreshing)
          const Padding(
            padding: EdgeInsets.only(bottom: HoomiSpacing.md),
            child: LinearProgressIndicator(
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
          ),
        if (hasTree) ...[
          // The HSeg look with 48 px segments (tap-target guideline).
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: HoomiViewToggle<_RoomsView>(
              options: [
                HoomiViewOption(
                  value: _RoomsView.rooms,
                  label: l10n.moduleShortRooms,
                  icon: kRoomIcon,
                ),
                HoomiViewOption(
                  value: _RoomsView.tree,
                  label: l10n.roomsViewTree,
                  icon: Icons.account_tree_rounded,
                ),
              ],
              selected: _view,
              // Icons + tooltips where labels would not fit.
              showLabels:
                  MediaQuery.sizeOf(context).width >= 400 ||
                  MediaQuery.textScalerOf(context).scale(14) <= 14 * 1.3,
              onChanged: (v) => setState(() => _view = v),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
        ],
        if (hasTree && !isTree) ...[
          if (state.locationsStatus == TaxonomyLoadStatus.failure) ...[
            HoomiInlineErrorBanner(
              message: l10n.locationsRefreshError,
              retryLabel: l10n.locationsReloadAction,
              onRetry: controller.refresh,
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],
          _RoomGrid(
            rooms: rooms,
            onAddRoom: canCreate ? () => LocationFormSheet.show(context) : null,
          ),
        ] else ...[
          if (hasTree) ...[
            _SearchField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              onClear: () {
                _searchController.clear();
                setState(() => _query = '');
              },
            ),
            const SizedBox(height: HoomiSpacing.md),
            CatalogChips(
              itemTypes: _itemTypes,
              assignedModules: _assignedModules,
              onItemTypesChanged: (v) => setState(() => _itemTypes = v),
              onAssignedModulesChanged: (v) =>
                  setState(() => _assignedModules = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],
          LocationTreeSection(
            state: state,
            filteredTree: isFiltering
                ? filterLocationTree(
                    rooms,
                    itemTypes: _itemTypes,
                    assignedModules: _assignedModules,
                  )
                : null,
            searchQuery: _query,
            onRefresh: controller.refresh,
            onClearFilters: isFiltering ? _clearFilters : null,
            onCreateLocation: canCreate
                ? () => LocationFormSheet.show(context)
                : null,
          ),
          // Keeps the last row clear of the FAB.
          if (isTree) const SizedBox(height: 72),
        ],
      ];
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canCreate && isTree
          ? HFab(
              label: l10n.locationsAddTooltip,
              onPressed: () => LocationFormSheet.show(context),
            )
          : null,
      body: GlassScreen(
        top: top,
        onRefresh: controller.refresh,
        children: [title, ...body],
      ),
    );
  }

  Widget _menu(
    BuildContext context,
    AppLocalizations l10n,
    TaxonomyController controller, {
    required bool showTreeActions,
  }) {
    return PopupMenuButton<_LocationMenuAction>(
      icon: const Icon(Icons.more_horiz_rounded),
      tooltip: l10n.locationsMoreOptions,
      onSelected: (action) {
        switch (action) {
          case _LocationMenuAction.expandAll:
            controller.expandAll();
          case _LocationMenuAction.collapseAll:
            controller.collapseAll();
          case _LocationMenuAction.openTags:
            context.push(Routes.locationsTags_);
        }
      },
      itemBuilder: (_) => [
        if (showTreeActions) ...[
          _menuItem(
            _LocationMenuAction.expandAll,
            Icons.unfold_more,
            l10n.locationsExpandAll,
          ),
          _menuItem(
            _LocationMenuAction.collapseAll,
            Icons.unfold_less,
            l10n.locationsCollapseAll,
          ),
          const PopupMenuDivider(),
        ],
        _menuItem(
          _LocationMenuAction.openTags,
          Icons.sell_outlined,
          l10n.navTags,
        ),
      ],
    );
  }

  PopupMenuItem<_LocationMenuAction> _menuItem(
    _LocationMenuAction value,
    IconData icon,
    String label,
  ) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: HoomiSpacing.md),
          Flexible(child: Text(label)),
        ],
      ),
    );
  }
}

/// 2 / 3 / 4 columns of room cards plus the dashed "Add a room" tile.
class _RoomGrid extends StatelessWidget {
  const _RoomGrid({required this.rooms, required this.onAddRoom});

  final List<LocationTreeNode> rooms;
  final VoidCallback? onAddRoom;

  @override
  Widget build(BuildContext context) {
    final tiles = <Widget>[
      for (final room in rooms) _RoomCard(room: room),
      if (onAddRoom != null) _AddRoomTile(onTap: onAddRoom!),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final cols = box.maxWidth >= 840
            ? 4
            : box.maxWidth >= 560
            ? 3
            : 2;
        return Column(
          children: [
            for (var i = 0; i < tiles.length; i += cols)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var j = 0; j < cols; j++) ...[
                      if (j > 0) const SizedBox(width: 12),
                      Expanded(
                        child: i + j < tiles.length
                            ? tiles[i + j]
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({required this.room});

  final LocationTreeNode room;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hue = roomHue(room.id);
    return GlassCard(
      tintHue: hue,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 4, 16),
      onTap: () => context.push(Routes.locationDetail_(id: room.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HThumb(icon: kRoomIcon, hue: hue, size: 48),
              const Spacer(),
              LocationRowMenu(node: room),
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  room.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 17, weight: FontWeight.w800),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.roomsCardCounts(
                    room.recursiveItemCount,
                    room.children.length,
                  ),
                  style: hText(context, 14, color: context.glass.inkSoft),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddRoomTile extends StatelessWidget {
  const _AddRoomTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final radius = BorderRadius.circular(g.radius);
    return Semantics(
      button: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: CustomPaint(
            painter: _DashedBorderPainter(color: g.hair, radius: g.radius),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 150),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_rounded,
                      size: 32,
                      color: g.accentText,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.roomsAddRoom,
                      textAlign: TextAlign.center,
                      style: hText(
                        context,
                        15,
                        weight: FontWeight.w800,
                        color: g.accentText,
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
}

/// 2 px dashed rounded border (design `border: 2px dashed`).
class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(1),
          Radius.circular(radius),
        ),
      );
    for (final PathMetric m in path.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += 12) {
        canvas.drawPath(m.extractPath(d, d + 6), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) =>
      old.color != color || old.radius != radius;
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TextField(
      key: const Key('locationsSearchField'),
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: l10n.locationsUiSearchHint,
        prefixIcon: const Icon(Icons.search),
        // Parent rebuilds on every change, so this stays in sync.
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: l10n.locationsUiClearSearch,
                icon: const Icon(Icons.close),
                onPressed: onClear,
              ),
      ),
    );
  }
}
