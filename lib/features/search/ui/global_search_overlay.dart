import 'dart:async';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/routing/module_drawer.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shell/data/module_nav_tree.dart';
import '../data/recent_searches_store.dart';
import '../data/search_repository.dart';
import 'search_result_tile.dart';

/// Desktop panel (`hoomi-home.jsx:268`): 680 × 600, 70 from the top.
const double _panelWidth = 680;
const double _panelHeight = 600;
const double _panelTop = 70;

/// Content cap of the full-screen sheet below 900 px (tablets).
const double _sheetMaxWidth = 720;

/// Max rows shown per section under the "All" chip; a source chip shows every
/// hit the server returns for it.
const int _perSection = 5;

/// Glass search overlay: one debounced `GET /search` across every usable
/// module, local "Apps" and "Screens" groups, filter chips per source, and
/// recent searches.
///
/// Open via [GlobalSearchOverlay.show].
class GlobalSearchOverlay extends ConsumerStatefulWidget {
  const GlobalSearchOverlay({super.key});

  /// Opens the search overlay as a dialog: a full-screen glass sheet on
  /// phones, a centred 680 x 600 panel from 900 px. Fades in (instantly when
  /// the platform asks for reduced motion).
  static void show(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final desk = context.isExpanded;
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: context.glass.scrim,
      transitionDuration: reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 220),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: desk
              ? SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.02),
                    end: Offset.zero,
                  ).animate(curved),
                  child: child,
                )
              : child,
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) {
        return const GlobalSearchOverlay();
      },
    );
  }

  @override
  ConsumerState<GlobalSearchOverlay> createState() =>
      _GlobalSearchOverlayState();
}

/// Why the last search produced nothing to show.
enum _SearchFailure { offline, failed }

/// How the overlay shows one server search kind (SN7): the module that
/// gates it, its section, icon and detail route. Kinds missing here (newer
/// server modules) are not shown.
class _KindSpec {
  const _KindSpec({
    required this.section,
    required this.label,
    required this.icon,
    required this.route,
    this.parentRoute,
    required this.owner,
    this.showSubtitle = true,
  });

  /// Kinds with the same [section] share one header.
  final String section;
  final String Function(AppLocalizations l10n) label;
  final IconData icon;

  /// Null for maintenance: the hit is an entry, resolved to its item on tap.
  final String Function(String id)? route;

  /// Opens the hit's owner from its `parentId`; wins over [route] when the
  /// hit carries one.
  final String Function(String parentId)? parentRoute;

  /// The module the kind belongs to: its hue colours the row's thumbnail and,
  /// unless it is core, it gates the kind.
  final HoomiModule owner;

  /// Null for core kinds, which are never gated.
  HoomiModule? get module => owner.isCore ? null : owner;

  /// False where the server's subtitle is a raw enum (list status, meter
  /// type, printer status).
  final bool showSubtitle;
}

