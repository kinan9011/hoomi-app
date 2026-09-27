import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
import '../../expenses/data/expenses_repository.dart';
import '../../expenses/models/expenses_models.dart';
import '../../expenses/models/transaction_query.dart';
import '../../food/data/food_repository.dart';
import '../../food/models/food_models.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../../maintenance/data/maintenance_repository.dart';
import '../../printing/data/printing_repository.dart';
import '../../printing/models/printing_models.dart';
import '../../recipes/data/recipes_repository.dart';
import '../../recipes/models/recipe_models.dart';
import '../../shopping/data/shopping_repository.dart';
import '../../shopping/models/shopping_models.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../subscription_tracker/models/subscription_tracker_models.dart';
import '../../supplies/data/supplies_repository.dart';
import '../../supplies/models/supplies_models.dart';
import '../../tags/data/tags_repository.dart';
import '../../tags/models/tag_models.dart';
import '../../wardrobe/data/wardrobe_items_repository.dart';
import '../../wardrobe/models/wardrobe_core_models.dart';
import '../data/recent_searches_store.dart';
import 'search_result_tile.dart';

/// Full-screen search overlay with debounced server search, result tiles, and
/// recent search suggestions.
///
/// Open via [GlobalSearchOverlay.show].
class GlobalSearchOverlay extends ConsumerStatefulWidget {
  const GlobalSearchOverlay({super.key});

  /// Opens the search overlay as a full-screen dialog with a slide-from-top
  /// transition.
  static void show(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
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

class _GlobalSearchOverlayState extends ConsumerState<GlobalSearchOverlay> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  List<ItemSummary> _results = [];
  List<FoodItemOut> _foodResults = [];
  List<SupplyItemOut> _supplyResults = [];
  List<InventoryTag> _tagResults = [];
  List<LocationSummary> _locationResults = [];
  List<RecipeOutSummary> _recipeResults = [];
  List<ShoppingListOut> _shoppingResults = [];
  List<WardrobeSearchHit> _wardrobeResults = [];
  List<TransactionOut> _transactionResults = [];
  List<TrackedSubscriptionOut> _subscriptionResults = [];
  List<MaintenanceEntrySummary> _maintenanceResults = [];
  List<SpoolOut> _spoolResults = [];
  List<RouteSpec> _screenResults = [];
  List<String> _recentSearches = [];
  bool _isLoading = false;
  bool _showShopping = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadRecent();
  }

