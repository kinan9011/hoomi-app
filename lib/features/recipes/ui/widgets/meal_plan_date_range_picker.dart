import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shopping/data/shopping_lists_controller.dart';
import '../../data/meal_plan_calendar_controller.dart';
import '../../data/meal_plan_repository.dart';
import '../../data/recipes_repository.dart';
import '../../models/recipe_models.dart';
import 'meal_plan_shared.dart';

/// Bulk-adds the recipes planned in an inclusive date range to a shopping
/// list.
///
/// The range loads its own entries (it is not limited to the visible calendar
/// page). A recipe planned N times is added once, with the sum of its
/// entries' servings (an entry without its own servings counts the recipe's
/// default); the backend scales ingredients by `servings / recipe.servings`.
class MealPlanDateRangePicker extends ConsumerStatefulWidget {
  const MealPlanDateRangePicker({
    super.key,
    required this.initialRange,
    this.visibleEntries,
  });

  /// Inclusive start/end (local calendar days). Key the widget by the range
  /// so a new calendar page resets it.
  final DateTimeRange initialRange;

  /// Entries of the calendar page on screen. When this list changes (a meal
  /// was added, edited or removed, or the page refreshed) the picker reloads
  /// its own range so its counts never go stale.
  final List<MealPlanOut>? visibleEntries;

  @override
  ConsumerState<MealPlanDateRangePicker> createState() =>
      _MealPlanDateRangePickerState();
}

