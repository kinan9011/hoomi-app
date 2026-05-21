import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/section_header.dart';
import '../../data/meal_plan_calendar_controller.dart';
import '../../data/recipe_list_controller.dart';
import '../../models/recipe_models.dart';

class MealPlanDaySheet extends ConsumerStatefulWidget {
  const MealPlanDaySheet({
    super.key,
    required this.selectedDate,
    required this.rangeKey,
  });

  final DateTime selectedDate;
  final String rangeKey;

  @override
  ConsumerState<MealPlanDaySheet> createState() => _MealPlanDaySheetState();
}

class _MealPlanDaySheetState extends ConsumerState<MealPlanDaySheet> {
  String? _selectedRecipeId;
  MealSlot _selectedMealSlot = MealSlot.lunch;
  bool _isSubmitting = false;

  String get _dateKey =>
      DateFormat('yyyy-MM-dd').format(widget.selectedDate);

  Future<void> _assignMeal() async {
    if (_selectedRecipeId == null) return;
    setState(() => _isSubmitting = true);

    await ref
        .read(mealPlanCalendarControllerProvider(widget.rangeKey).notifier)
        .createEntry(
          MealPlanCreate(
            recipeId: _selectedRecipeId!,
            plannedDate: _dateKey,
            mealSlot: _selectedMealSlot,
          ),
        );

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _selectedRecipeId = null;
    });
  }

  void _deleteEntry(String id) {
    ref
        .read(mealPlanCalendarControllerProvider(widget.rangeKey).notifier)
        .deleteEntry(id);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final calState =
        ref.watch(mealPlanCalendarControllerProvider(widget.rangeKey));
    final existingEntries = calState.byDate[_dateKey] ?? [];

    final recipeState = ref.watch(recipeListControllerProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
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
                  color: colors.hairlineSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'Meals for ${DateFormat('MMMM d').format(widget.selectedDate)}',
              style: textTheme.titleLarge,
            ),
            if (existingEntries.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.md),
              ...existingEntries.map(
                (entry) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    '${_capitalize(entry.mealSlot.name)} – ${entry.recipeName}',
                    style: textTheme.bodyLarge,
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.close, color: colors.danger),
                    onPressed: () => _deleteEntry(entry.id),
                  ),
                ),
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
            SectionHeader(label: 'Add Meal'),
            DropdownButtonFormField<String>(
              value: _selectedRecipeId,
              decoration: InputDecoration(
                labelText: 'Recipe',
                filled: true,
                fillColor: colors.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
              items: recipeState.recipes
                  .map(
                    (r) => DropdownMenuItem(
                      value: r.id,
                      child: Text(
                        r.name,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _selectedRecipeId = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<MealSlot>(
              value: _selectedMealSlot,
              decoration: InputDecoration(
                labelText: 'Meal type',
                filled: true,
                fillColor: colors.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
              items: MealSlot.values
                  .map(
                    (s) => DropdownMenuItem(
                      value: s,
                      child: Text(s.name),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _selectedMealSlot = v);
              },
            ),
            const SizedBox(height: HoomiSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed:
                    (_selectedRecipeId == null || _isSubmitting)
                        ? null
                        : _assignMeal,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Assign'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _capitalize(String s) {
    if (s.isEmpty) return s;
    return '${s[0].toUpperCase()}${s.substring(1)}';
  }
}
