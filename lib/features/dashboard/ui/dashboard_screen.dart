import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../core/api/app_exception.dart';
import '../../../core/prompts/support_nudge_gate.dart';
import '../../../core/routing/adaptive_shell.dart'
    show isBranchRoot, openModuleRoute;
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart' show kTodayBlockId;
import '../../auth/auth_controller.dart';
import '../../migration/ui/import_prompt_gate.dart';
import '../../settings/controllers/collection_controller.dart';
import '../../shell/data/module_nav_tree.dart';
import '../../shell/data/shell_layout_controller.dart';
import '../../shell/models/shell_layout.dart';
import '../../shell/widgets/all_apps_sheet.dart';
import '../../printing/data/printing_spools_controller.dart';
import '../../recipes/data/recipe_list_controller.dart';
import '../../shopping/data/shopping_list_preview_provider.dart';
import '../../shopping/data/shopping_lists_controller.dart';
import '../../subscription_tracker/data/subscription_tracker_stats_provider.dart';
import '../../wardrobe/controllers/wardrobe_picker_providers.dart';
import '../../wardrobe/data/wardrobe_dashboard_summary_provider.dart';
import '../data/dashboard_controller.dart';
import '../data/dashboard_expenses_provider.dart'
    show expensesDashboardRawProvider;
import '../data/dashboard_food_providers.dart';
import '../data/dashboard_staleness_provider.dart';
import '../data/dashboard_upcoming_provider.dart';
import '../home/home_add_sheet.dart';
import '../home/home_block_sheet.dart';
import '../home/home_block_view.dart';
import '../home/home_grid.dart';
import '../home/home_widget_registry.dart';
import '../home/widget_bodies.dart' show HomeBlockSpan;
import '../home/today_attention_provider.dart';
import '../home/widget_bodies.dart' show homeLowSuppliesProvider;
import '../utilities/utilities_dashboard_data.dart';
import 'cached_staleness_pill.dart';
import 'no_collections_screen.dart';

