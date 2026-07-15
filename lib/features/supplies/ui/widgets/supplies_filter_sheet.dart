import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../features/locations/data/locations_repository.dart';
import '../../../../features/locations/models/location_models.dart';
import '../../data/supplies_categories_controller.dart';
import '../../data/supplies_controller.dart';
import '../../models/supplies_models.dart';
import '../../../../l10n/app_localizations.dart';

final _suppliesLocationsProvider =
    FutureProvider.autoDispose<List<LocationSummary>>((ref) {
  return ref.read(locationsRepositoryProvider).fetchLocations();
});

class SuppliesFilterSheet extends ConsumerStatefulWidget {
  const SuppliesFilterSheet({
    super.key,
    required this.initialQuery,
    required this.initialSortKey,
    required this.initialSortAsc,
    required this.onApply,
  });

  final SupplyItemQuery initialQuery;
  final SuppliesSortKey initialSortKey;
  final bool initialSortAsc;
  final Future<void> Function({
    required String? categoryId,
    required String? locationId,
    required bool lowStock,
    required SuppliesSortKey sortKey,
    required bool sortAsc,
  }) onApply;

  @override
  ConsumerState<SuppliesFilterSheet> createState() =>
      _SuppliesFilterSheetState();
}

class _SuppliesFilterSheetState extends ConsumerState<SuppliesFilterSheet> {
  String? _categoryId;
  String? _locationId;
  late SuppliesSortKey _sortKey;
  late bool _sortAsc;
  bool _lowStockOnly = false;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.initialQuery.categoryId;
    _locationId = widget.initialQuery.locationId;
    _sortKey = widget.initialSortKey;
    _sortAsc = widget.initialSortAsc;
    _lowStockOnly = widget.initialQuery.lowStock ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final categories =
        ref.watch(suppliesCategoriesControllerProvider).categories;
    final locationsAsync = ref.watch(_suppliesLocationsProvider);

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
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(l10n.pantrySuppliesFilterTitle, style: textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),

            // Category section
            Text(
              l10n.pantrySuppliesFilterCategory,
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

            // Location section
            Text(
              l10n.pantrySuppliesFilterLocation,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (locationsAsync.hasValue && locationsAsync.value!.isNotEmpty)
              Wrap(
                spacing: HoomiSpacing.sm,
                children: locationsAsync.value!.map((loc) {
                  final isSelected = _locationId == loc.id;
                  return FilterChip(
                    label: Text(loc.name),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _locationId = isSelected ? null : loc.id;
                      });
                    },
                  );
                }).toList(),
              ),
            const SizedBox(height: HoomiSpacing.md),

            // Sort by section — client-side, matches Vue's sort controls
            Row(
              children: [
                Text(
                  l10n.pantrySuppliesFilterSortBy,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.inkSoft,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  icon: Icon(
                    _sortAsc
                        ? Icons.arrow_upward_rounded
                        : Icons.arrow_downward_rounded,
                    size: 18,
                  ),
                  label: Text(_sortAsc ? 'Asc' : 'Desc'),
                  onPressed: () => setState(() => _sortAsc = !_sortAsc),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.sm,
              children: SuppliesSortKey.values.map((key) {
                final selected = _sortKey == key;
                return ChoiceChip(
                  label: Text(_sortLabel(key, l10n)),
                  selected: selected,
                  onSelected: (_) => setState(() => _sortKey = key),
                );
              }).toList(),
            ),
            const SizedBox(height: HoomiSpacing.md),

            // Low stock only toggle — backend `?lowStock=true`
            FilterChip(
              label: Text(l10n.pantrySuppliesFilterLowStockOnly),
              selected: _lowStockOnly,
              onSelected: (val) {
                setState(() => _lowStockOnly = val);
              },
            ),
            const SizedBox(height: HoomiSpacing.lg),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _reset,
                    child: Text(l10n.pantrySuppliesFilterReset),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: _apply,
                    child: Text(l10n.pantrySuppliesFilterApply),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _sortLabel(SuppliesSortKey key, AppLocalizations l10n) {
    return switch (key) {
      SuppliesSortKey.name => l10n.pantrySuppliesFilterSortName,
      SuppliesSortKey.quantity => l10n.pantrySuppliesFilterSortQuantity,
      SuppliesSortKey.category => l10n.pantrySuppliesFilterSortCategory,
      SuppliesSortKey.location => l10n.pantrySuppliesFilterLocation,
      SuppliesSortKey.expiry => l10n.pantrySuppliesFilterSortExpiry,
      SuppliesSortKey.price => l10n.pantrySuppliesFilterSortPrice,
    };
  }

  Future<void> _apply() async {
    await widget.onApply(
      categoryId: _categoryId,
      locationId: _locationId,
      lowStock: _lowStockOnly,
      sortKey: _sortKey,
      sortAsc: _sortAsc,
    );
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  Future<void> _reset() async {
    setState(() {
      _categoryId = null;
      _locationId = null;
      _sortKey = SuppliesSortKey.name;
      _sortAsc = true;
      _lowStockOnly = false;
    });
    await widget.onApply(
      categoryId: null,
      locationId: null,
      lowStock: false,
      sortKey: SuppliesSortKey.name,
      sortAsc: true,
    );
    if (!mounted) return;
    Navigator.of(context).pop();
  }
}