  Future<void> _loadRecent() async {
    final recent = await ref.read(recentSearchesStoreProvider).load();
    if (mounted) {
      setState(() => _recentSearches = recent);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _clearResults() {
    _results = [];
    _foodResults = [];
    _supplyResults = [];
    _tagResults = [];
    _locationResults = [];
    _recipeResults = [];
    _shoppingResults = [];
    _wardrobeResults = [];
    _transactionResults = [];
    _subscriptionResults = [];
    _maintenanceResults = [];
    _spoolResults = [];
    _screenResults = [];
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    final trimmed = value.trim();
    if (trimmed.length < Env.searchMinChars) {
      setState(() {
        _clearResults();
        _error = null;
      });
      return;
    }
    _debounce = Timer(
      const Duration(milliseconds: Env.globalSearchDebounceMsec),
      () => _executeSearch(trimmed),
    );
  }

  /// Runs [body] and returns [fallback] on any failure, so one source dying
  /// (a flaky endpoint, a disabled/402 module slipping through) never blanks
  /// the whole results screen — matches the dashboard upcoming-strip pattern.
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

  Future<void> _executeSearch(String query) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final usable = ref.read(usableModulesProvider);
    bool isUsable(HoomiModule module) => usable.contains(module.id);

    try {
      final itemsFuture = _safe(
        'items',
        const ItemsPage(page: 1, pageSize: 10, total: 0, items: []),
        () => ref
            .read(itemsRepositoryProvider)
            .fetchItems(ItemsQuery(search: query, pageSize: 10)),
      );
      final foodFuture = isUsable(HoomiModule.food)
          ? _safe(
              'food',
              const FoodItemPaginatedResult(items: [], total: 0),
              () => ref
                  .read(foodRepositoryProvider)
                  .fetchFoodItems(FoodItemQuery(q: query, limit: 5)),
            )
          : Future.value(const FoodItemPaginatedResult(items: [], total: 0));
      final suppliesFuture = isUsable(HoomiModule.supplies)
          ? _safe(
              'supplies',
              const SupplyItemPaginatedResult(items: [], total: 0),
              () => ref
                  .read(suppliesRepositoryProvider)
                  .fetchSupplyItems(
                    SupplyItemQuery(search: query, pageSize: 5),
                  ),
            )
          : Future.value(const SupplyItemPaginatedResult(items: [], total: 0));
      final tagsFuture = _safe(
        'tags',
        const <InventoryTag>[],
        () => ref.read(tagsRepositoryProvider).fetchTags(),
      );
      final locationsFuture = _safe(
        'locations',
        const <LocationSummary>[],
        () => ref.read(locationsRepositoryProvider).fetchLocations(),
      );
      final recipesFuture = isUsable(HoomiModule.recipes)
          ? _safe(
              'recipes',
              const <RecipeOutSummary>[],
              () => ref
                  .read(recipesRepositoryProvider)
                  .fetchRecipes(RecipeQuery(q: query)),
            )
          : Future.value(const <RecipeOutSummary>[]);
      final shoppingFuture = isUsable(HoomiModule.shopping)
          ? _safe(
              'shopping',
              const <ShoppingListOut>[],
              () => ref
                  .read(shoppingRepositoryProvider)
                  .fetchLists(const ShoppingListQuery()),
            )
          : Future.value(const <ShoppingListOut>[]);
      final wardrobeFuture = isUsable(HoomiModule.wardrobe)
          ? _safe(
              'wardrobe',
              const <WardrobeSearchHit>[],
              () async =>
                  (await ref
                          .read(wardrobeItemsRepositoryProvider)
                          .search(
                            WardrobeSearchRequest(query: query, limit: 5),
                          ))
                      .hits,
            )
          : Future.value(const <WardrobeSearchHit>[]);
      final transactionsFuture = isUsable(HoomiModule.expenses)
          ? _safe(
              'transactions',
              const <TransactionOut>[],
              () async =>
                  (await ref
                          .read(expensesRepositoryProvider)
                          .fetchTransactions(
                            TransactionQuery(
                              page: 1,
                              pageSize: 5,
                              keyword: query,
                            ),
                          ))
                      .transactions,
            )
          : Future.value(const <TransactionOut>[]);
      final subscriptionsFuture = isUsable(HoomiModule.subscriptionTracker)
          ? _safe(
              'subscriptions',
              const <TrackedSubscriptionOut>[],
              () async =>
                  (await ref
                          .read(subscriptionTrackerRepositoryProvider)
                          .fetchSubscriptions(
                            query: SubscriptionListQuery(
                              search: query,
                              limit: 5,
                            ),
                          ))
                      .data,
            )
          : Future.value(const <TrackedSubscriptionOut>[]);
      final maintenanceFuture = isUsable(HoomiModule.maintenance)
          ? _safe(
              'maintenance',
              const <MaintenanceEntrySummary>[],
              () async =>
                  (await ref
                          .read(maintenanceRepositoryProvider)
                          .fetchMaintenance(
                            status: 'scheduled',
                            page: 1,
                            pageSize: 50,
                          ))
                      .items,
            )
          : Future.value(const <MaintenanceEntrySummary>[]);
      final spoolsFuture = isUsable(HoomiModule.printing)
          ? _safe(
              'printing',
              const <SpoolOut>[],
              () => ref.read(printingRepositoryProvider).fetchSpools(),
            )
          : Future.value(const <SpoolOut>[]);

      final results = await Future.wait([
        itemsFuture,
        foodFuture,
        suppliesFuture,
        tagsFuture,
        locationsFuture,
        recipesFuture,
        shoppingFuture,
        wardrobeFuture,
        transactionsFuture,
        subscriptionsFuture,
        maintenanceFuture,
        spoolsFuture,
      ]);

      if (!mounted) return;

      final itemsPage = results[0] as ItemsPage;
      final foodPage = results[1] as FoodItemPaginatedResult;
      final suppliesPage = results[2] as SupplyItemPaginatedResult;
      final tagsList = results[3] as List<InventoryTag>;
      final locationsList = results[4] as List<LocationSummary>;
      final recipeList = results[5] as List<RecipeOutSummary>;
      final shoppingList = results[6] as List<ShoppingListOut>;
      final wardrobeList = results[7] as List<WardrobeSearchHit>;
      final transactionList = results[8] as List<TransactionOut>;
      final subscriptionList = results[9] as List<TrackedSubscriptionOut>;
      final maintenanceList = results[10] as List<MaintenanceEntrySummary>;
      final spoolList = results[11] as List<SpoolOut>;

      final lower = query.toLowerCase();
      final filteredTags = tagsList
          .where((t) => t.name.toLowerCase().contains(lower))
          .take(5)
          .toList(growable: false);
      final filteredLocations = locationsList
          .where((l) => l.name.toLowerCase().contains(lower))
          .take(5)
          .toList(growable: false);
      final filteredShopping = shoppingList
          .where((l) => l.name.toLowerCase().contains(lower))
          .take(5)
          .toList(growable: false);
      final filteredMaintenance = maintenanceList
          .where((m) => m.name.toLowerCase().contains(lower))
          .take(5)
          .toList(growable: false);
      final filteredSpools = spoolList
          .where(
            (s) => (s.filament?.name ?? s.lotNumber ?? '')
                .toLowerCase()
                .contains(lower),
          )
          .take(5)
          .toList(growable: false);
      final screenResults = drawerEntries(
        enabled: usable,
      ).where((r) => !r.params.contains('id')).toList(growable: false);

      setState(() {
        _results = itemsPage.items;
        _foodResults = foodPage.items;
        _supplyResults = suppliesPage.items;
        _tagResults = filteredTags;
        _locationResults = filteredLocations;
        _recipeResults = recipeList;
        _shoppingResults = filteredShopping;
        _wardrobeResults = wardrobeList;
        _transactionResults = transactionList;
        _subscriptionResults = subscriptionList;
        _maintenanceResults = filteredMaintenance;
        _spoolResults = filteredSpools;
        _screenResults = screenResults;
        _isLoading = false;
      });

      // Persist the successful query to recent searches.
      await ref.read(recentSearchesStoreProvider).add(query);
      await _loadRecent();
    } catch (e) {
      printLog('[GlobalSearchOverlay] _executeSearch failed: $e');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        _error = l10n.globalSearchError;
        _clearResults();
        _isLoading = false;
      });
    }
  }

  void _onResultTap(ItemSummary item) {
    Navigator.of(context).pop();
    context.go(Routes.itemsDetail_(id: item.id));
  }

  void _onRecentTap(String query) {
    _controller.text = query;
    _controller.selection = TextSelection.collapsed(offset: query.length);
    _onSearchChanged(query);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: TextField(
          controller: _controller,
          autofocus: true,
          onChanged: _onSearchChanged,
          decoration: InputDecoration(
            hintText: l10n.globalSearchPlaceholder,
            border: InputBorder.none,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              icon: const Icon(Icons.close),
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
      body: SafeArea(child: _buildBody(l10n, theme)),
    );
  }

  Widget _buildBody(AppLocalizations l10n, ThemeData theme) {
    // Error state.
    if (_error != null) {
      return EmptyStateView(icon: Icons.error_outline, title: _error!);
    }

    final queryText = _controller.text.trim();

    // Empty query — show recent searches or hint.
    if (queryText.isEmpty) {
      if (_recentSearches.isNotEmpty) {
        return _buildRecentSearches(l10n, theme);
      }
      return EmptyStateView(
        icon: Icons.search,
        title: l10n.globalSearchHint,
        subtitle: l10n.globalSearchHintBody,
      );
    }

    // Loading indicator above results area.
    if (_isLoading) {
      return Column(
        children: [const LinearProgressIndicator(minHeight: 2), const Spacer()],
      );
    }

    final matchingScreens = _screenResults
        .where(
          (r) => drawerLabel(
            r.id,
            l10n,
          ).toLowerCase().contains(queryText.toLowerCase()),
        )
        .take(8)
        .toList(growable: false);

    final hasAnyResults =
        _results.isNotEmpty ||
        _foodResults.isNotEmpty ||
        _supplyResults.isNotEmpty ||
        _tagResults.isNotEmpty ||
        _locationResults.isNotEmpty ||
        _recipeResults.isNotEmpty ||
        _wardrobeResults.isNotEmpty ||
        _transactionResults.isNotEmpty ||
        _subscriptionResults.isNotEmpty ||
        _maintenanceResults.isNotEmpty ||
        _spoolResults.isNotEmpty ||
        matchingScreens.isNotEmpty ||
        (_showShopping && _shoppingResults.isNotEmpty);

    // No results.
    if (!hasAnyResults && queryText.length >= Env.searchMinChars) {
      return EmptyStateView(
        icon: Icons.search_off,
        title: l10n.globalSearchNoResults,
        subtitle: l10n.globalSearchNoResultsBody,
      );
    }

    // Results list.
    if (hasAnyResults) {
      final hasOtherResults =
          _foodResults.isNotEmpty ||
          _supplyResults.isNotEmpty ||
          _tagResults.isNotEmpty ||
          _locationResults.isNotEmpty ||
          _recipeResults.isNotEmpty ||
          _wardrobeResults.isNotEmpty ||
          _transactionResults.isNotEmpty ||
          _subscriptionResults.isNotEmpty ||
          _maintenanceResults.isNotEmpty ||
          _spoolResults.isNotEmpty ||
          matchingScreens.isNotEmpty;

      return ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: Wrap(
              spacing: HoomiSpacing.sm,
              children: [
                FilterChip(
                  label: Text(l10n.shoppingModule),
                  selected: _showShopping,
                  onSelected: (v) => setState(() => _showShopping = v),
                ),
              ],
            ),
          ),
          if (_results.isNotEmpty)
            ...List.generate(_results.length * 2 - 1, (index) {
              if (index.isOdd) return const Divider(height: 1);
              final item = _results[index ~/ 2];
              return SearchResultTile(
                item: item,
                query: queryText,
                onTap: () => _onResultTap(item),
              );
            }),
          if (hasOtherResults || (_showShopping && _shoppingResults.isNotEmpty))
            _OtherSearchSection(
              foodResults: _foodResults,
              supplyResults: _supplyResults,
              tagResults: _tagResults,
              locationResults: _locationResults,
              recipeResults: _recipeResults,
              shoppingResults: _showShopping
                  ? _shoppingResults
                  : const <ShoppingListOut>[],
              wardrobeResults: _wardrobeResults,
              transactionResults: _transactionResults,
              subscriptionResults: _subscriptionResults,
              maintenanceResults: _maintenanceResults,
              spoolResults: _spoolResults,
              screenResults: matchingScreens,
              onClose: () => Navigator.of(context).pop(),
              onNavigate: (route) => context.go(route),
              onOpenScreen: (route) => openModuleRoute(context, route),
            ),
        ],
      );
    }

    // Typing but below min chars — show hint.
    return EmptyStateView(
      icon: Icons.search,
      title: l10n.globalSearchHint,
      subtitle: l10n.globalSearchHintBody,
    );
  }

  Widget _buildRecentSearches(AppLocalizations l10n, ThemeData theme) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.globalSearchRecent, style: theme.textTheme.titleMedium),
              TextButton(
                onPressed: () async {
                  await ref.read(recentSearchesStoreProvider).clear();
                  await _loadRecent();
                },
                child: Text(l10n.globalSearchClearRecent),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: _recentSearches.map((query) {
              return ActionChip(
                label: Text(query),
                backgroundColor: colors.surfaceAlt,
                onPressed: () => _onRecentTap(query),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

/// Displays every non-item domain's results (pantry, wardrobe, expenses,
/// subscriptions, maintenance, printing, shopping) plus a "Screens" section
/// for name-based navigation, each in its own labelled group below the main
/// items results.
class _OtherSearchSection extends StatelessWidget {
  const _OtherSearchSection({
    required this.foodResults,
    required this.supplyResults,
    required this.tagResults,
    required this.locationResults,
    required this.recipeResults,
    required this.shoppingResults,
    required this.wardrobeResults,
    required this.transactionResults,
    required this.subscriptionResults,
    required this.maintenanceResults,
    required this.spoolResults,
    required this.screenResults,
    required this.onClose,
    required this.onNavigate,
    required this.onOpenScreen,
  });

  final List<FoodItemOut> foodResults;
  final List<SupplyItemOut> supplyResults;
  final List<InventoryTag> tagResults;
  final List<LocationSummary> locationResults;
  final List<RecipeOutSummary> recipeResults;
  final List<ShoppingListOut> shoppingResults;
  final List<WardrobeSearchHit> wardrobeResults;
  final List<TransactionOut> transactionResults;
  final List<TrackedSubscriptionOut> subscriptionResults;
  final List<MaintenanceEntrySummary> maintenanceResults;
  final List<SpoolOut> spoolResults;
  final List<RouteSpec> screenResults;
  final VoidCallback onClose;
  final void Function(String route) onNavigate;
  final void Function(String route) onOpenScreen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final rows = <Widget>[];
    bool addedAny = false;

    void addSectionHeader(String label) {
      if (!addedAny) {
        rows.add(
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: Text('Pantry', style: theme.textTheme.titleSmall),
          ),
        );
      }
      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.xs,
          ),
          child: Text(label, style: theme.textTheme.labelLarge),
        ),
      );
    }

    void addDivider() {
      if (addedAny) rows.add(const Divider(height: 1));
    }

    if (foodResults.isNotEmpty) {
      addSectionHeader(l10n.foodModule);
      for (final food in foodResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.set_meal_outlined),
            title: Text(food.name),
            onTap: () {
              onClose();
              onNavigate(Routes.pantryFoodDetail_(id: food.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (supplyResults.isNotEmpty) {
      addSectionHeader(l10n.suppliesModule);
      for (final supply in supplyResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: Text(supply.name),
            subtitle: supply.category != null
                ? Text(supply.category!.name)
                : null,
            onTap: () {
              onClose();
              onNavigate(Routes.pantrySuppliesDetail_(id: supply.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (tagResults.isNotEmpty) {
      addSectionHeader(l10n.navTags);
      for (final tag in tagResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.label_outlined),
            title: Text(tag.name),
            subtitle: tag.description.isNotEmpty ? Text(tag.description) : null,
            onTap: () {
              onClose();
              onNavigate(Routes.tagDetail_(id: tag.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (locationResults.isNotEmpty) {
      addSectionHeader(l10n.locationsModule);
      for (final location in locationResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.location_on_outlined),
            title: Text(location.name),
            onTap: () {
              onClose();
              onNavigate(Routes.locationDetail_(id: location.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (recipeResults.isNotEmpty) {
      addSectionHeader(l10n.recipesModule);
      for (final recipe in recipeResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.menu_book_outlined),
            title: Text(recipe.name),
            onTap: () {
              onClose();
              onNavigate(Routes.recipesDetail_(id: recipe.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (shoppingResults.isNotEmpty) {
      addSectionHeader(l10n.shoppingListsTitle);
      for (final list in shoppingResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.shopping_cart_outlined),
            title: Text(list.name),
            onTap: () {
              onClose();
              onNavigate(Routes.shoppingListDetail_(id: list.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (wardrobeResults.isNotEmpty) {
      addSectionHeader(l10n.wardrobeModule);
      for (final hit in wardrobeResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.checkroom_outlined),
            title: Text(hit.name),
            onTap: () {
              onClose();
              onNavigate(Routes.wardrobeItemDetail_(id: hit.itemId));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (transactionResults.isNotEmpty) {
      addSectionHeader(l10n.expensesModule);
      for (final tx in transactionResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: Text(tx.comment.isNotEmpty ? tx.comment : tx.merchant),
            onTap: () {
              onClose();
              onNavigate(Routes.expensesTransactionDetail_(txId: tx.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (subscriptionResults.isNotEmpty) {
      addSectionHeader(l10n.subTrackerModule);
      for (final sub in subscriptionResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.subscriptions_outlined),
            title: Text(sub.name),
            onTap: () {
              onClose();
              onNavigate(Routes.subscriptionTrackerDetail_(id: sub.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (maintenanceResults.isNotEmpty) {
      addSectionHeader(l10n.maintenanceModule);
      for (final entry in maintenanceResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.build_outlined),
            title: Text(entry.name),
            onTap: () {
              onClose();
              onNavigate(Routes.itemsDetail_(id: entry.itemId));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (spoolResults.isNotEmpty) {
      addSectionHeader(l10n.threeDPrintingModule);
      for (final spool in spoolResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: const Icon(Icons.print_outlined),
            title: Text(spool.filament?.name ?? spool.lotNumber ?? spool.id),
            onTap: () {
              onClose();
              onNavigate(Routes.printingSpoolDetail_(id: spool.id));
            },
          ),
        );
        addedAny = true;
      }
    }

    if (screenResults.isNotEmpty) {
      addSectionHeader(l10n.globalSearchScreensSection);
      for (final screen in screenResults) {
        addDivider();
        rows.add(
          ListTile(
            leading: Icon(drawerIcon(screen.id)),
            title: Text(drawerLabel(screen.id, l10n)),
            onTap: () {
              onClose();
              onOpenScreen(screen.path);
            },
          ),
        );
        addedAny = true;
      }
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: rows);
  }
}
