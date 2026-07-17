import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Bulk-add meal-plan recipes to a shopping list over a date range.
/// Mirrors Vue's `MealDateRangePicker` flow: collect unique recipe ids
/// in the selected window, then call `addToShoppingList(mode: 'all')`
/// for each.
class MealPlanDateRangePicker extends ConsumerStatefulWidget {
  const MealPlanDateRangePicker({super.key, required this.entries});

  final List<MealPlanOut> entries;

  @override
  ConsumerState<MealPlanDateRangePicker> createState() =>
      _MealPlanDateRangePickerState();
}

class _MealPlanDateRangePickerState
    extends ConsumerState<MealPlanDateRangePicker> {
  DateTime _from = DateTime.now();
  DateTime _to = DateTime.now();
  String? _selectedListId;
  bool _busy = false;
  int _progress = 0;
  int _total = 0;

  String _fmt(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  List<String> _uniqueRecipeIds() {
    final inRange = widget.entries.where((e) {
      final parts = e.plannedDate.split('-');
      if (parts.length != 3) return false;
      final d = DateTime(
        int.parse(parts[0]),
        int.parse(parts[1]),
        int.parse(parts[2]),
      );
      return !d.isBefore(_from) && !d.isAfter(_to);
    }).toList();
    return inRange.map((e) => e.recipeId).toSet().toList(growable: false);
  }

  Future<void> _pickFrom() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _from,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _from = picked);
  }

  Future<void> _pickTo() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _to,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _to = picked);
  }

  Future<void> _submit() async {
    if (_selectedListId == null) return;
    final ids = _uniqueRecipeIds();
    if (ids.isEmpty) return;

    setState(() {
      _busy = true;
      _progress = 0;
      _total = ids.length;
    });

    final repo = ref.read(recipesRepositoryProvider);
    int created = 0;
    int skipped = 0;
    for (final id in ids) {
      try {
        final result = await repo.addToShoppingList(
          id,
          AddToListRequest(
            shoppingListId: _selectedListId!,
            servings: 1,
            mode: 'all',
            ingredientSelections: const [],
          ),
        );
        created += result.created.length;
        skipped += result.skipped.length;
      } catch (_) {
        skipped += 1;
      }
      if (!mounted) return;
      setState(() => _progress += 1);
    }

    if (!mounted) return;
    if (!mounted) return;
    setState(() => _busy = false);
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          l10n?.mealPlanBulkDone(ids.length, created, skipped) ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final listsState = ref.watch(shoppingListsControllerProvider);
    final activeLists = listsState.items
        .where((l) => !l.isTemplate)
        .toList(growable: false);
    _selectedListId ??= activeLists.isNotEmpty ? activeLists.first.id : null;
    final ids = _uniqueRecipeIds();

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.mealPlanTitle,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Row(
            children: [
              Expanded(
                child: _DateField(
                  label: l10n.mealPlanRangeFrom,
                  value: _fmt(_from),
                  onTap: _pickFrom,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: _DateField(
                  label: l10n.mealPlanRangeTo,
                  value: _fmt(_to),
                  onTap: _pickTo,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          if (activeLists.isEmpty)
            Text(
              l10n.mealPlanNoActiveList,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: colors.danger),
            )
          else
            DropdownButtonFormField<String>(
              initialValue: _selectedListId,
              decoration: InputDecoration(
                labelText: l10n.recipeAddToShoppingList,
                isDense: true,
                filled: true,
                fillColor: colors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
              items: activeLists
                  .map(
                    (l) => DropdownMenuItem(
                      value: l.id,
                      child: Text(l.name, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _selectedListId = v),
            ),
          const SizedBox(height: HoomiSpacing.sm),
          if (_busy) ...[
            LinearProgressIndicator(
              value: _total == 0 ? null : _progress / _total,
              minHeight: 4,
            ),
            const SizedBox(height: 4),
            Text(
              l10n.mealPlanBulkProgress(_progress, _total),
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
          FilledButton.icon(
            icon: const Icon(Icons.add_shopping_cart_outlined, size: 18),
            onPressed: (_busy || _selectedListId == null || ids.isEmpty)
                ? null
                : _submit,
            label: Text(l10n.mealPlanAddToShoppingButton(ids.length)),
          ),
          if (ids.isEmpty && !_busy) ...[
            const SizedBox(height: 4),
            Text(
              l10n.mealPlanEmptyInRange,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onTap,
  });
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          isDense: true,
          filled: true,
          fillColor: colors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            borderSide: BorderSide.none,
          ),
        ),
        child: Text(value),
      ),
    );
  }
}

// ponytail: no extra imports required — keep this file self-contained.