final Map<String, _KindSpec> _kinds = {
  'item': _KindSpec(
    section: 'item',
    owner: HoomiModule.inventory,
    label: (l) => l.moduleShortItems,
    icon: Icons.inventory_2_outlined,
    route: (id) => Routes.itemsDetail_(id: id),
  ),
  'location': _KindSpec(
    section: 'location',
    owner: HoomiModule.locations,
    label: (l) => l.moduleShortRooms,
    icon: Icons.location_on_outlined,
    route: (id) => Routes.locationDetail_(id: id),
  ),
  'tag': _KindSpec(
    section: 'tag',
    owner: HoomiModule.tags,
    label: (l) => l.moduleShortTags,
    icon: Icons.label_outlined,
    route: (id) => Routes.tagDetail_(id: id),
  ),
  'maintenance': _KindSpec(
    section: 'maintenance',
    label: (l) => l.moduleShortMaintenance,
    icon: Icons.build_outlined,
    route: null,
    parentRoute: (itemId) => Routes.itemsDetail_(id: itemId),
    owner: HoomiModule.maintenance,
  ),
  'pantry.food': _KindSpec(
    section: 'food',
    label: (l) => l.searchChipFood,
    icon: Icons.set_meal_outlined,
    route: (id) => Routes.pantryFoodDetail_(id: id),
    owner: HoomiModule.food,
  ),
  'pantry.supplies': _KindSpec(
    section: 'supplies',
    label: (l) => l.moduleShortSupplies,
    icon: Icons.cleaning_services_outlined,
    route: (id) => Routes.pantrySuppliesDetail_(id: id),
    owner: HoomiModule.supplies,
  ),
  'pantry.recipe': _KindSpec(
    section: 'recipe',
    label: (l) => l.moduleShortRecipes,
    icon: Icons.menu_book_outlined,
    route: (id) => Routes.recipesDetail_(id: id),
    owner: HoomiModule.recipes,
  ),
  'pantry.shopping_list': _KindSpec(
    section: 'shopping',
    label: (l) => l.shoppingListsTitle,
    icon: Icons.shopping_cart_outlined,
    route: (id) => Routes.shoppingListDetail_(id: id),
    owner: HoomiModule.shopping,
    showSubtitle: false,
  ),
  // A shopping-list entry opens its list.
  'pantry.shopping_item': _KindSpec(
    section: 'shopping_item',
    label: (l) => l.searchSectionShoppingItems,
    icon: Icons.checklist,
    route: (_) => Routes.shoppingRoot_,
    parentRoute: (listId) => Routes.shoppingListDetail_(id: listId),
    owner: HoomiModule.shopping,
  ),
  'pantry.store': _KindSpec(
    section: 'store',
    label: (l) => l.shoppingStoresTitle,
    icon: Icons.storefront_outlined,
    route: (id) => Routes.shoppingStoreDetail_(id: id),
    owner: HoomiModule.shopping,
  ),
  'wardrobe.item': _KindSpec(
    section: 'wardrobe',
    label: (l) => l.moduleShortWardrobe,
    icon: Icons.checkroom_outlined,
    route: (id) => Routes.wardrobeItemDetail_(id: id),
    owner: HoomiModule.wardrobe,
  ),
  'expenses.transaction': _KindSpec(
    section: 'transaction',
    label: (l) => l.moduleShortMoney,
    icon: Icons.receipt_long_outlined,
    route: (id) => Routes.expensesTransactionDetail_(txId: id),
    owner: HoomiModule.expenses,
  ),
  'expenses.account': _KindSpec(
    section: 'account',
    label: (l) => l.drawerSubAccounts,
    icon: Icons.account_balance_wallet_outlined,
    route: (id) => Routes.expensesWalletDetail_(id: id),
    owner: HoomiModule.expenses,
  ),
  'subscriptions.subscription': _KindSpec(
    section: 'subscription',
    label: (l) => l.moduleShortSubscriptions,
    icon: Icons.subscriptions_outlined,
    route: (id) => Routes.subscriptionTrackerDetail_(id: id),
    owner: HoomiModule.subscriptionTracker,
  ),
  'printing.spool': _KindSpec(
    section: 'spool',
    label: (l) => l.moduleShortPrinting,
    icon: Icons.print_outlined,
    route: (id) => Routes.printingSpoolDetail_(id: id),
    owner: HoomiModule.printing,
  ),
  'printing.printer': _KindSpec(
    section: 'printer',
    label: (l) => l.drawerSubPrinters,
    icon: Icons.precision_manufacturing_outlined,
    route: (id) => Routes.printingPrinterDetail_(id: id),
    owner: HoomiModule.printing,
    showSubtitle: false,
  ),
  'utilities.meter': _KindSpec(
    section: 'utilities',
    label: (l) => l.moduleShortUtilities,
    icon: Icons.speed_outlined,
    route: (id) => Routes.meterDetail_(id: id),
    owner: HoomiModule.utilities,
    showSubtitle: false,
  ),
  // A contract hit opens its meter; without a parentId, the utilities home.
  'utilities.contract': _KindSpec(
    section: 'utilities',
    label: (l) => l.moduleShortUtilities,
    icon: Icons.description_outlined,
    route: (_) => Routes.utilitiesRoot_,
    parentRoute: (meterId) => Routes.meterDetail_(id: meterId),
    owner: HoomiModule.utilities,
  ),
};

