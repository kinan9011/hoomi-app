import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Bulk-add meal-plan recipes to a shopping list over a date range.
/// Each recipe is submitted once, preserving the existing backend request.
class MealPlanDateRangePicker extends ConsumerStatefulWidget {
  const MealPlanDateRangePicker({super.key, required this.entries});

  final List<MealPlanOut> entries;

  @override
  ConsumerState<MealPlanDateRangePicker> createState() =>
      _MealPlanDateRangePickerState();
}

class _MealPlanDateRangePickerState
    extends ConsumerState<MealPlanDateRangePicker> {
  late DateTime _from;
  late DateTime _to;
  String? _selectedListId;
  bool _busy = false;
  int _progress = 0;
  int _total = 0;

  @override
  void initState() {
    super.initState();
    final plannedDates =
        widget.entries
            .map((entry) => _tryParseDate(entry.plannedDate))
            .whereType<DateTime>()
            .toList(growable: false)
          ..sort();
    final today = DateUtils.dateOnly(DateTime.now());
    _from = plannedDates.isEmpty ? today : plannedDates.first;
    _to = plannedDates.isEmpty ? today : plannedDates.last;
  }

  DateTime? _tryParseDate(String raw) {
    final parts = raw.split('-');
    if (parts.length != 3) return null;
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final day = int.tryParse(parts[2]);
    if (year == null || month == null || day == null) return null;

    final parsed = DateTime(year, month, day);
    if (parsed.year != year || parsed.month != month || parsed.day != day) {
      return null;
    }
    return parsed;
  }

  List<String> _uniqueRecipeIds() {
    final ids = <String>{};
    for (final entry in widget.entries) {
      final plannedDate = _tryParseDate(entry.plannedDate);
      if (plannedDate == null) continue;
      if (!plannedDate.isBefore(_from) && !plannedDate.isAfter(_to)) {
        ids.add(entry.recipeId);
      }
    }
    return ids.toList(growable: false);
  }

  Future<void> _pickFrom() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _from,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked == null || !mounted) return;
    final normalized = DateUtils.dateOnly(picked);
    setState(() {
      _from = normalized;
      if (_to.isBefore(normalized)) _to = normalized;
    });
  }

  Future<void> _pickTo() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _to,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked == null || !mounted) return;
    final normalized = DateUtils.dateOnly(picked);
    setState(() {
      _to = normalized;
      if (_from.isAfter(normalized)) _from = normalized;
    });
  }

  Future<void> _submit(String shoppingListId) async {
    if (_busy) return;
    final ids = _uniqueRecipeIds();
    if (ids.isEmpty) return;

    setState(() {
      _busy = true;
      _progress = 0;
      _total = ids.length;
    });

    final repository = ref.read(recipesRepositoryProvider);
    var created = 0;
    var skipped = 0;
    var failedRecipes = 0;

    for (final id in ids) {
      try {
        final result = await repository.addToShoppingList(
          id,
          AddToListRequest(
            shoppingListId: shoppingListId,
            servings: 1,
            mode: 'all',
            ingredientSelections: const [],
          ),
        );
        created += result.created.length;
        skipped += result.skipped.length;
      } catch (_) {
        failedRecipes += 1;
      }

      if (!mounted) return;
      setState(() => _progress += 1);
    }

    if (!mounted) return;
    setState(() => _busy = false);

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.mealPlanBulkDone(ids.length, created, skipped)),
              if (failedRecipes > 0) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(l10n.mealPlanBulkFailed(failedRecipes)),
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
    final listsState = ref.watch(shoppingListsControllerProvider);
    final activeLists = listsState.items
        .where((list) => !list.isTemplate)
        .toList(growable: false);
    final selectedListStillExists = activeLists.any(
      (list) => list.id == _selectedListId,
    );
    final effectiveListId = selectedListStillExists
        ? _selectedListId
        : activeLists.isEmpty
        ? null
        : activeLists.first.id;
    final recipeIds = _uniqueRecipeIds();

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.add_shopping_cart_outlined,
            color: colors.accent,
            size: 28,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.mealPlanBulkTitle,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.mealPlanBulkBody,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          LayoutBuilder(
            builder: (context, constraints) {
              final stackFields = constraints.maxWidth < 420;
              final fromField = _DateField(
                label: l10n.mealPlanRangeFrom,
                value: MaterialLocalizations.of(
                  context,
                ).formatMediumDate(_from),
                tooltip: l10n.mealPlanPickStartDate,
                onTap: _busy ? null : _pickFrom,
              );
              final toField = _DateField(
                label: l10n.mealPlanRangeTo,
                value: MaterialLocalizations.of(context).formatMediumDate(_to),
                tooltip: l10n.mealPlanPickEndDate,
                onTap: _busy ? null : _pickTo,
              );

              if (stackFields) {
                return Column(
                  children: [
                    fromField,
                    const SizedBox(height: HoomiSpacing.sm),
                    toField,
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(child: fromField),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(child: toField),
                ],
              );
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (activeLists.isEmpty)
            _MessageRow(
              icon: Icons.info_outline_rounded,
              color: colors.danger,
              message: l10n.mealPlanNoActiveList,
            )
          else
            DropdownButtonFormField<String>(
              key: ValueKey(effectiveListId),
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
              items: activeLists
                  .map(
                    (list) => DropdownMenuItem(
                      value: list.id,
                      child: Text(list.name, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(growable: false),
              onChanged: _busy
                  ? null
                  : (value) => setState(() => _selectedListId = value),
            ),
          const SizedBox(height: HoomiSpacing.md),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: _busy
                ? Column(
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
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    ],
                  )
                : _MessageRow(
                    key: const ValueKey('bulk-summary'),
                    icon: recipeIds.isEmpty
                        ? Icons.event_busy_outlined
                        : Icons.check_circle_outline_rounded,
                    color: recipeIds.isEmpty ? colors.inkMuted : colors.success,
                    message: recipeIds.isEmpty
                        ? l10n.mealPlanEmptyInRange
                        : l10n.mealPlanRecipesInRange(recipeIds.length),
                  ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              icon: _busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add_shopping_cart_outlined),
              onPressed: _busy || effectiveListId == null || recipeIds.isEmpty
                  ? null
                  : () => _submit(effectiveListId),
              label: Text(l10n.mealPlanAddToShoppingButton(recipeIds.length)),
            ),
          ),
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.tooltip,
    required this.onTap,
  });

  final String label;
  final String value;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        onTap: onTap,
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: const Icon(Icons.calendar_today_outlined),
            enabled: onTap != null,
            filled: true,
            fillColor: colors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              borderSide: BorderSide.none,
            ),
          ),
          child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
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
