import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../locations/data/locations_repository.dart';
import '../../../locations/models/location_models.dart';
import '../../data/food_categories_controller.dart';
import '../../data/food_controller.dart';
import '../../models/food_models.dart';

class FoodFilterSheet extends ConsumerStatefulWidget {
  const FoodFilterSheet({
    super.key,
    required this.initialQuery,
    required this.onApply,
  });

  final FoodItemQuery initialQuery;
  final Future<void> Function({
    required String? categoryId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    String? locationId,
  })
  onApply;

  @override
  ConsumerState<FoodFilterSheet> createState() => _FoodFilterSheetState();
}

class _FoodFilterSheetState extends ConsumerState<FoodFilterSheet> {
  String? _categoryId;
  bool? _expired;
  bool? _expiringSoon;
  bool? _lowStock;
  String? _locationId;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.initialQuery.categoryId;
    _expired = widget.initialQuery.expired;
    _expiringSoon = widget.initialQuery.expiringSoon;
    _lowStock = widget.initialQuery.lowStock;
    _locationId = widget.initialQuery.locationId;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final categories = ref.watch(foodCategoriesControllerProvider).categories;
    final foodState = ref.watch(foodControllerProvider);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.foodFilterTitle, style: textTheme.titleLarge),
                Text(
                  l10n.foodItemsShowingCount(
                    foodState.items.length,
                    foodState.total,
                  ),
                  style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.foodFilterCategory,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (categories.isNotEmpty)
              Wrap(
                spacing: HoomiSpacing.sm,
                children: categories.map((cat) {
                  final isSelected = _categoryId == cat.id;
                  return FilterChip(
                    label: Text(cat.name),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _categoryId = isSelected ? null : cat.id;
                      });
                    },
                  );
                }).toList(),
              ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.foodFilterStatus,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.sm,
              children: [
                FilterChip(
                  label: Text(l10n.foodFilterExpiringSoon),
                  selected: _expiringSoon == true,
                  onSelected: (val) {
                    setState(() => _expiringSoon = val ? true : null);
                  },
                ),
                FilterChip(
                  label: Text(l10n.foodFilterExpired),
                  selected: _expired == true,
                  onSelected: (val) {
                    setState(() => _expired = val ? true : null);
                  },
                ),
                FilterChip(
                  label: Text(l10n.foodFilterLowStock),
                  selected: _lowStock == true,
                  onSelected: (val) {
                    setState(() => _lowStock = val ? true : null);
                  },
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.foodFilterLocation,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            FutureBuilder<List<LocationSummary>>(
              future: ref.read(locationsRepositoryProvider).fetchLocations(),
              builder: (context, snapshot) {
                final locations = snapshot.data ?? const <LocationSummary>[];
                return Wrap(
                  spacing: HoomiSpacing.sm,
                  children: [
                    FilterChip(
                      label: Text(l10n.foodFilterAllLocations),
                      selected: _locationId == null,
                      onSelected: (_) {
                        setState(() => _locationId = null);
                      },
                    ),
                    ...locations.map(
                      (l) => FilterChip(
                        label: Text(l.name),
                        selected: _locationId == l.id,
                        onSelected: (_) {
                          setState(() => _locationId = l.id);
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _reset,
                    child: Text(l10n.foodFilterReset),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: _apply,
                    child: Text(l10n.foodFilterApply),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _apply() async {
    await widget.onApply(
      categoryId: _categoryId,
      expired: _expired,
      expiringSoon: _expiringSoon,
      lowStock: _lowStock,
      locationId: _locationId,
    );
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  Future<void> _reset() async {
    setState(() {
      _categoryId = null;
      _expired = null;
      _expiringSoon = null;
      _lowStock = null;
      _locationId = null;
    });
    await widget.onApply(
      categoryId: null,
      expired: null,
      expiringSoon: null,
      lowStock: null,
      locationId: null,
    );
    if (mounted) Navigator.of(context).pop();
  }
}