/// One section of results: hits of one or more kinds under one header.
class _Section {
  _Section(this.spec);

  final _KindSpec spec;
  final List<(SearchHit, _KindSpec)> hits = [];
}

/// Groups [hits] into sections in server order, drops kinds the app can't
/// show or the user can't use, and caps each section at [cap] when given.
List<_Section> _group(
  Iterable<SearchHit> hits,
  Set<String> usable, {
  int? cap,
}) {
  final sections = <String, _Section>{};
  for (final hit in hits) {
    final spec = _kinds[hit.kind];
    if (spec == null) continue;
    if (spec.module != null && !usable.contains(spec.module!.id)) continue;
    final section = sections.putIfAbsent(spec.section, () => _Section(spec));
    if (cap == null || section.hits.length < cap) section.hits.add((hit, spec));
  }
  return sections.values.toList(growable: false);
}

/// A filter chip: which result groups it keeps (empty = all) and, for module
/// sources, the module that must be usable for it to show.
class _ChipSpec {
  const _ChipSpec(this.id, this.label, {this.groups = const {}, this.module});

  final String id;
  final String Function(AppLocalizations l10n) label;

  /// Group ids shown under this chip; empty keeps every group.
  final Set<String> groups;

  /// Null for always-available chips (core kinds, Apps, Screens).
  final HoomiModule? module;

  /// Apps and Screens are matched on the device; the server has no say.
  bool get isLocal => groups.isNotEmpty && groups.every(_localGroups.contains);

  /// Server hit kinds this chip covers; empty for "All" (and local chips).
  Set<String> get serverKinds => {
    for (final e in _kinds.entries)
      if (groups.contains(e.value.section)) e.key,
  };
}

const _localGroups = {'apps', 'screens'};

/// Design chips (All · Apps · Items · Food · Rooms · Money) first, then one
/// per remaining source the search endpoint returns — none is dropped.
final List<_ChipSpec> _chipSpecs = [
  _ChipSpec('all', (l) => l.all),
  _ChipSpec('apps', (l) => l.searchChipApps, groups: const {'apps'}),
  _ChipSpec('item', (l) => l.moduleShortItems, groups: const {'item'}),
  _ChipSpec(
    'food',
    (l) => l.searchChipFood,
    groups: const {'food'},
    module: HoomiModule.food,
  ),
  _ChipSpec('location', (l) => l.moduleShortRooms, groups: const {'location'}),
  _ChipSpec(
    'money',
    (l) => l.moduleShortMoney,
    groups: const {'transaction', 'account'},
    module: HoomiModule.expenses,
  ),
  _ChipSpec('tag', (l) => l.moduleShortTags, groups: const {'tag'}),
  _ChipSpec(
    'maintenance',
    (l) => l.moduleShortMaintenance,
    groups: const {'maintenance'},
    module: HoomiModule.maintenance,
  ),
  _ChipSpec(
    'supplies',
    (l) => l.moduleShortSupplies,
    groups: const {'supplies'},
    module: HoomiModule.supplies,
  ),
  _ChipSpec(
    'recipe',
    (l) => l.moduleShortRecipes,
    groups: const {'recipe'},
    module: HoomiModule.recipes,
  ),
  _ChipSpec(
    'shopping',
    (l) => l.moduleShortShopping,
    groups: const {'shopping', 'shopping_item', 'store'},
    module: HoomiModule.shopping,
  ),
  _ChipSpec(
    'wardrobe',
    (l) => l.moduleShortWardrobe,
    groups: const {'wardrobe'},
    module: HoomiModule.wardrobe,
  ),
  _ChipSpec(
    'subscription',
    (l) => l.moduleShortSubscriptions,
    groups: const {'subscription'},
    module: HoomiModule.subscriptionTracker,
  ),
  _ChipSpec(
    'printing',
    (l) => l.moduleShortPrinting,
    groups: const {'spool', 'printer'},
    module: HoomiModule.printing,
  ),
  _ChipSpec(
    'utilities',
    (l) => l.moduleShortUtilities,
    groups: const {'utilities'},
    module: HoomiModule.utilities,
  ),
  _ChipSpec(
    'screens',
    (l) => l.globalSearchScreensSection,
    groups: const {'screens'},
  ),
];

