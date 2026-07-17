import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../food/data/food_repository.dart';
import '../../../food/models/food_models.dart';
import '../../../supplies/data/supplies_repository.dart';
import '../../../supplies/models/supplies_models.dart';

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
  List<_LinkCandidate> _results = [];
  bool _loading = false;
  bool _searched = false;

  @override
  void initState() {
    super.initState();
    _doSearch('');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _isFood => widget.category != 'supplies';

  Future<void> _doSearch(String query) async {
    setState(() => _loading = true);
    try {
      if (_isFood) {
        final repo = ref.read(foodRepositoryProvider);
        final result = await repo.fetchFoodItems(
          FoodItemQuery(q: query, limit: 50),
        );
        _results = result.items
            .map(
              (e) => _LinkCandidate(
                id: e.id,
                name: e.name,
                subtitle: '${e.quantity} ${e.unit.toJson()}',
                isFoodItem: true,
              ),
            )
            .toList();
      } else {
        final repo = ref.read(suppliesRepositoryProvider);
        final result = await repo.fetchSupplyItems(
          SupplyItemQuery(search: query),
        );
        _results = result.items
            .map(
              (e) => _LinkCandidate(
                id: e.id,
                name: e.name,
                subtitle: '${e.quantity} ${e.unit.toJson()}',
                isFoodItem: false,
              ),
            )
            .toList();
      }
    } catch (_) {
      _results = [];
    } finally {
      if (mounted)
        setState(() {
          _loading = false;
          _searched = true;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final label = _isFood ? 'food' : 'supplies';

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'Link to $label item',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _searchController,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Search $label items...',
                prefixIcon: const Icon(Icons.search, size: 20),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          _doSearch('');
                        },
                      )
                    : null,
              ),
              onChanged: (v) => _doSearch(v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SizedBox(
              height: 280,
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _searched && _results.isEmpty
                  ? Center(
                      child: Text(
                        'No $label items found',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _results.length,
                      itemBuilder: (context, index) {
                        final item = _results[index];
                        return ListTile(
                          dense: true,
                          title: Text(item.name),
                          subtitle: Text(item.subtitle),
                          trailing: const Icon(Icons.chevron_right, size: 18),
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
            ),
          ],
        ),
      ),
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
