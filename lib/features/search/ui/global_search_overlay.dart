import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../food/data/food_repository.dart';
import '../../food/models/food_models.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../../recipes/data/recipes_repository.dart';
import '../../recipes/models/recipe_models.dart';
import '../../shopping/data/shopping_repository.dart';
import '../../shopping/models/shopping_models.dart';
import '../../supplies/data/supplies_repository.dart';
import '../../supplies/models/supplies_models.dart';
import '../../tags/data/tags_repository.dart';
import '../../tags/models/tag_models.dart';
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

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    final trimmed = value.trim();
    if (trimmed.length < Env.searchMinChars) {
      setState(() {
        _results = [];
        _foodResults = [];
        _supplyResults = [];
        _tagResults = [];
        _locationResults = [];
        _recipeResults = [];
        _shoppingResults = [];
        _error = null;
      });
      return;
    }
    _debounce = Timer(
      const Duration(milliseconds: Env.globalSearchDebounceMsec),
      () => _executeSearch(trimmed),
    );
  }

  Future<void> _executeSearch(String query) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final itemsFuture = ref
          .read(itemsRepositoryProvider)
          .fetchItems(ItemsQuery(search: query, pageSize: 10));
      final foodFuture = ref
          .read(foodRepositoryProvider)
          .fetchFoodItems(FoodItemQuery(q: query, limit: 5));
      final suppliesFuture = ref
          .read(suppliesRepositoryProvider)
          .fetchSupplyItems(SupplyItemQuery(search: query, pageSize: 5));
      final tagsFuture = ref.read(tagsRepositoryProvider).fetchTags();
      final locationsFuture = ref
          .read(locationsRepositoryProvider)
          .fetchLocations();
      final recipesFuture = ref
          .read(recipesRepositoryProvider)
          .fetchRecipes(RecipeQuery(q: query));
      final shoppingFuture = ref
          .read(shoppingRepositoryProvider)
          .fetchLists(const ShoppingListQuery());

      final results = await Future.wait([
        itemsFuture,
        foodFuture,
        suppliesFuture,
        tagsFuture,
        locationsFuture,
        recipesFuture,
        shoppingFuture,
      ]);

      if (!mounted) return;

      final itemsPage = results[0] as ItemsPage;
      final foodPage = results[1] as FoodItemPaginatedResult;
      final suppliesPage = results[2] as SupplyItemPaginatedResult;
      final tagsList = results[3] as List<InventoryTag>;
      final locationsList = results[4] as List<LocationSummary>;
      final recipeList = results[5] as List<RecipeOutSummary>;
      final shoppingList = results[6] as List<ShoppingListOut>;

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

      setState(() {
        _results = itemsPage.items;
        _foodResults = foodPage.items;
        _supplyResults = suppliesPage.items;
        _tagResults = filteredTags;
        _locationResults = filteredLocations;
        _recipeResults = recipeList;
        _shoppingResults = filteredShopping;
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
        _results = [];
        _foodResults = [];
        _supplyResults = [];
        _tagResults = [];
        _locationResults = [];
        _recipeResults = [];
        _shoppingResults = [];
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

    final hasAnyResults =
        _results.isNotEmpty ||
        _foodResults.isNotEmpty ||
        _supplyResults.isNotEmpty ||
        _tagResults.isNotEmpty ||
        _locationResults.isNotEmpty ||
        _recipeResults.isNotEmpty ||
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
      final hasPantryResults =
          _foodResults.isNotEmpty ||
          _supplyResults.isNotEmpty ||
          _tagResults.isNotEmpty ||
          _locationResults.isNotEmpty ||
          _recipeResults.isNotEmpty;

      final otherPantryResults = hasPantryResults;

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
                  label: const Text('Shopping'),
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
          if (otherPantryResults ||
              (_showShopping && _shoppingResults.isNotEmpty))
            _PantrySearchSection(
              foodResults: _foodResults,
              supplyResults: _supplyResults,
              tagResults: _tagResults,
              locationResults: _locationResults,
              recipeResults: _recipeResults,
              shoppingResults: _showShopping
                  ? _shoppingResults
                  : const <ShoppingListOut>[],
              onClose: () => Navigator.of(context).pop(),
              onNavigate: (route) => context.go(route),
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

/// Displays pantry domain results (food items, supplies, tags, locations,
/// recipes, shopping lists) in a labelled section below the main items
/// results.
class _PantrySearchSection extends StatelessWidget {
  const _PantrySearchSection({
    required this.foodResults,
    required this.supplyResults,
    required this.tagResults,
    required this.locationResults,
    required this.recipeResults,
    required this.shoppingResults,
    required this.onClose,
    required this.onNavigate,
  });

  final List<FoodItemOut> foodResults;
  final List<SupplyItemOut> supplyResults;
  final List<InventoryTag> tagResults;
  final List<LocationSummary> locationResults;
  final List<RecipeOutSummary> recipeResults;
  final List<ShoppingListOut> shoppingResults;
  final VoidCallback onClose;
  final void Function(String route) onNavigate;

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

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: rows);
  }
}