/// One rendered result group: header label plus its rows.
class _Group {
  _Group(this.id, this.label, this.rows);

  final String id;
  final String label;
  final List<Widget> rows;
}

class _GlobalSearchOverlayState extends ConsumerState<GlobalSearchOverlay> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  CancelToken? _cancelToken;
  List<SearchHit> _hits = const [];
  List<String> _recentSearches = [];

  /// The selected filter chip (`_ChipSpec.id`).
  String _chipId = 'all';

  /// True from the first keystroke of a query until its results land, so the
  /// debounce window shows progress instead of a premature "Nothing found".
  bool _isLoading = false;

  /// Why the last search failed, if it did.
  _SearchFailure? _failure;

  /// Bumped on every new query; a search whose number no longer matches has
  /// been superseded and must not overwrite newer results.
  int _searchSeq = 0;

  @override
  void initState() {
    super.initState();
    _loadRecent();
  }

  Future<void> _loadRecent() async {
    final recent = await _safe(
      'recent',
      const <String>[],
      () => ref.read(recentSearchesStoreProvider).load(),
    );
    if (mounted) {
      setState(() => _recentSearches = recent);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _cancelToken?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    final trimmed = value.trim();
    if (trimmed.length < Env.searchMinChars) {
      _searchSeq++;
      _cancelToken?.cancel();
      setState(() {
        _hits = const [];
        _isLoading = false;
        _failure = null;
      });
      return;
    }
    setState(() {
      _isLoading = true;
      _failure = null;
    });
    _debounce = Timer(
      const Duration(milliseconds: Env.globalSearchDebounceMsec),
      () => _executeSearch(trimmed),
    );
  }

  /// Searches right away (Enter, a recent chip, Retry) and remembers the
  /// query — the user committed to it, unlike a mid-typing debounce prefix.
  void _searchNow(String value) {
    final trimmed = value.trim();
    if (trimmed.length < Env.searchMinChars) return;
    _debounce?.cancel();
    _rememberQuery();
    _executeSearch(trimmed);
  }

  /// Runs [body] and returns [fallback] on any failure.
  Future<T> _safe<T>(
    String source,
    T fallback,
    Future<T> Function() body,
  ) async {
    try {
      return await body();
    } catch (e) {
      printLog('[GlobalSearchOverlay] $source failed: $e');
      return fallback;
    }
  }

  /// Saves the current query to recent searches. Fire-and-forget: it also
  /// runs while the overlay closes after a result tap, and a prefs failure
  /// must never surface as a search error.
  void _rememberQuery() {
    final query = _controller.text.trim();
    if (query.length < Env.searchMinChars) return;
    final store = ref.read(recentSearchesStoreProvider);
    unawaited(
      _safe('recent', null, () => store.add(query)).then((_) {
        if (mounted) _loadRecent();
      }),
    );
  }

  /// Picks a source chip. A server-backed chip re-queries that source alone,
  /// so its rows are not limited to its share of the "All" results.
  void _selectChip(_ChipSpec chip) {
    if (chip.id == _chipId) return;
    setState(() => _chipId = chip.id);
    final query = _controller.text.trim();
    if (query.length < Env.searchMinChars) return;
    _debounce?.cancel();
    if (chip.isLocal) {
      _searchSeq++;
      _cancelToken?.cancel();
      setState(() {
        _isLoading = false;
        _failure = null;
      });
      return;
    }
    _executeSearch(query);
  }

  /// One `GET /search` call (SN7) replaces the old per-module fan-out; the
  /// server searches every module the user may use in this collection, or
  /// only the selected chip's kinds.
  Future<void> _executeSearch(String query) async {
    final seq = ++_searchSeq;
    _cancelToken?.cancel();
    final cancelToken = _cancelToken = CancelToken();
    setState(() {
      _isLoading = true;
      _failure = null;
    });

    List<SearchHit> hits = const [];
    _SearchFailure? failure;
    try {
      hits = await ref
          .read(searchRepositoryProvider)
          .search(
            query,
            kinds: _chipSpecs.firstWhere((c) => c.id == _chipId).serverKinds,
            cancelToken: cancelToken,
          );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      failure = _SearchFailure.failed;
    } on NetworkException catch (e) {
      printLog('[GlobalSearchOverlay] search failed: $e');
      failure = _SearchFailure.offline;
    } catch (e) {
      printLog('[GlobalSearchOverlay] search failed: $e');
      failure = _SearchFailure.failed;
    }

    if (!mounted || seq != _searchSeq) return;
    setState(() {
      _hits = hits;
      _isLoading = false;
      _failure = failure;
    });
  }

  /// A maintenance hit without `parentId` is just an entry: look up the item
  /// it belongs to, or open the maintenance list when that lookup fails.
  Future<void> _openMaintenance(String entryId) async {
    final router = GoRouter.of(context);
    final repo = ref.read(searchRepositoryProvider);
    _closeThen((_) {});
    String? itemId;
    try {
      itemId = await repo.maintenanceItemId(entryId);
    } catch (e) {
      printLog('[GlobalSearchOverlay] maintenance lookup failed: $e');
    }
    router.go(
      itemId == null ? Routes.maintenance_ : Routes.itemsDetail_(id: itemId),
    );
  }

  /// Closes the overlay, then runs [navigate] against the router captured
  /// beforehand — the overlay's own context is on its way out.
  void _closeThen(void Function(GoRouter router) navigate) {
    _rememberQuery();
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    navigate(router);
  }

  void _go(String route) => _closeThen((router) => router.go(route));

  VoidCallback _onHitTap(SearchHit hit, _KindSpec spec) {
    final parentRoute = spec.parentRoute;
    final parentId = hit.parentId;
    if (parentRoute != null && parentId != null) {
      return () => _go(parentRoute(parentId));
    }
    return switch (spec.route) {
      final route? => () => _go(route(hit.id)),
      null => () => _openMaintenance(hit.id),
    };
  }

  void _onRecentTap(String query) {
    _controller.text = query;
    _controller.selection = TextSelection.collapsed(offset: query.length);
    _searchNow(query);
  }

  Future<void> _clearRecent() async {
    await _safe(
      'recent',
      null,
      () => ref.read(recentSearchesStoreProvider).clear(),
    );
    await _loadRecent();
  }

  /// Drawer screens (no path params) whose label contains [query]. Computed
  /// locally, so they show instantly and offline.
  List<RouteSpec> _matchingScreens(String query, AppLocalizations l10n) {
    final usable = ref.watch(usableModulesProvider);
    final lower = query.toLowerCase();
    return drawerEntries(enabled: usable)
        .where(
          (r) =>
              !r.params.contains('id') &&
              drawerLabel(r.id, l10n).toLowerCase().contains(lower),
        )
        .take(8)
        .toList(growable: false);
  }

  /// Modules the shell offers ([shellModulesProvider]) whose name or blurb
  /// contains [query]. Local, so instant and offline.
  List<HoomiModule> _matchingApps(String query, AppLocalizations l10n) {
    final shell = ref.watch(shellModulesProvider);
    final lower = query.toLowerCase();
    return HoomiModule.values
        .where(
          (m) =>
              shell.contains(m.id) &&
              '${m.shortLabel(l10n)} ${m.description(l10n)}'
                  .toLowerCase()
                  .contains(lower),
        )
        .take(_perSection)
        .toList(growable: false);
  }

  void _close() => Navigator.of(context).maybePop();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final desk = context.isExpanded;
    final usable = ref.watch(usableModulesProvider);
    final chips = [
      for (final c in _chipSpecs)
        if (c.module == null || usable.contains(c.module!.id)) c,
    ];
    final chip = chips.firstWhere(
      (c) => c.id == _chipId,
      orElse: () => chips.first,
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildTopRow(l10n, desk),
        _buildChips(l10n, chips, chip, desk),
        Expanded(child: _buildBody(l10n, chip, desk)),
      ],
    );

    final Widget surface;
    if (desk) {
      final radius = BorderRadius.circular(g.radius + 6);
      surface = Stack(
        children: [
          // Click outside the panel closes, like the barrier would.
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _close,
            ),
          ),
          Align(
            alignment: AlignmentDirectional.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: _panelTop, bottom: 24),
              child: LayoutBuilder(
                builder: (context, constraints) => SizedBox(
                  key: const ValueKey('search-panel'),
                  width: math.min(_panelWidth, constraints.maxWidth - 32),
                  height: math.min(_panelHeight, constraints.maxHeight),
                  child: GlassSurface(
                    decoration: g.sheet.copyWith(borderRadius: radius),
                    blur: g.sheetBlur,
                    child: content,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    } else {
      surface = SizedBox.expand(
        key: const ValueKey('search-sheet'),
        child: GlassSurface(
          decoration: g.sheet,
          blur: g.sheetBlur,
          child: SafeArea(
            bottom: false,
            // Tablets (600–899): keep the field and rows readable.
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _sheetMaxWidth),
                child: content,
              ),
            ),
          ),
        ),
      );
    }

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).maybePop(),
      },
      child: BackdropGroup(
        child: Scaffold(backgroundColor: Colors.transparent, body: surface),
      ),
    );
  }

  Widget _buildTopRow(AppLocalizations l10n, bool desk) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        desk ? 20 : 16,
        desk ? 20 : 8,
        desk ? 20 : 16,
        8,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => Row(
          children: [
            Expanded(
              child: HField(
                controller: _controller,
                autofocus: true,
                icon: Icons.search,
                hint: l10n.searchFieldHint,
                onChanged: _onSearchChanged,
                onSubmitted: _searchNow,
              ),
            ),
            const SizedBox(width: 10),
            // Capped so the label ellipsizes before it squeezes the field
            // out at large text scales.
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth * 0.38,
              ),
              child: HButton.ghost(
                label: desk ? l10n.searchEsc : l10n.commonCancel,
                onPressed: _close,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChips(
    AppLocalizations l10n,
    List<_ChipSpec> chips,
    _ChipSpec selected,
    bool desk,
  ) {
    return SingleChildScrollView(
      key: const ValueKey('search-chips'),
      scrollDirection: Axis.horizontal,
      padding: EdgeInsetsDirectional.fromSTEB(
        desk ? 20 : 16,
        6,
        desk ? 20 : 16,
        10,
      ),
      child: Row(
        children: [
          for (final (i, c) in chips.indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            HChip(
              label: c.label(l10n),
              selected: c.id == selected.id,
              onTap: () => _selectChip(c),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBody(AppLocalizations l10n, _ChipSpec chip, bool desk) {
    final g = context.glass;
    final queryText = _controller.text.trim();
    final padding = EdgeInsetsDirectional.fromSTEB(
      desk ? 20 : 16,
      0,
      desk ? 20 : 16,
      desk ? 24 : 40,
    );

    if (queryText.length < Env.searchMinChars) {
      return _buildIdle(l10n, queryText.isEmpty, padding);
    }

    final apps = _matchingApps(queryText, l10n);
    final screens = _matchingScreens(queryText, l10n);
    final sections = _group(
      _hits,
      ref.watch(usableModulesProvider),
      cap: chip.id == 'all' ? _perSection : null,
    );
    final groups = [
      if (apps.isNotEmpty)
        _Group('apps', l10n.searchChipApps, [
          for (final m in apps)
            SearchResultTile(
              icon: m.glyph,
              leading: ModIcon.module(m, size: 42),
              title: m.shortLabel(l10n),
              subtitle: l10n.searchOpenApp,
              query: queryText,
              onTap: () => _go(m.rootRoute),
            ),
        ]),
      for (final section in sections)
        _Group(section.spec.section, section.spec.label(l10n), [
          for (final (hit, spec) in section.hits)
            SearchResultTile(
              icon: spec.icon,
              hue: spec.owner.hue,
              title: hit.title.isNotEmpty ? hit.title : hit.subtitle,
              subtitle:
                  spec.showSubtitle &&
                      hit.title.isNotEmpty &&
                      hit.subtitle.isNotEmpty
                  ? hit.subtitle
                  : null,
              query: queryText,
              onTap: _onHitTap(hit, spec),
            ),
        ]),
      if (screens.isNotEmpty)
        _Group('screens', l10n.globalSearchScreensSection, [
          for (final screen in screens)
            SearchResultTile(
              icon: drawerIcon(screen.id),
              title: drawerLabel(screen.id, l10n),
              query: queryText,
              onTap: () => _closeThen(
                (router) => isShellRoute(screen.path)
                    ? router.go(screen.path)
                    : router.push(screen.path),
              ),
            ),
        ]),
    ].where((grp) => chip.groups.isEmpty || chip.groups.contains(grp.id));
    final shown = groups.toList(growable: false);

    if (shown.isEmpty) {
      if (_isLoading) {
        return Align(
          alignment: AlignmentDirectional.topCenter,
          child: LinearProgressIndicator(
            minHeight: 2,
            color: g.accent,
            backgroundColor: g.hair,
          ),
        );
      }
      if (_failure != null) {
        return _StateBlock(
          padding: padding,
          icon: _failure == _SearchFailure.offline
              ? Icons.cloud_off_outlined
              : Icons.error_outline,
          iconColor: g.inkMuted,
          title: _failureText(l10n),
          action: HButton.tonal(
            icon: Icons.refresh,
            label: l10n.commonRetry,
            onPressed: () => _searchNow(_controller.text),
          ),
        );
      }
      return _StateBlock(
        padding: padding,
        icon: Icons.search_off,
        iconColor: g.inkMuted,
        title: l10n.searchNothingFound(queryText),
        body: l10n.searchNothingFoundBody,
      );
    }

    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: padding,
      children: [
        if (_isLoading)
          LinearProgressIndicator(
            minHeight: 2,
            color: g.accent,
            backgroundColor: g.hair,
          ),
        if (!_isLoading && _failure != null)
          _InlineNotice(
            text: _failureText(l10n),
            retryLabel: l10n.commonRetry,
            onRetry: () => _searchNow(_controller.text),
          ),
        for (final grp in shown)
          Column(
            key: ValueKey('search-group-${grp.id}'),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _GroupLabel(grp.label),
              GlassList(children: grp.rows),
            ],
          ),
      ],
    );
  }

  String _failureText(AppLocalizations l10n) =>
      _failure == _SearchFailure.offline
      ? l10n.searchOfflineError
      : l10n.globalSearchError;

  /// Nothing (or one character) typed: recent searches, then the "find
  /// anything" illustration.
  Widget _buildIdle(
    AppLocalizations l10n,
    bool empty,
    EdgeInsetsGeometry padding,
  ) {
    final g = context.glass;
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: padding,
      children: [
        if (_recentSearches.isNotEmpty) ...[
          SecTitle(
            title: l10n.globalSearchRecent,
            actionLabel: l10n.globalSearchClearRecent,
            onAction: _clearRecent,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final query in _recentSearches)
                HChip(
                  icon: Icons.history,
                  label: query,
                  onTap: () => _onRecentTap(query),
                ),
            ],
          ),
        ],
        _IdleIllustration(
          icon: Icons.manage_search,
          iconColor: g.accentText,
          title: l10n.searchIdleTitle,
          body: empty
              ? l10n.searchIdleBody
              : l10n.searchMinCharsHint(Env.searchMinChars),
          tip: _shortcutTip(l10n),
        ),
      ],
    );
  }

  /// "Press Ctrl+K anywhere" — only where a hardware keyboard is the norm.
  String? _shortcutTip(AppLocalizations l10n) {
    final platform = defaultTargetPlatform;
    final isDesktop =
        platform == TargetPlatform.macOS ||
        platform == TargetPlatform.windows ||
        platform == TargetPlatform.linux;
    if (!isDesktop) return null;
    return l10n.searchShortcutTip(
      platform == TargetPlatform.macOS ? '⌘K' : 'Ctrl+K',
    );
  }
}

/// A result-group label (13/800 inkMuted), announced as a header.
class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 16, 4, 4),
        child: Text(
          label,
          style: hText(context, 13, weight: FontWeight.w800, color: g.inkMuted),
        ),
      ),
    );
  }
}

