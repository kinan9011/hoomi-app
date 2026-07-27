import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../features/locations/data/locations_repository.dart';
import '../../../../features/locations/models/location_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/supplies_categories_controller.dart';
import '../../data/supplies_controller.dart';
import '../../models/supplies_models.dart';

final _suppliesLocationsProvider =
    FutureProvider.autoDispose<List<LocationSummary>>((ref) {
      return ref.read(locationsRepositoryProvider).fetchLocations();
    });

class SuppliesFilterSheet extends ConsumerStatefulWidget {
  const SuppliesFilterSheet({
    super.key,
    required this.initialQuery,
    required this.onApply,
  });

  final SupplyItemQuery initialQuery;
  final Future<void> Function({
    required String? categoryId,
    required String? locationId,
    required bool lowStock,
  })
  onApply;

  @override
  ConsumerState<SuppliesFilterSheet> createState() =>
      _SuppliesFilterSheetState();
}

class _SuppliesFilterSheetState extends ConsumerState<SuppliesFilterSheet> {
  String? _categoryId;
  String? _locationId;
  bool _lowStockOnly = false;
  bool _isApplying = false;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.initialQuery.categoryId;
    _locationId = widget.initialQuery.locationId;
    _lowStockOnly = widget.initialQuery.lowStock ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final categories = ref.watch(
      suppliesCategoriesControllerProvider.select((state) => state.categories),
    );
    final locationsAsync = ref.watch(_suppliesLocationsProvider);
    final showing = ref.watch(
      suppliesControllerProvider.select(
        (state) => (visible: state.items.length, total: state.total),
      ),
    );

    return SafeArea(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.md,
            viewInsets.bottom + HoomiSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _SheetHandle(),
              const SizedBox(height: HoomiSpacing.md),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      l10n.pantrySuppliesFilterTitle,
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(
                    l10n.foodItemsShowingCount(
                      showing.visible,
                      showing.total,
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _FilterSection(
                        title: l10n.pantrySuppliesFilterCategory,
                        child: categories.isEmpty
                            ? Text(
                                l10n.pantryCategoriesEmpty,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.inkMuted,
                                ),
                              )
                            : Wrap(
                                spacing: HoomiSpacing.sm,
                                runSpacing: HoomiSpacing.sm,
                                children: [
                                  for (final category in categories)
                                    FilterChip(
                                      label: Text(category.name),
                                      selected: _categoryId == category.id,
                                      onSelected: _isApplying
                                          ? null
                                          : (_) {
                                              setState(() {
                                                _categoryId =
                                                    _categoryId == category.id
                                                    ? null
                                                    : category.id;
                                              });
                                            },
                                    ),
                                ],
                              ),
                      ),
                      const SizedBox(height: HoomiSpacing.lg),
                      _FilterSection(
                        title: l10n.pantrySuppliesFilterLocation,
                        child: locationsAsync.when(
                          loading: () => Row(
                            children: [
                              const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                              const SizedBox(width: HoomiSpacing.sm),
                              Flexible(
                                child: Text(
                                  l10n.pantrySuppliesLocationsLoading,
                                ),
                              ),
                            ],
                          ),
                          error: (_, _) => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.pantrySuppliesLocationsError,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.danger,
                                ),
                              ),
                              const SizedBox(height: HoomiSpacing.xs),
                              ActionChip(
                                avatar: const Icon(Icons.refresh, size: 18),
                                label: Text(l10n.commonRetry),
                                onPressed: _isApplying
                                    ? null
                                    : () => ref.invalidate(
                                        _suppliesLocationsProvider,
                                      ),
                              ),
                            ],
                          ),
                          data: (locations) => locations.isEmpty
                              ? Text(
                                  l10n.pantrySuppliesNoLocations,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colors.inkMuted,
                                  ),
                                )
                              : Wrap(
                                  spacing: HoomiSpacing.sm,
                                  runSpacing: HoomiSpacing.sm,
                                  children: [
                                    for (final location in locations)
                                      FilterChip(
                                        label: Text(location.name),
                                        selected:
                                            _locationId == location.id,
                                        onSelected: _isApplying
                                            ? null
                                            : (_) {
                                                setState(() {
                                                  _locationId =
                                                      _locationId == location.id
                                                      ? null
                                                      : location.id;
                                                });
                                              },
                                      ),
                                  ],
                                ),
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.lg),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          l10n.pantrySuppliesFilterLowStockOnly,
                        ),
                        secondary: const Icon(Icons.warning_amber_outlined),
                        value: _lowStockOnly,
                        onChanged: _isApplying
                            ? null
                            : (value) {
                                setState(() => _lowStockOnly = value);
                              },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              LayoutBuilder(
                builder: (context, constraints) {
                  final reset = OutlinedButton(
                    onPressed: _isApplying ? null : _reset,
                    child: Text(l10n.pantrySuppliesFilterReset),
                  );
                  final apply = FilledButton(
                    onPressed: _isApplying ? null : _apply,
                    child: _isApplying
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.pantrySuppliesFilterApply),
                  );

                  if (constraints.maxWidth < 360) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        apply,
                        const SizedBox(height: HoomiSpacing.sm),
                        reset,
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: reset),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(child: apply),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _apply() {
    return _submitFilters(
      categoryId: _categoryId,
      locationId: _locationId,
      lowStock: _lowStockOnly,
    );
  }

  Future<void> _reset() async {
    setState(() {
      _categoryId = null;
      _locationId = null;
      _lowStockOnly = false;
    });
    await _submitFilters(categoryId: null, locationId: null, lowStock: false);
  }

  Future<void> _submitFilters({
    required String? categoryId,
    required String? locationId,
    required bool lowStock,
  }) async {
    if (_isApplying) return;
    setState(() => _isApplying = true);
    try {
      await widget.onApply(
        categoryId: categoryId,
        locationId: locationId,
        lowStock: lowStock,
      );
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _isApplying = false);
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.foodFilterApplyError)),
        );
    }
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        child,
      ],
    );
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 32,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
      ),
    );
  }
}