class _MealPlanDateRangePickerState
    extends ConsumerState<MealPlanDateRangePicker> {
  static final DateTime _firstDate = DateTime(2020);
  static final DateTime _lastDate = DateTime(2030, 12, 31);

  late DateTimeRange _range;
  String? _selectedListId;
  bool _busy = false;
  int _progress = 0;
  int _total = 0;

  @override
  void initState() {
    super.initState();
    _range = DateTimeRange(
      start: mealPlanDay(widget.initialRange.start),
      end: mealPlanDay(widget.initialRange.end),
    );
  }

  String get _rangeKey => mealPlanRangeKey(_range.start, _range.end);

  @override
  void didUpdateWidget(covariant MealPlanDateRangePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(oldWidget.visibleEntries, widget.visibleEntries)) return;
    final key = _rangeKey;
    // Providers can not be modified during build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || key != _rangeKey) return;
      final provider = mealPlanCalendarControllerProvider(key);
      // Same range as the page: that controller already holds fresh data.
      if (identical(ref.read(provider).entries, widget.visibleEntries)) return;
      ref.read(provider.notifier).refresh();
    });
  }

  /// recipeId → the entries planned for it inside the range.
  Map<String, List<MealPlanOut>> _recipeEntries(List<MealPlanOut> entries) {
    final from = mealPlanDateKey(_range.start);
    final to = mealPlanDateKey(_range.end);
    final byRecipe = <String, List<MealPlanOut>>{};
    for (final entry in entries) {
      // String compare is exact for zero-padded YYYY-MM-DD.
      if (entry.plannedDate.compareTo(from) < 0 ||
          entry.plannedDate.compareTo(to) > 0) {
        continue;
      }
      byRecipe.putIfAbsent(entry.recipeId, () => []).add(entry);
    }
    return byRecipe;
  }

  Future<void> _pickRange() async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: _range,
      firstDate: _firstDate,
      lastDate: _lastDate,
      helpText: l10n.mealPlanPickRange,
    );
    if (picked == null || !mounted) return;
    final start = mealPlanDay(picked.start);
    var end = mealPlanDay(picked.end);
    // The server lists at most a year; longer picks are cut at that.
    final last = DateTime(
      start.year,
      start.month,
      start.day + MealPlanRepository.maxRangeDays - 1,
    );
    if (end.isAfter(last)) {
      end = last;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              l10n.recipesMealPlanRangeTooLong(MealPlanRepository.maxRangeDays),
            ),
          ),
        );
    }
    setState(() => _range = DateTimeRange(start: start, end: end));
  }

  Future<void> _submit(
    String shoppingListId,
    Map<String, List<MealPlanOut>> counts,
  ) async {
    if (_busy || counts.isEmpty) return;

    setState(() {
      _busy = true;
      _progress = 0;
      _total = counts.length;
    });

    final repository = ref.read(recipesRepositoryProvider);
    var created = 0;
    var skipped = 0;
    var failedRecipes = 0;

    for (final MapEntry(key: recipeId, value: entries) in counts.entries) {
      try {
        // Servers before per-entry servings send no recipeServings.
        var baseServings = entries.first.recipeServings;
        if (baseServings <= 0 && entries.any((e) => e.servings == null)) {
          try {
            baseServings = (await repository.fetchRecipe(recipeId)).servings;
          } catch (_) {
            // The add call below reports a real failure.
          }
        }
        if (baseServings <= 0) baseServings = 1;
        final servings = entries.fold<int>(
          0,
          (sum, e) => sum + (e.servings ?? baseServings),
        );
        final result = await repository.addToShoppingList(
          recipeId,
          AddToListRequest(
            shoppingListId: shoppingListId,
            servings: servings,
            mode: 'all',
            ingredientSelections: const [],
          ),
        );
        created += result.created.length;
        skipped += result.notAdded.length;
      } catch (_) {
        failedRecipes += 1;
      }

      if (!mounted) return;
      setState(() => _progress += 1);
    }

    if (!mounted) return;
    setState(() => _busy = false);

    final l10n = AppLocalizations.of(context)!;
    final succeeded = counts.length - failedRecipes;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (succeeded == 0)
                Text(l10n.mealPlanBulkAllFailed)
              else ...[
                Text(l10n.mealPlanBulkSummary(succeeded, created, skipped)),
                if (failedRecipes > 0) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(l10n.mealPlanBulkFailed(failedRecipes)),
                ],
              ],
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    final listsState = ref.watch(shoppingListsControllerProvider);
    final activeLists = listsState.items
        .where(
          (list) =>
              !list.isTemplate && list.status == ShoppingListStatus.active,
        )
        .toList(growable: false);
    final effectiveListId = activeLists.any((l) => l.id == _selectedListId)
        ? _selectedListId
        : activeLists.isEmpty
        ? null
        : activeLists.first.id;

    final rangeState = ref.watch(mealPlanCalendarControllerProvider(_rangeKey));
    final rangeLoading =
        rangeState.status == MealPlanCalendarStatus.loading ||
        rangeState.status == MealPlanCalendarStatus.initial;
    final rangeFailed = rangeState.status == MealPlanCalendarStatus.failure;
    final counts = _recipeEntries(rangeState.entries);

    final sameYear = _range.start.year == _range.end.year;
    final startFormat = sameYear
        ? DateFormat.MMMd(locale)
        : DateFormat.yMMMd(locale);
    final rangeLabel = mealPlanDateKey(_range.start) ==
            mealPlanDateKey(_range.end)
        ? DateFormat.yMMMd(locale).format(_range.start)
        : '${startFormat.format(_range.start)} – '
              '${DateFormat.yMMMd(locale).format(_range.end)}';

    final Widget summary;
    if (_busy) {
      summary = Column(
        key: const ValueKey('bulk-progress'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            value: l10n.mealPlanBulkProgress(_progress, _total),
            child: LinearProgressIndicator(
              value: _total == 0 ? null : _progress / _total,
              minHeight: 4,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.mealPlanBulkProgress(_progress, _total),
            style: theme.textTheme.labelMedium?.copyWith(color: colors.inkSoft),
          ),
        ],
      );
    } else if (rangeLoading) {
      summary = Semantics(
        key: const ValueKey('bulk-loading'),
        label: l10n.mealPlanLoading,
        child: const LinearProgressIndicator(minHeight: 4),
      );
    } else if (rangeFailed) {
      summary = Row(
        key: const ValueKey('bulk-error'),
        children: [
          Icon(Icons.cloud_off_outlined, size: 18, color: colors.danger),
          const SizedBox(width: HoomiSpacing.xs),
          Expanded(
            child: Text(
              l10n.mealPlanLoadErrorPeriod,
              style: theme.textTheme.bodySmall,
            ),
          ),
          TextButton(
            onPressed: () => ref
                .read(mealPlanCalendarControllerProvider(_rangeKey).notifier)
                .retry(),
            child: Text(l10n.mealPlanRetry),
          ),
        ],
      );
    } else {
      summary = _MessageRow(
        key: const ValueKey('bulk-summary'),
        icon: counts.isEmpty
            ? Icons.event_busy_outlined
            : Icons.check_circle_outline_rounded,
        color: counts.isEmpty ? colors.inkMuted : colors.success,
        message: counts.isEmpty
            ? l10n.mealPlanEmptyInRange
            : l10n.mealPlanRecipesInRange(counts.length),
      );
    }

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.add_shopping_cart_outlined,
                color: colors.accent,
                size: 24,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.mealPlanBulkTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.mealPlanBulkBodyScaled,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Tooltip(
            message: l10n.mealPlanPickRange,
            excludeFromSemantics: true,
            child: Semantics(
              button: true,
              hint: l10n.mealPlanPickRange,
              child: InkWell(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                onTap: _busy ? null : _pickRange,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.mealPlanRangeLabel,
                    prefixIcon: const Icon(Icons.date_range_outlined),
                    enabled: !_busy,
                    filled: true,
                    fillColor: colors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  child: Text(rangeLabel),
                ),
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (activeLists.isEmpty)
            _MessageRow(
              icon: Icons.info_outline_rounded,
              color: colors.warning,
              message: l10n.mealPlanNoActiveList,
            )
          else
            DropdownButtonFormField<String>(
              key: ValueKey('meal-plan-list-$effectiveListId'),
              initialValue: effectiveListId,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.recipeAddToShoppingList,
                prefixIcon: const Icon(Icons.shopping_bag_outlined),
                filled: true,
                fillColor: colors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
              items: [
                for (final list in activeLists)
                  DropdownMenuItem(
                    value: list.id,
                    child: Text(list.name, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: _busy
                  ? null
                  : (value) => setState(() => _selectedListId = value),
            ),
          const SizedBox(height: HoomiSpacing.md),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: summary,
          ),
          const SizedBox(height: HoomiSpacing.lg),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            icon: _busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add_shopping_cart_outlined),
            onPressed:
                _busy ||
                    rangeLoading ||
                    effectiveListId == null ||
                    counts.isEmpty
                ? null
                : () => _submit(effectiveListId, counts),
            label: Text(l10n.mealPlanAddToShoppingButton(counts.length)),
          ),
        ],
      ),
    );
  }
}

class _MessageRow extends StatelessWidget {
  const _MessageRow({
    super.key,
    required this.icon,
    required this.color,
    required this.message,
  });

  final IconData icon;
  final Color color;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(message, style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }
}
