import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../food/data/food_repository.dart';
import '../../../food/models/food_models.dart';
import '../../../supplies/data/supplies_repository.dart';
import '../../../supplies/models/supplies_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingItemLinkResult {
  const ShoppingItemLinkResult({
    required this.id,
    required this.name,
    required this.isFoodItem,
  });

  final String id;
  final String name;
  final bool isFoodItem;
}

class ShoppingItemLinkSheet extends ConsumerStatefulWidget {
  const ShoppingItemLinkSheet({super.key, required this.category});

  final String category;

  @override
  ConsumerState<ShoppingItemLinkSheet> createState() =>
      _ShoppingItemLinkSheetState();
}

class _ShoppingItemLinkSheetState extends ConsumerState<ShoppingItemLinkSheet> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  Timer? _debounce;
  List<_LinkCandidate> _results = const [];
  bool _loading = false;
  bool _searched = false;
  bool _failed = false;
  int _requestSerial = 0;

  bool get _isFood => widget.category != 'supplies';

  @override
  void initState() {
    super.initState();
    _doSearch('');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    setState(() {});
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _doSearch(value.trim());
    });
  }

  Future<void> _doSearch(String query) async {
    final requestId = ++_requestSerial;
    if (mounted) {
      setState(() {
        _loading = true;
        _failed = false;
      });
    }

    try {
      final List<_LinkCandidate> results;
      if (_isFood) {
        final response = await ref
            .read(foodRepositoryProvider)
            .fetchFoodItems(FoodItemQuery(q: query, limit: 50));
        results = response.items
            .map(
              (item) => _LinkCandidate(
            id: item.id,
            name: item.name,
            subtitle: '${item.quantity} ${item.unit.toJson()}'.trim(),
            isFoodItem: true,
          ),
        )
            .toList(growable: false);
      } else {
        final response = await ref
            .read(suppliesRepositoryProvider)
            .fetchSupplyItems(SupplyItemQuery(search: query));
        results = response.items
            .map(
              (item) => _LinkCandidate(
            id: item.id,
            name: item.name,
            subtitle: '${item.quantity} ${item.unit.toJson()}'.trim(),
            isFoodItem: false,
          ),
        )
            .toList(growable: false);
      }

      if (!mounted || requestId != _requestSerial) return;
      setState(() {
        _results = results;
        _loading = false;
        _searched = true;
        _failed = false;
      });
    } catch (_) {
      if (!mounted || requestId != _requestSerial) return;
      setState(() {
        _loading = false;
        _searched = true;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final listHeight = (MediaQuery.sizeOf(context).height * 0.5).clamp(
      220.0,
      440.0,
    );

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: ConstrainedBox(
          constraints: shoppingModalConstraints(context),
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              HoomiSpacing.sm,
              HoomiSpacing.lg,
              MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _isFood
                      ? l10n.shoppingLinkToFoodItem
                      : l10n.shoppingLinkToSuppliesItem,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.shoppingLinkItemSubtitle,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _searchController,
                  focusNode: _searchFocus,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: _isFood
                        ? l10n.shoppingSearchFoodItems
                        : l10n.shoppingSearchSuppliesItems,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                      tooltip: l10n.shoppingClearSearch,
                      onPressed: () {
                        _debounce?.cancel();
                        _searchController.clear();
                        setState(() {});
                        _doSearch('');
                        _searchFocus.requestFocus();
                      },
                      icon: const Icon(Icons.clear),
                    ),
                  ),
                  onChanged: _onQueryChanged,
                  onSubmitted: (value) {
                    _debounce?.cancel();
                    _doSearch(value.trim());
                  },
                ),
                const SizedBox(height: HoomiSpacing.sm),
                SizedBox(
                  height: listHeight,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: _buildResults(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResults(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (_loading && !_searched) {
      return const Center(
        key: ValueKey('loading'),
        child: CircularProgressIndicator(),
      );
    }

    if (_failed) {
      return Center(
        key: const ValueKey('error'),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_outlined,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.shoppingItemLinkSearchFailure,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton.icon(
              onPressed: () => _doSearch(_searchController.text.trim()),
              icon: const Icon(Icons.refresh),
              label: Text(l10n.shoppingRetry),
            ),
          ],
        ),
      );
    }

    if (_searched && _results.isEmpty) {
      return Center(
        key: const ValueKey('empty'),
        child: Text(
          _isFood
              ? l10n.shoppingNoFoodItemsFound
              : l10n.shoppingNoSuppliesItemsFound,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return Stack(
      key: const ValueKey('results'),
      children: [
        ListView.separated(
          itemCount: _results.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final item = _results[index];
            return ListTile(
              title: Text(item.name),
              subtitle: item.subtitle.isEmpty ? null : Text(item.subtitle),
              trailing: Icon(shoppingForwardIcon(context)),
              onTap: () => Navigator.of(context).pop(
                ShoppingItemLinkResult(
                  id: item.id,
                  name: item.name,
                  isFoodItem: item.isFoodItem,
                ),
              ),
            );
          },
        ),
        if (_loading)
          const Align(
            alignment: Alignment.topCenter,
            child: LinearProgressIndicator(),
          ),
      ],
    );
  }
}

class _LinkCandidate {
  const _LinkCandidate({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.isFoodItem,
  });

  final String id;
  final String name;
  final String subtitle;
  final bool isFoodItem;
}