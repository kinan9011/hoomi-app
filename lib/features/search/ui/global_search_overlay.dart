import 'dart:async';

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
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../data/recent_searches_store.dart';
import '../data/search_repository.dart';
import 'search_result_tile.dart';

/// Results are centred and capped at this width on tablets/desktops so rows
/// don't stretch across a 1600px window.
const double _maxContentWidth = 720;

/// Max rows shown per client-filtered section.
const int _perSection = 5;

/// Full-screen search overlay with debounced fan-out search across every
/// usable module, a "Screens" section for name-based navigation, and recent
/// search suggestions.
///
/// Open via [GlobalSearchOverlay.show].
class GlobalSearchOverlay extends ConsumerStatefulWidget {
  const GlobalSearchOverlay({super.key});

  /// Opens the search overlay as a full-screen dialog with a slide-from-top
  /// transition (skipped when the platform asks for reduced motion).
  static void show(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Theme.of(context).colorScheme.scrim.withValues(alpha: 0.54),
      transitionDuration: reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 300),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -1),
            end: Offset.zero,
          ).animate(curved),
          child: child,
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
    this.module,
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

  /// Null for core kinds, which are never gated.
  final HoomiModule? module;

  /// False where the server's subtitle is a raw enum (list status, meter
  /// type, printer status).
  final bool showSubtitle;
}

final Map<String, _KindSpec> _kinds = {
  'item': _KindSpec(
    section: 'item',
    label: (l) => l.moduleShortItems,
    icon: Icons.inventory_2_outlined,
    route: (id) => Routes.itemsDetail_(id: id),
  ),
  'location': _KindSpec(
    section: 'location',
    label: (l) => l.moduleShortRooms,
    icon: Icons.location_on_outlined,
    route: (id) => Routes.locationDetail_(id: id),
  ),
  'tag': _KindSpec(
    section: 'tag',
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
    module: HoomiModule.maintenance,
  ),
  'pantry.food': _KindSpec(
    section: 'food',
    label: (l) => l.moduleShortPantry,
    icon: Icons.set_meal_outlined,
    route: (id) => Routes.pantryFoodDetail_(id: id),
    module: HoomiModule.food,
  ),
  'pantry.supplies': _KindSpec(
    section: 'supplies',
    label: (l) => l.moduleShortSupplies,
    icon: Icons.cleaning_services_outlined,
    route: (id) => Routes.pantrySuppliesDetail_(id: id),
    module: HoomiModule.supplies,
  ),
  'pantry.recipe': _KindSpec(
    section: 'recipe',
    label: (l) => l.moduleShortRecipes,
    icon: Icons.menu_book_outlined,
    route: (id) => Routes.recipesDetail_(id: id),
    module: HoomiModule.recipes,
  ),
  'pantry.shopping_list': _KindSpec(
    section: 'shopping',
    label: (l) => l.shoppingListsTitle,
    icon: Icons.shopping_cart_outlined,
    route: (id) => Routes.shoppingListDetail_(id: id),
    module: HoomiModule.shopping,
    showSubtitle: false,
  ),
  'pantry.store': _KindSpec(
    section: 'store',
    label: (l) => l.shoppingStoresTitle,
    icon: Icons.storefront_outlined,
    route: (id) => Routes.shoppingStoreDetail_(id: id),
    module: HoomiModule.shopping,
  ),
  'wardrobe.item': _KindSpec(
    section: 'wardrobe',
    label: (l) => l.moduleShortWardrobe,
    icon: Icons.checkroom_outlined,
    route: (id) => Routes.wardrobeItemDetail_(id: id),
    module: HoomiModule.wardrobe,
  ),
  'expenses.transaction': _KindSpec(
    section: 'transaction',
    label: (l) => l.moduleShortMoney,
    icon: Icons.receipt_long_outlined,
    route: (id) => Routes.expensesTransactionDetail_(txId: id),
    module: HoomiModule.expenses,
  ),
  'expenses.account': _KindSpec(
    section: 'account',
    label: (l) => l.drawerSubAccounts,
    icon: Icons.account_balance_wallet_outlined,
    route: (id) => Routes.expensesWalletDetail_(id: id),
    module: HoomiModule.expenses,
  ),
  'subscriptions.subscription': _KindSpec(
    section: 'subscription',
    label: (l) => l.moduleShortSubscriptions,
    icon: Icons.subscriptions_outlined,
    route: (id) => Routes.subscriptionTrackerDetail_(id: id),
    module: HoomiModule.subscriptionTracker,
  ),
  'printing.spool': _KindSpec(
    section: 'spool',
    label: (l) => l.moduleShortPrinting,
    icon: Icons.print_outlined,
    route: (id) => Routes.printingSpoolDetail_(id: id),
    module: HoomiModule.printing,
  ),
  'printing.printer': _KindSpec(
    section: 'printer',
    label: (l) => l.drawerSubPrinters,
    icon: Icons.precision_manufacturing_outlined,
    route: (id) => Routes.printingPrinterDetail_(id: id),
    module: HoomiModule.printing,
    showSubtitle: false,
  ),
  'utilities.meter': _KindSpec(
    section: 'utilities',
    label: (l) => l.moduleShortUtilities,
    icon: Icons.speed_outlined,
    route: (id) => Routes.meterDetail_(id: id),
    module: HoomiModule.utilities,
    showSubtitle: false,
  ),
  // A contract hit opens its meter; without a parentId, the utilities home.
  'utilities.contract': _KindSpec(
    section: 'utilities',
    label: (l) => l.moduleShortUtilities,
    icon: Icons.description_outlined,
    route: (_) => Routes.utilitiesRoot_,
    parentRoute: (meterId) => Routes.meterDetail_(id: meterId),
    module: HoomiModule.utilities,
  ),
};