/// Centred icon + title + body (design's "Find anything" / "Nothing found"
/// blocks): 44 px icon, 17/800 title, 15 inkSoft body.
class _StateBlock extends StatelessWidget {
  const _StateBlock({
    required this.padding,
    required this.icon,
    required this.iconColor,
    required this.title,
    this.body,
    this.action,
  });

  final EdgeInsetsGeometry padding;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return SingleChildScrollView(
      padding: padding,
      child: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 44, color: iconColor),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: hText(context, 17, weight: FontWeight.w800),
            ),
            if (body != null)
              Text(
                body!,
                textAlign: TextAlign.center,
                style: hText(context, 15, color: g.inkSoft, height: 1.5),
              ),
            if (action != null) ...[const SizedBox(height: 16), action!],
          ],
        ),
      ),
    );
  }
}

/// The idle "Find anything in your home" illustration plus the optional
/// keyboard-shortcut tip.
class _IdleIllustration extends StatelessWidget {
  const _IdleIllustration({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.body,
    this.tip,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String body;
  final String? tip;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        children: [
          Icon(icon, size: 44, color: iconColor),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: hText(context, 17, weight: FontWeight.w800),
          ),
          Text(
            body,
            textAlign: TextAlign.center,
            style: hText(context, 15, color: g.inkSoft, height: 1.5),
          ),
          if (tip != null) ...[
            const SizedBox(height: 16),
            Text(
              tip!,
              textAlign: TextAlign.center,
              style: hText(context, 13, color: g.inkMuted),
            ),
          ],
        ],
      ),
    );
  }
}

/// A slim "couldn't load" row with a retry, shown above results that did
/// load (screens, or the sections that made it before the network dropped).
class _InlineNotice extends StatelessWidget {
  const _InlineNotice({
    required this.text,
    required this.retryLabel,
    required this.onRetry,
  });

  final String text;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tone = context.glass.danger;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: tone.bg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 4, 4),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(text, style: hText(context, 14, color: tone.fg)),
              ),
              TextButton(
                onPressed: onRetry,
                style: TextButton.styleFrom(
                  foregroundColor: tone.fg,
                  minimumSize: const Size(44, 44),
                ),
                child: Text(retryLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
