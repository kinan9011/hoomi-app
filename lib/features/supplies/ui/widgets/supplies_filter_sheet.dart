import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../features/locations/data/locations_repository.dart';
import '../../../../features/locations/models/location_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/supplies_categories_controller.dart';
import '../../data/supplies_controller.dart';
import '../../models/supplies_models.dart';
import 'supplies_one_ui.dart';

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
    final colorScheme = theme.colorScheme;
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
      child: AnimatedPadding(
        duration: SuppliesOneUi.motionDuration(
          context,
          const Duration(milliseconds: 180),
        ),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.only(bottom: viewInsets.bottom),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              SuppliesOneUi.minimumSideMargin,
              8,
              SuppliesOneUi.minimumSideMargin,
              SuppliesOneUi.sectionSpacing,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.pantrySuppliesFilterTitle,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontFamily: 'Roboto',
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      l10n.foodItemsShowingCount(
                        showing.visible,
                        showing.total,
                      ),
                      style: SuppliesOneUi.subList(
                        context,
                      )?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
                const SizedBox(height: SuppliesOneUi.sectionSpacing),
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
                                  style: SuppliesOneUi.body(context)?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                )
                              : Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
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
                        const SizedBox(height: SuppliesOneUi.sectionSpacing),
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
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    l10n.pantrySuppliesLocationsLoading,
                                    style: SuppliesOneUi.body(context),
                                  ),
                                ),
                              ],
                            ),
                            error: (_, _) => Semantics(
                              liveRegion: true,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    color: colorScheme.error,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      l10n.pantrySuppliesLocationsError,
                                      style: SuppliesOneUi.body(
                                        context,
                                      )?.copyWith(color: colorScheme.error),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: _isApplying
                                        ? null
                                        : () => ref.invalidate(
                                            _suppliesLocationsProvider,
                                          ),
                                    child: Text(l10n.commonRetry),
                                  ),
                                ],
                              ),
                            ),
                            data: (locations) => locations.isEmpty
                                ? Text(
                                    l10n.pantrySuppliesNoLocations,
                                    style: SuppliesOneUi.body(context)
                                        ?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                  )
                                : Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      for (final location in locations)
                                        FilterChip(
                                          label: Text(location.name),
                                          selected: _locationId == location.id,
                                          onSelected: _isApplying
                                              ? null
                                              : (_) {
                                                  setState(() {
                                                    _locationId =
                                                        _locationId ==
                                                            location.id
                                                        ? null
                                                        : location.id;
                                                  });
                                                },
                                        ),
                                    ],
                                  ),
                          ),
                        ),
                        const SizedBox(height: SuppliesOneUi.sectionSpacing),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            l10n.pantrySuppliesFilterLowStockOnly,
                            style: SuppliesOneUi.body(context),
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
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: _isApplying ? null : _reset,
                      child: Text(l10n.pantrySuppliesFilterReset),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: _isApplying ? null : _apply,
                      child: _isApplying
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.pantrySuppliesFilterApply),
                    ),
                  ],
                ),
              ],
            ),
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
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.foodFilterApplyError),
          ),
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
          style: SuppliesOneUi.subheader(
            context,
          )?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
