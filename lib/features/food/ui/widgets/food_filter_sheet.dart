import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/locations_repository.dart';
import '../../../locations/models/location_models.dart';
import '../../data/food_categories_controller.dart';
import '../../data/food_controller.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';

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
  late String? _categoryId;
  late bool? _expired;
  late bool? _expiringSoon;
  late bool? _lowStock;
  late String? _locationId;
  late Future<List<LocationSummary>> _locationsFuture;

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.initialQuery.categoryId;
    _expired = widget.initialQuery.expired;
    // The list filters "expiring" by expiresWithinDays (older code paths
    // may still carry expiringSoon); either selects the chip.
    _expiringSoon =
        widget.initialQuery.expiringSoon == true ||
            widget.initialQuery.expiresWithinDays != null
        ? true
        : null;
    _lowStock = widget.initialQuery.lowStock;
    _locationId = widget.initialQuery.locationId;
    _locationsFuture = _fetchLocations();
  }

  Future<List<LocationSummary>> _fetchLocations() {
    return ref.read(locationsRepositoryProvider).fetchLocations();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final categoriesState = ref.watch(foodCategoriesControllerProvider);
    final categories = categoriesState.categories;
    final foodState = ref.watch(foodControllerProvider);

    return SafeArea(
      top: false,
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.76,
        minChildSize: 0.48,
        maxChildSize: 0.94,
        builder: (context, scrollController) {
          return Column(
            children: <Widget>[
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(
                    HoomiSpacing.md,
                    HoomiSpacing.xs,
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                  ),
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              FoodHeading(
                                l10n.foodFilterTitle,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: HoomiSpacing.xs),
                              Text(
                                l10n.foodItemsShowingCount(
                                  foodState.items.length,
                                  foodState.total,
                                ),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.cancel,
                          onPressed: _isSubmitting
                              ? null
                              : () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    _FilterSection(
                      icon: Icons.category_outlined,
                      title: l10n.foodFilterCategory,
                      child: categories.isEmpty
                          ? switch (categoriesState.status) {
                              FoodCategoriesStatus.initial ||
                              FoodCategoriesStatus.loading => _InlineMessage(
                                icon: Icons.hourglass_top_outlined,
                                message: l10n.foodCategoriesLoading,
                                showProgress: true,
                              ),
                              FoodCategoriesStatus.failure => _InlineMessage(
                                icon: Icons.error_outline,
                                message: l10n.foodCategoriesError,
                                action: IconButton(
                                  tooltip: l10n.retry,
                                  onPressed: ref
                                      .read(
                                        foodCategoriesControllerProvider
                                            .notifier,
                                      )
                                      .retry,
                                  icon: const Icon(Icons.refresh_outlined),
                                ),
                              ),
                              _ => _InlineMessage(
                                icon: Icons.category_outlined,
                                message: l10n.foodFilterNoCategories,
                              ),
                            }
                          : Wrap(
                              spacing: HoomiSpacing.sm,
                              runSpacing: HoomiSpacing.sm,
                              children: <Widget>[
                                FilterChip(
                                  label: Text(l10n.foodFilterAllCategories),
                                  selected: _categoryId == null,
                                  onSelected: _isSubmitting
                                      ? null
                                      : (_) =>
                                            setState(() => _categoryId = null),
                                ),
                                for (final category in categories)
                                  FilterChip(
                                    label: Text(category.name),
                                    selected: _categoryId == category.id,
                                    onSelected: _isSubmitting
                                        ? null
                                        : (_) => setState(
                                            () => _categoryId = category.id,
                                          ),
                                  ),
                              ],
                            ),
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    _FilterSection(
                      icon: Icons.monitor_heart_outlined,
                      title: l10n.foodFilterStatus,
                      child: Wrap(
                        spacing: HoomiSpacing.sm,
                        runSpacing: HoomiSpacing.sm,
                        children: <Widget>[
                          FilterChip(
                            avatar: const Icon(Icons.schedule_outlined),
                            label: Text(l10n.foodFilterExpiringSoon),
                            selected: _expiringSoon == true,
                            onSelected: _isSubmitting
                                ? null
                                : (selected) => setState(() {
                                    _expiringSoon = selected ? true : null;
                                    if (selected) {
                                      _expired = null;
                                    }
                                  }),
                          ),
                          FilterChip(
                            avatar: const Icon(Icons.event_busy_outlined),
                            label: Text(l10n.foodFilterExpired),
                            selected: _expired == true,
                            onSelected: _isSubmitting
                                ? null
                                : (selected) => setState(() {
                                    _expired = selected ? true : null;
                                    if (selected) {
                                      _expiringSoon = null;
                                    }
                                  }),
                          ),
                          FilterChip(
                            avatar: const Icon(Icons.trending_down_outlined),
                            label: Text(l10n.foodFilterLowStock),
                            selected: _lowStock == true,
                            onSelected: _isSubmitting
                                ? null
                                : (selected) => setState(
                                    () => _lowStock = selected ? true : null,
                                  ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    _FilterSection(
                      icon: Icons.place_outlined,
                      title: l10n.foodFilterLocation,
                      child: FutureBuilder<List<LocationSummary>>(
                        future: _locationsFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return _InlineMessage(
                              icon: Icons.hourglass_top_outlined,
                              message: l10n.foodFilterLocationsLoading,
                              showProgress: true,
                            );
                          }

                          if (snapshot.hasError) {
                            return _InlineMessage(
                              icon: Icons.error_outline,
                              message: l10n.foodFilterLocationsError,
                              action: IconButton(
                                tooltip: l10n.retry,
                                onPressed: () => setState(
                                  () => _locationsFuture = _fetchLocations(),
                                ),
                                icon: const Icon(Icons.refresh_outlined),
                              ),
                            );
                          }

                          final locations =
                              snapshot.data ?? const <LocationSummary>[];
                          return Wrap(
                            spacing: HoomiSpacing.sm,
                            runSpacing: HoomiSpacing.sm,
                            children: <Widget>[
                              FilterChip(
                                label: Text(l10n.foodFilterAllLocations),
                                selected: _locationId == null,
                                onSelected: _isSubmitting
                                    ? null
                                    : (_) => setState(() => _locationId = null),
                              ),
                              FilterChip(
                                label: Text(l10n.foodByLocationNoLocation),
                                selected: _locationId == kFoodNoLocationId,
                                onSelected: _isSubmitting
                                    ? null
                                    : (_) => setState(
                                        () => _locationId = kFoodNoLocationId,
                                      ),
                              ),
                              for (final location in locations)
                                FilterChip(
                                  label: Text(location.name),
                                  selected: _locationId == location.id,
                                  onSelected: _isSubmitting
                                      ? null
                                      : (_) => setState(
                                          () => _locationId = location.id,
                                        ),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  border: Border(
                    top: BorderSide(color: colorScheme.outlineVariant),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final stackButtons = constraints.maxWidth < 420;
                      final resetButton = OutlinedButton.icon(
                        onPressed: _isSubmitting ? null : _reset,
                        icon: const Icon(Icons.restart_alt_outlined),
                        label: Text(l10n.foodFilterReset),
                      );
                      final applyButton = FilledButton.icon(
                        onPressed: _isSubmitting ? null : _apply,
                        icon: _isSubmitting
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.check),
                        label: Text(l10n.foodFilterApply),
                      );

                      if (stackButtons) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            applyButton,
                            const SizedBox(height: HoomiSpacing.sm),
                            resetButton,
                          ],
                        );
                      }

                      return Row(
                        children: <Widget>[
                          Expanded(child: resetButton),
                          const SizedBox(width: HoomiSpacing.md),
                          Expanded(child: applyButton),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _apply() async {
    await _submit(
      categoryId: _categoryId,
      expired: _expired,
      expiringSoon: _expiringSoon,
      lowStock: _lowStock,
      locationId: _locationId,
    );
  }

  Future<void> _reset() async {
    setState(() {
      _categoryId = null;
      _expired = null;
      _expiringSoon = null;
      _lowStock = null;
      _locationId = null;
    });

    await _submit(
      categoryId: null,
      expired: null,
      expiringSoon: null,
      lowStock: null,
      locationId: null,
    );
  }

  Future<void> _submit({
    required String? categoryId,
    required bool? expired,
    required bool? expiringSoon,
    required bool? lowStock,
    required String? locationId,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isSubmitting = true);

    try {
      await widget.onApply(
        categoryId: categoryId,
        expired: expired,
        expiringSoon: expiringSoon,
        lowStock: lowStock,
        locationId: locationId,
      );
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.foodFilterApplyError),
            behavior: SnackBarBehavior.floating,
          ),
        );
      setState(() => _isSubmitting = false);
    }
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({
    required this.icon,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(icon, size: 20, color: colorScheme.primary),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            child,
          ],
        ),
      ),
    );
  }
}

class _InlineMessage extends StatelessWidget {
  const _InlineMessage({
    required this.icon,
    required this.message,
    this.showProgress = false,
    this.action,
  });

  final IconData icon;
  final String message;
  final bool showProgress;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;

    return Row(
      children: <Widget>[
        if (showProgress)
          const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        else
          Icon(icon, size: 19, color: color),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(color: color),
          ),
        ),
        ?action,
      ],
    );
  }
}