/// One section of results: hits of one or more kinds under one header.
class _Section {
  _Section(this.spec);

  final _KindSpec spec;
  final List<(SearchHit, _KindSpec)> hits = [];
}

/// Groups [hits] into sections in server order, drops kinds the app can't
/// show or the user can't use, and caps each section at [_perSection].
List<_Section> _group(Iterable<SearchHit> hits, Set<String> usable) {
  final sections = <String, _Section>{};
  for (final hit in hits) {
    final spec = _kinds[hit.kind];
    if (spec == null) continue;
    if (spec.module != null && !usable.contains(spec.module!.id)) continue;
    final section = sections.putIfAbsent(spec.section, () => _Section(spec));
    if (section.hits.length < _perSection) section.hits.add((hit, spec));
  }
  return sections.values.toList(growable: false);
}

class _GlobalSearchOverlayState extends ConsumerState<GlobalSearchOverlay> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  CancelToken? _cancelToken;
  List<SearchHit> _hits = const [];
  List<String> _recentSearches = [];

  /// True from the first keystroke of a query until its results land, so the
  /// debounce window shows progress instead of a premature "No results".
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

  /// One `GET /search` call (SN7) replaces the old per-module fan-out; the
  /// server searches every module the user may use in this collection.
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
          .search(query, cancelToken: cancelToken);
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final hasText = _controller.text.isNotEmpty;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).maybePop(),
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          titleSpacing: HoomiSpacing.sm,
          title: _constrained(
            TextField(
              controller: _controller,
              autofocus: true,
              autocorrect: false,
              textInputAction: TextInputAction.search,
              onChanged: _onSearchChanged,
              onSubmitted: _searchNow,
              decoration: InputDecoration(
                hintText: l10n.globalSearchPlaceholder,
                border: InputBorder.none,
                filled: false,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: hasText
                      ? l10n.clearSearch
                      : MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      _controller.clear();
                      _onSearchChanged('');
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ),
            ),
          ),
        ),
        body: SafeArea(child: _constrained(_buildBody(l10n, theme))),
      ),
    );
  }

  Widget _constrained(Widget child) => Align(
    alignment: AlignmentDirectional.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _maxContentWidth),
      child: child,
    ),
  );

  Widget _buildBody(AppLocalizations l10n, ThemeData theme) {
    final queryText = _controller.text.trim();

    if (queryText.isEmpty) {
      if (_recentSearches.isNotEmpty) {
        return _buildRecentSearches(l10n, theme);
      }
      return _stateView(
        Icons.search,
        l10n.globalSearchHint,
        subtitle: l10n.globalSearchHintBody,
        action: _shortcutTip(l10n, theme),
      );
    }

    if (queryText.length < Env.searchMinChars) {
      return _stateView(
        Icons.search,
        l10n.globalSearchHint,
        subtitle: l10n.searchMinCharsHint(Env.searchMinChars),
      );
    }

    final screens = _matchingScreens(queryText, l10n);
    final sections = _group(_hits, ref.watch(usableModulesProvider));
    if (sections.isEmpty && screens.isEmpty) {
      if (_isLoading) {
        return const Align(
          alignment: AlignmentDirectional.topCenter,
          child: LinearProgressIndicator(minHeight: 2),
        );
      }
      if (_failure != null) {
        return _stateView(
          _failure == _SearchFailure.offline
              ? Icons.cloud_off_outlined
              : Icons.error_outline,
          _failureText(l10n),
          action: FilledButton.tonalIcon(
            onPressed: () => _searchNow(_controller.text),
            icon: const Icon(Icons.refresh),
            label: Text(l10n.commonRetry),
          ),
        );
      }
      return _stateView(
        Icons.search_off,
        l10n.globalSearchNoResults,
        subtitle: l10n.globalSearchNoResultsBody,
      );
    }

    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.lg),
      children: [
        if (_isLoading) const LinearProgressIndicator(minHeight: 2),
        if (!_isLoading && _failure != null)
          _InlineNotice(
            text: _failureText(l10n),
            retryLabel: l10n.commonRetry,
            onRetry: () => _searchNow(_controller.text),
          ),
        ..._buildSections(l10n, queryText, sections, screens),
      ],
    );
  }

  String _failureText(AppLocalizations l10n) =>
      _failure == _SearchFailure.offline
      ? l10n.searchOfflineError
      : l10n.globalSearchError;

  List<Widget> _buildSections(
    AppLocalizations l10n,
    String query,
    List<_Section> sections,
    List<RouteSpec> screens,
  ) {
    return [
      for (final section in sections) ...[
        _SectionHeader(section.spec.label(l10n)),
        for (final (hit, spec) in section.hits)
          SearchResultTile(
            icon: spec.icon,
            title: hit.title.isNotEmpty ? hit.title : hit.subtitle,
            subtitle:
                spec.showSubtitle &&
                    hit.title.isNotEmpty &&
                    hit.subtitle.isNotEmpty
                ? hit.subtitle
                : null,
            query: query,
            onTap: _onHitTap(hit, spec),
          ),
      ],
      if (screens.isNotEmpty) ...[
        _SectionHeader(l10n.globalSearchScreensSection),
        for (final screen in screens)
          SearchResultTile(
            icon: drawerIcon(screen.id),
            title: drawerLabel(screen.id, l10n),
            query: query,
            onTap: () => _closeThen(
              (router) => isShellRoute(screen.path)
                  ? router.go(screen.path)
                  : router.push(screen.path),
            ),
          ),
      ],
    ];
  }

  /// "Press Ctrl+K anywhere" — only where a hardware keyboard is the norm.
  Widget? _shortcutTip(AppLocalizations l10n, ThemeData theme) {
    final platform = defaultTargetPlatform;
    final isDesktop =
        platform == TargetPlatform.macOS ||
        platform == TargetPlatform.windows ||
        platform == TargetPlatform.linux;
    if (!isDesktop) return null;
    return Text(
      l10n.searchShortcutTip(
        platform == TargetPlatform.macOS ? '⌘K' : 'Ctrl+K',
      ),
      textAlign: TextAlign.center,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }

  /// A centred state view that scrolls instead of overflowing on short
  /// screens or at large text scales.
  Widget _stateView(
    IconData icon,
    String title, {
    String? subtitle,
    Widget? action,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: EmptyStateView(
            icon: icon,
            title: title,
            subtitle: subtitle,
            action: action,
          ),
        ),
      ),
    );
  }

  Widget _buildRecentSearches(AppLocalizations l10n, ThemeData theme) {
    final colors = theme.extension<HoomiColors>()!;
    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  l10n.globalSearchRecent,
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Flexible(
              child: TextButton(
                onPressed: _clearRecent,
                child: Text(
                  l10n.globalSearchClearRecent,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: [
            for (final query in _recentSearches)
              ActionChip(
                avatar: Icon(Icons.history, size: 18, color: colors.inkSoft),
                label: Text(
                  query,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                backgroundColor: colors.surfaceAlt,
                onPressed: () => _onRecentTap(query),
              ),
          ],
        ),
      ],
    );
  }
}

/// A result-group label ("Inventory", "Recipes", …), announced as a header.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.xs,
        ),
        child: Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        0,
      ),
      child: Material(
        color: scheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xs,
            HoomiSpacing.xs,
            HoomiSpacing.xs,
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Text(
                  text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onErrorContainer,
                  ),
                ),
              ),
              TextButton(onPressed: onRetry, child: Text(retryLabel)),
            ],
          ),
        ),
      ),
    );
  }
}
