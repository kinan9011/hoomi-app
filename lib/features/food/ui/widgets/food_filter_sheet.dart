import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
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
    this.busy,
  });

  /// Set to true while Apply / Reset is in flight; hand it to
  /// `showGlassSheet(dismissible: …)` as the inverse so the sheet cannot be
  /// closed mid-request.
  final ValueNotifier<bool>? busy;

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
    final g = context.glass;
    final categoriesState = ref.watch(foodCategoriesControllerProvider);
    final categories = categoriesState.categories;
    final foodState = ref.watch(foodControllerProvider);

    // Content of a [showGlassSheet] frame (title + close + scrolling).
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          l10n.foodItemsShowingCount(foodState.items.length, foodState.total),
          style: hText(context, 14, color: g.inkSoft),
        ),
        const SizedBox(height: 4),
        _FilterSection(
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
                          .read(foodCategoriesControllerProvider.notifier)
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
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    HChip(
                      label: l10n.foodFilterAllCategories,
                      selected: _categoryId == null,
                      onTap: _isSubmitting
                          ? null
                          : () => setState(() => _categoryId = null),
                    ),
                    for (final category in categories)
                      HChip(
                        label: category.name,
                        selected: _categoryId == category.id,
                        onTap: _isSubmitting
                            ? null
                            : () => setState(() => _categoryId = category.id),
                      ),
                  ],
                ),
        ),
        _FilterSection(
          title: l10n.foodFilterStatus,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              HChip(
                icon: Icons.schedule_rounded,
                label: l10n.foodFilterExpiringSoon,
                selected: _expiringSoon == true,
                onTap: _isSubmitting
                    ? null
                    : () => setState(() {
                        _expiringSoon = _expiringSoon == true ? null : true;
                        if (_expiringSoon == true) _expired = null;
                      }),
              ),
              HChip(
                icon: Icons.event_busy_rounded,
                label: l10n.foodFilterExpired,
                selected: _expired == true,
                onTap: _isSubmitting
                    ? null
                    : () => setState(() {
                        _expired = _expired == true ? null : true;
                        if (_expired == true) _expiringSoon = null;
                      }),
              ),
              HChip(
                icon: Icons.trending_down_rounded,
                label: l10n.foodFilterLowStock,
                selected: _lowStock == true,
                onTap: _isSubmitting
                    ? null
                    : () => setState(
                        () => _lowStock = _lowStock == true ? null : true,
                      ),
              ),
            ],
          ),
        ),
        _FilterSection(
          title: l10n.foodFilterLocation,
          child: FutureBuilder<List<LocationSummary>>(
            future: _locationsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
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
                    onPressed: () =>
                        setState(() => _locationsFuture = _fetchLocations()),
                    icon: const Icon(Icons.refresh_outlined),
                  ),
                );
              }

              final locations = snapshot.data ?? const <LocationSummary>[];
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  HChip(
                    label: l10n.foodFilterAllLocations,
                    selected: _locationId == null,
                    onTap: _isSubmitting
                        ? null
                        : () => setState(() => _locationId = null),
                  ),
                  HChip(
                    label: l10n.foodByLocationNoLocation,
                    selected: _locationId == kFoodNoLocationId,
                    onTap: _isSubmitting
                        ? null
                        : () => setState(() => _locationId = kFoodNoLocationId),
                  ),
                  for (final location in locations)
                    HChip(
                      label: location.name,
                      selected: _locationId == location.id,
                      onTap: _isSubmitting
                          ? null
                          : () => setState(() => _locationId = location.id),
                    ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 22),
        HButton.tonal(
          icon: Icons.restart_alt_rounded,
          label: l10n.foodFilterReset,
          full: true,
          onPressed: _isSubmitting ? null : _reset,
        ),
        const SizedBox(height: 10),
        HButton(
          icon: Icons.check_rounded,
          label: l10n.foodFilterApply,
          full: true,
          loading: _isSubmitting,
          onPressed: _apply,
        ),
      ],
    );
  }

  Future<void> _apply() async {
    if (_isSubmitting) return;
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
    widget.busy?.value = true;

    try {
      await widget.onApply(
        categoryId: categoryId,
        expired: expired,
        expiringSoon: expiringSoon,
        lowStock: lowStock,
        locationId: locationId,
      );
      // Dismissible again first: a busy sheet ignores pop.
      widget.busy?.value = false;
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (_) {
      widget.busy?.value = false;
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
  const _FilterSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 18, bottom: 10),
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: hText(context, 15, weight: FontWeight.w800),
            ),
          ),
        ),
        child,
      ],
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
    final color = context.glass.inkSoft;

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
          child: Text(message, style: hText(context, 14, color: color)),
        ),
        ?action,
      ],
    );
  }
}
