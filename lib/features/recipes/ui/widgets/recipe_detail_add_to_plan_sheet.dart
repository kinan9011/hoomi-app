import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/meal_plan_calendar_controller.dart';
import '../../models/recipe_models.dart';
import 'recipe_detail_sections.dart';

/// Opens the "add to meal plan" sheet. Resolves to true when an entry was
/// created.
Future<bool> showRecipeAddToPlanSheet(
  BuildContext context, {
  required String recipeId,
}) async {
  final saved = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    constraints: const BoxConstraints(maxWidth: 600),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => RecipeAddToPlanSheet(recipeId: recipeId),
  );
  return saved ?? false;
}

/// "2026-10-12" — the backend's date-only format.
String recipeBackendDate(DateTime value) {
  return '${value.year.toString().padLeft(4, '0')}-'
      '${value.month.toString().padLeft(2, '0')}-'
      '${value.day.toString().padLeft(2, '0')}';
}

/// Range key of the meal-plan calendar month containing [value]
/// ("2026-10-01,2026-10-31").
String recipeMonthRangeKey(DateTime value) {
  final lastDay = DateTime(value.year, value.month + 1, 0).day;
  final month = value.month.toString().padLeft(2, '0');
  return '${value.year}-$month-01,'
      '${value.year}-$month-${lastDay.toString().padLeft(2, '0')}';
}

class RecipeAddToPlanSheet extends ConsumerStatefulWidget {
  const RecipeAddToPlanSheet({super.key, required this.recipeId});

  final String recipeId;

  @override
  ConsumerState<RecipeAddToPlanSheet> createState() =>
      _RecipeAddToPlanSheetState();
}

class _RecipeAddToPlanSheetState extends ConsumerState<RecipeAddToPlanSheet> {
  final TextEditingController _notesController = TextEditingController();
  DateTime _date = DateUtils.dateOnly(DateTime.now());
  MealSlot _slot = MealSlot.dinner;
  bool _saving = false;
  bool _failed = false;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    FocusScope.of(context).unfocus();
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: today.subtract(const Duration(days: 365)),
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    setState(() => _date = DateUtils.dateOnly(picked));
  }

  Future<void> _submit() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _failed = false;
    });
    final notes = _notesController.text.trim();
    final provider = mealPlanCalendarControllerProvider(
      recipeMonthRangeKey(_date),
    );
    // Keep the auto-dispose controller alive for the whole request.
    final subscription = ref.listenManual(provider, (_, _) {});
    final controller = ref.read(provider.notifier);
    var ok = false;
    try {
      await controller.createEntry(
        MealPlanCreate(
          recipeId: widget.recipeId,
          plannedDate: recipeBackendDate(_date),
          mealSlot: _slot,
          notes: notes.isEmpty ? null : notes,
        ),
      );
      // The controller never throws: failures land in `mutationStatus`.
      ok = ref.read(provider).mutationStatus == MealPlanMutationStatus.success;
      controller.clearMutationFeedback();
    } catch (_) {
      ok = false;
    } finally {
      subscription.close();
    }
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context, true);
      return;
    }
    setState(() {
      _saving = false;
      _failed = true;
    });
  }

  String _slotLabel(MealSlot slot, AppLocalizations l10n) {
    return switch (slot) {
      MealSlot.breakfast => l10n.mealSlotBreakfast,
      MealSlot.lunch => l10n.mealSlotLunch,
      MealSlot.dinner => l10n.mealSlotDinner,
      MealSlot.snack => l10n.mealSlotSnack,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.9;
    final dateLabel = MaterialLocalizations.of(context).formatMediumDate(_date);

    final cancelButton = OutlinedButton(
      onPressed: _saving ? null : () => Navigator.pop(context, false),
      child: Text(l10n.recipeDetailCancel),
    );
    final saveButton = FilledButton(
      onPressed: _saving ? null : _submit,
      child: _saving
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(l10n.recipeDetailAddToPlan),
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              0,
              HoomiSpacing.lg,
              HoomiSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.recipeDetailAddToPlanDialogTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.recipeDetailAddToPlanDialogDesc,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: HoomiSpacing.lg),
                InkWell(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  onTap: _saving ? null : _pickDate,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.recipeDetailMealPlanDate,
                      suffixIcon: const Icon(Icons.calendar_today_outlined),
                    ),
                    child: Text(dateLabel),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.recipeDetailMealPlanMeal,
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                // One tap instead of opening a dropdown.
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    for (final value in MealSlot.values)
                      ChoiceChip(
                        label: Text(_slotLabel(value, l10n)),
                        selected: _slot == value,
                        onSelected: _saving
                            ? null
                            : (selected) {
                                if (selected) setState(() => _slot = value);
                              },
                      ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _notesController,
                  enabled: !_saving,
                  minLines: 1,
                  maxLines: 4,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: l10n.recipeDetailMealPlanNotes,
                    hintText: l10n.recipeDetailMealPlanNotesHint,
                  ),
                  onSubmitted: (_) => _submit(),
                ),
                if (_failed) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  RecipeDetailInlineMessage(
                    icon: Icons.error_outline,
                    message: l10n.recipeDetailAddToPlanError,
                    isError: true,
                  ),
                ],
                const SizedBox(height: HoomiSpacing.lg),
                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 360) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          saveButton,
                          const SizedBox(height: HoomiSpacing.sm),
                          cancelButton,
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: cancelButton),
                        const SizedBox(width: HoomiSpacing.md),
                        Expanded(child: saveButton),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