/// Home (`HomeScreen`, `hoomi-home.jsx:65`): greeting, then the grid of
/// blocks the user arranges (app icons, small and wide widgets) and the All
/// apps tile; Edit wiggles the blocks for drag, remove and reshape.
///
/// The shell draws the top bar (manifest `show_drawer: true`; search, bell
/// and Add on phones and tablets), so this screen never builds one —
/// loading and error states included.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  bool _edit = false;

  void _setEdit(bool on) {
    if (_edit != on) setState(() => _edit = on);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupInfo = ref.watch(
      collectionControllerProvider.select((s) => s.groupInfo),
    );
    // Only the whole-screen states are decided here; the blocks watch the
    // dashboard state themselves.
    final isInitialLoading = ref.watch(
      dashboardControllerProvider.select((s) => s.isInitialLoading),
    );
    final hasTotalFailure = ref.watch(
      dashboardControllerProvider.select((s) => s.hasTotalFailure),
    );

    if (groupInfo.isLoading && !groupInfo.hasValue) {
      return const Scaffold(body: LoadingView());
    }

    if (groupInfo.hasError && !groupInfo.hasValue) {
      // 404 = genuinely no group; anything else (offline, 401, 5xx) is a
      // failed load, so don't tell the user they have no home.
      return Scaffold(
        body: SafeArea(
          child: NoCollectionsScreen(
            loadFailed: groupInfo.error is! NotFoundException,
            onRetry: () =>
                ref.read(collectionControllerProvider.notifier).load(),
          ),
        ),
      );
    }

    if (isInitialLoading) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.dashboardLoading,
            semanticsLabel: l10n.dashboardLoading,
          ),
        ),
      );
    }

    if (hasTotalFailure) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.dashboardError,
            retryLabel: l10n.dashboardRetry,
            onRetry: ref.read(dashboardControllerProvider.notifier).load,
          ),
        ),
      );
    }

    final isRefreshing = ref.watch(
      dashboardControllerProvider.select((s) => s.isRefreshing),
    );
    final desk = MediaQuery.sizeOf(context).width >= 900;
    // Everything but the grid is inset by the badge outset, so the grid can
    // reach into the side margin for its first column's remove badges.
    Widget inset(Widget child) => Padding(
      padding: const EdgeInsetsDirectional.only(start: kHomeBadgeOutset),
      child: child,
    );

    return SupportNudgeGate(
      child: ImportPromptGate(
        child: Scaffold(
          // The list pads the bottom itself so it scrolls under the glass bar.
          body: SafeArea(
            bottom: false,
            child: BackdropGroup(
              child: RefreshIndicator(
                semanticsLabel: l10n.dashboardRefreshing,
                onRefresh: () => _refreshAll(ref),
                child: LayoutBuilder(
                  builder: (context, c) {
                    // Screen padding (`hoomi-core.jsx:342`): 16 on phones, 32+
                    // with content centred at 1120 on desktop.
                    final side = desk
                        ? math.max(32.0, (c.maxWidth - 1120) / 2)
                        : 16.0;
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsetsDirectional.fromSTEB(
                        side - kHomeBadgeOutset,
                        0,
                        side,
                        (desk ? 56 : 40) + MediaQuery.paddingOf(context).bottom,
                      ),
                      children: [
                        // Offline: discloses how old the cached numbers are.
                        inset(
                          CachedStalenessPill(
                            lastFetchedAtProvider:
                                dashboardLastFetchedAtProvider,
                          ),
                        ),
                        inset(
                          _GreetingHeader(
                            desk: desk,
                            editing: _edit,
                            onEdit: () => _setEdit(true),
                          ),
                        ),
                        // Fixed slots: the grid must keep its element when
                        // these come and go (a drag in progress lives in it).
                        inset(
                          isRefreshing
                              ? const Padding(
                                  padding: EdgeInsetsDirectional.only(
                                    bottom: 12,
                                  ),
                                  child: LinearProgressIndicator(),
                                )
                              : const SizedBox.shrink(),
                        ),
                        inset(
                          _edit
                              ? _EditBar(onDone: () => _setEdit(false))
                              : const SizedBox.shrink(),
                        ),
                        _HomeGrid(
                          key: const ValueKey('home-grid'),
                          editing: _edit,
                          onEdit: () => _setEdit(true),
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

  /// Pull-to-refresh reloads every block, not just the core stats: the
  /// dashboard-owned FutureProviders are invalidated (their blocks show
  /// their own loading state) while the indicator waits on the core load.
  static Future<void> _refreshAll(WidgetRef ref) {
    ref
      ..invalidate(dashboardUpcomingProvider)
      ..invalidate(expensesDashboardRawProvider)
      ..invalidate(dashboardLastFetchedAtProvider)
      ..invalidate(wardrobePickableItemsProvider)
      ..invalidate(wardrobeDashboardSummaryProvider)
      ..invalidate(subscriptionTrackerStatsProvider)
      ..invalidate(dashboardRecentFoodProvider)
      ..invalidate(dashboardFoodWarningsProvider)
      ..invalidate(dashboardMeterRowsProvider)
      ..invalidate(shoppingListPreviewProvider)
      ..invalidate(attentionFoodProvider)
      ..invalidate(attentionSubscriptionsProvider)
      ..invalidate(attentionLendingProvider)
      ..invalidate(todayAttentionProvider)
      ..invalidate(homeLowSuppliesProvider);
    unawaited(ref.read(shoppingListsControllerProvider.notifier).refresh());
    // Only blocks on screen hold these; don't start a load for the others.
    if (ref.exists(recipePickerControllerProvider)) {
      unawaited(ref.read(recipePickerControllerProvider.notifier).refresh());
    }
    if (ref.exists(printingSpoolsControllerProvider)) {
      unawaited(ref.read(printingSpoolsControllerProvider.notifier).refresh());
    }
    return ref.read(dashboardControllerProvider.notifier).refresh();
  }
}

/// Date line + time-of-day greeting, with the glass Edit button.
class _GreetingHeader extends ConsumerWidget {
  const _GreetingHeader({
    required this.desk,
    required this.editing,
    required this.onEdit,
  });

  final bool desk;
  final bool editing;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final firstName = ref.watch(
      authControllerProvider.select((s) => dashboardFirstName(s.user?.name)),
    );
    final now = DateTime.now();
    final locale = Localizations.localeOf(context).toLanguageTag();
    final greeting = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DateFormat.MMMMEEEEd(locale).format(now),
          style: hText(context, 14, weight: FontWeight.w600, color: g.inkSoft),
        ),
        const SizedBox(height: 4),
        Text(
          dashboardGreeting(l10n, firstName, now),
          style: hText(
            context,
            desk ? 36 : 28,
            weight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -0.7,
          ),
        ),
      ],
    );
    final edit = HButton.glass(
      small: true,
      icon: Icons.edit_rounded,
      label: l10n.edit,
      onPressed: onEdit,
    );
    return Padding(
      // The grid below starts with the badge outset, so 18 − 15.
      padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 4, 3),
      child: LayoutBuilder(
        builder: (context, c) {
          if (editing) return greeting;
          // Large text: Edit goes under the greeting rather than squeezing it.
          final scale = MediaQuery.textScalerOf(context).scale(1) * g.textScale;
          if (c.maxWidth < 280 * scale) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                greeting,
                const SizedBox(height: 10),
                Align(alignment: AlignmentDirectional.centerEnd, child: edit),
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: greeting),
              const SizedBox(width: 12),
              edit,
            ],
          );
        },
      ),
    );
  }
}

/// Edit-mode bar: hint, Add (opens the Add sheet) and Done.
class _EditBar extends StatelessWidget {
  const _EditBar({required this.onDone});

  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final hint = Row(
      children: [
        Icon(Icons.touch_app_rounded, color: g.accentText),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            l10n.homeEditHint,
            style: hText(context, 14, color: g.inkSoft, height: 1.35),
          ),
        ),
      ],
    );
    final buttons = [
      HButton.tonal(
        small: true,
        icon: Icons.add_rounded,
        label: l10n.homeAdd,
        onPressed: () => showHomeAddSheet(context),
      ),
      HButton(small: true, label: l10n.shellDone, onPressed: onDone),
    ];
    return Padding(
      // 18 below, less the grid's badge outset.
      padding: const EdgeInsetsDirectional.only(bottom: 3),
      child: GlassCard(
        padding: const EdgeInsets.all(12),
        child: LayoutBuilder(
          builder: (context, c) {
            // Design `flex-wrap`: the hint keeps ≥ 160 px, else the buttons
            // drop to a second line.
            final scale =
                MediaQuery.textScalerOf(context).scale(1) * g.textScale;
            if (c.maxWidth < 420 * scale) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  hint,
                  const SizedBox(height: 10),
                  Wrap(spacing: 10, runSpacing: 10, children: buttons),
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: hint),
                const SizedBox(width: 10),
                buttons[0],
                const SizedBox(width: 10),
                buttons[1],
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Id of the All apps tile in the packed grid (never stored).
const String _kAllAppsId = '_allApps';

/// The Home grid: [packHomeGrid] placements in a [Stack], 4 / 6 / 8
/// columns, 96 px rows. Each block is a [DragTarget]; dragging one over
/// another moves it to that block's place (design `onDragOver`), once per
/// entry so blocks of different sizes don't swap back and forth. Blocks are
/// drawn [kHomeBadgeOutset] in from the top / start so the remove badge's
/// hit box stays inside the grid. In edit mode widget blocks also get resize
/// handles on the end edge, bottom edge and corner, snapping to cells.
class _HomeGrid extends ConsumerStatefulWidget {
  const _HomeGrid({super.key, required this.editing, required this.onEdit});

  final bool editing;

  /// A long-press drag outside edit mode switches it on.
  final VoidCallback onEdit;

  @override
  ConsumerState<_HomeGrid> createState() => _HomeGridState();
}

class _HomeGridState extends ConsumerState<_HomeGrid> {
  static const double _rowHeight = 96;
  static const double _out = kHomeBadgeOutset;

  /// Id of the block being dragged (drawn at .35).
  String? _dragging;

  /// Target the drag last swapped with; cleared when the drag leaves it.
  String? _over;

  /// Edit mode the draggables were built for. Held while a drag runs: the
  /// long-press drag that turns edit mode on must keep its widget (its
  /// recognizer, delay included, is fixed at mount), else the drag loses
  /// its end callback.
  bool _armedEdit = false;

  /// Live span of the widget whose handle is being dragged; saved on release.
  ({String id, int cols, int rows})? _resize;

  /// Pointer travel since the resize drag began, and the span it began at.
  Offset _resizeTravel = Offset.zero;
  (int, int) _resizeFrom = (2, 2);

  List<HomeBlock> _visible(Map<String, HomeWidgetSpec> registry) => [
    for (final b in visibleHome(
      ref.read(shellLayoutControllerProvider),
      ref.read(shellModulesProvider),
      kHomeRegisteredWidgetIds,
    ))
      if (registry.containsKey(b.id)) b,
  ];

  /// Moves [dragged] to [over]'s place in the order the user sees.
  void _hover(String dragged, String over, Map<String, HomeWidgetSpec> reg) {
    final order = [for (final b in _visible(reg)) b.id];
    final from = order.indexOf(dragged);
    final to = order.indexOf(over);
    if (from < 0 || to < 0 || from == to) return;
    order
      ..removeAt(from)
      ..insert(to, dragged);
    ref.read(shellLayoutControllerProvider.notifier).reorderHome(order);
  }

  /// Moves [id] [by] places in the order the user sees (screen-reader
  /// Move earlier / Move later).
  void _move(String id, int by, Map<String, HomeWidgetSpec> reg) {
    final order = [for (final b in _visible(reg)) b.id];
    final from = order.indexOf(id);
    final to = from + by;
    if (from < 0 || to < 0 || to >= order.length) return;
    order
      ..removeAt(from)
      ..insert(to, id);
    ref.read(shellLayoutControllerProvider.notifier).reorderHome(order);
  }

  void _setDragging(String? id) {
    if (id == null) _over = null;
    if (mounted && _dragging != id) setState(() => _dragging = id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final registry = homeWidgetRegistry(l10n);
    // Watched so edits and module changes rebuild; read again on hover.
    ref
      ..watch(shellLayoutControllerProvider)
      ..watch(shellModulesProvider);
    final blocks = _visible(registry);
    final editing = widget.editing;
    if (_dragging == null) _armedEdit = editing;
    final resize = _resize;
    final items = [
      for (final b in blocks)
        resize != null && b.id == resize.id
            ? b.copyWith(
                cols: resize.cols,
                rows: resize.rows,
                size: _sizeFor(registry[b.id]!, resize.cols),
                grid: 2,
              )
            : b,
      if (!editing) HomeBlock.icon(_kAllAppsId),
    ];

    final bp = context.breakpoint;
    final columns = homeGridColumns(bp);
    // Phone gaps up to 900 px (D7); desktop 16 × 16.
    final desk = bp == LayoutBreakpoint.expanded;
    final rowGap = desk ? 16.0 : 14.0;
    final colGap = desk ? 16.0 : 8.0;
    final cells = packHomeGrid(
      items,
      columns,
      rowsOf: (b) => registry[b.id]?.rows ?? 2,
    );
    final rows = homeGridRowCount(cells);
    // Cells sit on a pitch (cell + gap) and each block is its span of pitches
    // less one gap, so the half-steps keep the original spacing.
    final rowPitch = (_rowHeight + rowGap) / kHomeGridScale;
    double span(int n, double pitch, double gap) => n * pitch - gap;

    return LayoutBuilder(
      builder: (context, c) {
        final colPitch = (c.maxWidth - _out + colGap) / columns;
        final children = <Widget>[];
        for (final (i, b) in items.indexed) {
          final cell = cells[i];
          final w = span(cell.colSpan, colPitch, colGap);
          final h = span(cell.rowSpan, rowPitch, rowGap);
          children.add(
            PositionedDirectional(
              // Keyed so a block keeps its state when the order changes.
              key: ValueKey(b.id),
              start: cell.col * colPitch,
              top: cell.row * rowPitch,
              width: w + _out,
              height: h + _out,
              child: b.id == _kAllAppsId
                  ? _inset(
                      HomeIconTile(
                        icon: const HomeAllAppsIcon(),
                        label: l10n.shellAllApps,
                        muted: true,
                        onTap: () => showAllApps(context),
                      ),
                    )
                  : _block(
                      context,
                      b,
                      registry,
                      i,
                      blocks.length,
                      Size(w, h),
                      cell: cell,
                      columns: columns,
                      step: Offset(colPitch, rowPitch),
                    ),
            ),
          );
        }
        return SizedBox(
          height: rows == 0 ? 0 : _out + span(rows, rowPitch, rowGap),
          child: Stack(clipBehavior: Clip.none, children: children),
        );
      },
    );
  }

  static HomeBlockSize _sizeFor(HomeWidgetSpec spec, int cols) =>
      homeSizeFor(spec.sizes, cols);

  void _resizeStart(HomeBlock b, HomeCell cell) {
    _resizeTravel = Offset.zero;
    _resizeFrom = (cell.colSpan, cell.rowSpan);
    setState(
      () => _resize = (id: b.id, cols: cell.colSpan, rows: cell.rowSpan),
    );
  }

  /// [delta] in screen space; [axes] masks the edge being dragged.
  void _resizeMove(
    Offset delta,
    Offset axes,
    Offset step,
    int minCols,
    int columns,
  ) {
    final r = _resize;
    if (r == null) return;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    _resizeTravel += Offset(
      (rtl ? -delta.dx : delta.dx) * axes.dx,
      delta.dy * axes.dy,
    );
    final int lo = math.min(minCols, columns);
    final cols = (_resizeFrom.$1 + (_resizeTravel.dx / step.dx).round()).clamp(
      lo,
      columns,
    );
    final rows = (_resizeFrom.$2 + (_resizeTravel.dy / step.dy).round()).clamp(
      kHomeMinRows,
      kHomeMaxRows,
    );
    if (cols != r.cols || rows != r.rows) {
      HapticFeedback.selectionClick();
      setState(() => _resize = (id: r.id, cols: cols, rows: rows));
    }
  }

  void _resizeEnd(HomeWidgetSpec spec) {
    final r = _resize;
    if (r == null) return;
    setState(() => _resize = null);
    ref
        .read(shellLayoutControllerProvider.notifier)
        .resizeHomeBlock(r.id, r.cols, r.rows, _sizeFor(spec, r.cols));
  }

  Widget _inset(Widget child) => Padding(
    padding: const EdgeInsetsDirectional.only(start: _out, top: _out),
    child: child,
  );

  Widget _block(
    BuildContext context,
    HomeBlock b,
    Map<String, HomeWidgetSpec> registry,
    int index,
    int count,
    Size size, {
    required HomeCell cell,
    required int columns,
    required Offset step,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final spec = registry[b.id]!;
    final editing = widget.editing;
    final title = spec.title(l10n);
    final icon = b.kind == HomeBlockKind.icon;
    final route = spec.route;
    final VoidCallback? onTap = editing
        ? () => showHomeBlockSheet(context, b.id)
        : route == null
        ? null
        // A module root switches branch; a deeper page (a legacy section's
        // list) is pushed so Back returns Home.
        : isBranchRoot(route)
        ? () => openModuleRoute(context, route)
        : () => context.push(route);

    Widget content({VoidCallback? onTap}) => icon
        ? HomeIconTile(
            icon: ModIcon(hue: spec.hue, icon: spec.icon, size: 64),
            label: title,
            onTap: onTap,
          )
        : HomeBlockSpan(
            rows: cell.rowSpan,
            baseRows: spec.rows * kHomeGridScale,
            child: HomeWidgetCard(
              spec: spec,
              // The design's card says just "Today" (`hoomi-home.jsx:112`).
              title: b.id == kTodayBlockId ? l10n.homeTodayTitle : title,
              size: b.size ?? HomeBlockSize.small,
              editing: editing,
              onTap: onTap,
            ),
          );

    final feedback = Material(
      type: MaterialType.transparency,
      child: SizedBox.fromSize(size: size, child: content()),
    );
    // One button node per block. In edit mode screen readers also get Move
    // earlier / Move later as actions (dragging needs sight; the block
    // sheet has the same moves as buttons).
    final child = Semantics(
      container: true,
      button: onTap != null,
      customSemanticsActions: editing
          ? {
              if (index > 0)
                CustomSemanticsAction(label: l10n.homeMoveEarlier): () =>
                    _move(b.id, -1, registry),
              if (index < count - 1)
                CustomSemanticsAction(label: l10n.homeMoveLater): () =>
                    _move(b.id, 1, registry),
            }
          : null,
      child: Opacity(
        opacity: _dragging == b.id ? 0.35 : 1,
        child: content(onTap: onTap),
      ),
    );
    // One widget type in both modes. A short hold in edit mode, so a quick
    // swipe still scrolls the page; a long press outside it, which also
    // turns edit mode on.
    final Widget draggable = Listener(
      // Safety net: whatever happens to the drag, the finger lifting ends it.
      onPointerUp: (_) => _setDragging(null),
      onPointerCancel: (_) => _setDragging(null),
      child: LongPressDraggable<String>(
        key: ValueKey(_armedEdit),
        data: b.id,
        delay: _armedEdit
            ? const Duration(milliseconds: 150)
            : kLongPressTimeout,
        feedback: feedback,
        onDragStarted: () {
          _setDragging(b.id);
          widget.onEdit();
        },
        onDragEnd: (_) => _setDragging(null),
        child: child,
      ),
    );

    // Drag-only: screen readers get Width / Height steppers in the block
    // sheet. Wins against the page scroll at once: it starts on pointer-down
    // and its slop (4 px) is under the list's (18 px), so the user never
    // has to press and hold.
    Widget handle(Offset axes, Widget grip) => ExcludeSemantics(
      child: RawGestureDetector(
        behavior: HitTestBehavior.opaque,
        gestures: {
          PanGestureRecognizer:
              GestureRecognizerFactoryWithHandlers<PanGestureRecognizer>(
                PanGestureRecognizer.new,
                (r) => r
                  ..dragStartBehavior = DragStartBehavior.down
                  ..gestureSettings = const DeviceGestureSettings(touchSlop: 2)
                  ..onStart = ((_) => _resizeStart(b, cell))
                  ..onUpdate = ((d) => _resizeMove(
                    d.delta,
                    axes,
                    step,
                    homeMinCols(
                      hasSmall: spec.sizes.contains(HomeBlockSize.small),
                    ),
                    columns,
                  ))
                  ..onEnd = ((_) => _resizeEnd(spec))
                  ..onCancel = (() => _resizeEnd(spec)),
              ),
        },
        child: Center(child: grip),
      ),
    );
    final dark = context.glass.dark;
    final gripColor = dark ? const Color(0xFFEEEEEE) : const Color(0xFF333333);
    Widget pill(double w, double h) => Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: gripColor,
        borderRadius: BorderRadius.circular(99),
      ),
    );
    final resizable = editing && !icon;

    return Wiggle(
      active: editing && _resize?.id != b.id,
      index: index,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: _inset(
              DragTarget<String>(
                onWillAcceptWithDetails: (d) => d.data != b.id,
                onMove: (d) {
                  if (d.data == b.id || _over == b.id) return;
                  _over = b.id;
                  _hover(d.data, b.id, registry);
                },
                onLeave: (_) {
                  if (_over == b.id) _over = null;
                },
                builder: (context, _, _) => draggable,
              ),
            ),
          ),
          if (editing)
            PositionedDirectional(
              // Icon: on the centred 64 px tile; widget: on the card corner.
              start: icon ? math.max(0, (size.width - 64) / 2) : 0,
              top: 0,
              child: HomeEditBadge(
                label: l10n.homeRemoveFromHome,
                onPressed: () {
                  ref
                      .read(shellLayoutControllerProvider.notifier)
                      .removeHomeBlock(b.id);
                  showHToast(context, l10n.homeRemovedToast(title));
                },
              ),
            ),
          if (resizable) ...[
            PositionedDirectional(
              end: 0,
              top: kHomeBadgeOutset,
              bottom: 48,
              width: 36,
              child: handle(const Offset(1, 0), pill(6, 36)),
            ),
            PositionedDirectional(
              start: kHomeBadgeOutset,
              end: 48,
              bottom: 0,
              height: 36,
              child: handle(const Offset(0, 1), pill(36, 6)),
            ),
            PositionedDirectional(
              end: 0,
              bottom: 0,
              width: 48,
              height: 48,
              child: handle(
                const Offset(1, 1),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: gripColor,
                  ),
                  // `open_in_full` points NE/SW; flipped to point at the
                  // bottom-end corner (SE in LTR, SW in RTL).
                  child: Transform.flip(
                    flipX: Directionality.of(context) != TextDirection.rtl,
                    child: Icon(
                      Icons.open_in_full_rounded,
                      size: 18,
                      color: dark ? const Color(0xFF111111) : Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Time-of-day greeting: morning 05–11, afternoon 12–17, evening otherwise.
@visibleForTesting
String dashboardGreeting(
  AppLocalizations l10n,
  String? firstName,
  DateTime now,
) {
  final hour = now.hour;
  final named = firstName != null && firstName.isNotEmpty;
  if (hour >= 5 && hour < 12) {
    return named
        ? l10n.dashboardGreetingWithUser(firstName)
        : l10n.dashboardGreetingWithoutUser;
  }
  if (hour >= 12 && hour < 18) {
    return named
        ? l10n.dashboardGreetingAfternoonWithUser(firstName)
        : l10n.dashboardGreetingAfternoon;
  }
  return named
      ? l10n.dashboardGreetingEveningWithUser(firstName)
      : l10n.dashboardGreetingEvening;
}

@visibleForTesting
String? dashboardFirstName(String? name) {
  final trimmed = name?.trim();
  if (trimmed == null || trimmed.isEmpty) return null;
  return trimmed.split(RegExp(r'\s+')).first;
}
