import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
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
  final _formKey = GlobalKey<FormState>();
  String? _selectedRecipeId;
  MealSlot _selectedMealSlot = MealSlot.lunch;
  bool _isSubmitting = false;
  String? _deletingEntryId;

  String get _dateKey {
    final date = widget.selectedDate;
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  String _mealSlotLabel(MealSlot slot, AppLocalizations l10n) => switch (slot) {
    MealSlot.breakfast => l10n.mealSlotBreakfast,
    MealSlot.lunch => l10n.mealSlotLunch,
    MealSlot.dinner => l10n.mealSlotDinner,
    MealSlot.snack => l10n.mealSlotSnack,
  };

  Future<void> _assignMeal() async {
    if (_isSubmitting || !(_formKey.currentState?.validate() ?? false)) return;
    final recipeId = _selectedRecipeId;
    if (recipeId == null) return;

    setState(() => _isSubmitting = true);
    try {
      await ref
          .read(mealPlanCalendarControllerProvider(widget.rangeKey).notifier)
          .createEntry(
        MealPlanCreate(
          recipeId: recipeId,
          plannedDate: _dateKey,
          mealSlot: _selectedMealSlot,
        ),
      );
      if (!mounted) return;
      final updatedState = ref.read(
        mealPlanCalendarControllerProvider(widget.rangeKey),
      );
      if (updatedState.status == MealPlanCalendarStatus.failure) {
        throw StateError('Meal plan mutation failed');
      }
      setState(() => _selectedRecipeId = null);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.mealPlanAssignSuccess),
          ),
        );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.mealPlanAssignFailure),
          ),
        );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _confirmDelete(MealPlanOut entry) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.mealPlanRemoveTitle),
        content: Text(l10n.mealPlanRemoveBody(entry.recipeName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(
                dialogContext,
              ).extension<HoomiColors>()!.danger,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            child: Text(l10n.mealPlanRemoveAction),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(() => _deletingEntryId = entry.id);
    try {
      final controller = ref.read(
        mealPlanCalendarControllerProvider(widget.rangeKey).notifier,
      );
      await Future.sync(() => controller.deleteEntry(entry.id));
      if (!mounted) return;
      final updatedState = ref.read(
        mealPlanCalendarControllerProvider(widget.rangeKey),
      );
      if (updatedState.status == MealPlanCalendarStatus.failure) {
        throw StateError('Meal plan mutation failed');
      }
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.mealPlanRemoveSuccess)),
        );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.mealPlanRemoveFailure)),
        );
    } finally {
      if (mounted) setState(() => _deletingEntryId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;
    final l10n = AppLocalizations.of(context)!;
    final dateLabel = MaterialLocalizations.of(
      context,
    ).formatFullDate(widget.selectedDate);

    final calendarState = ref.watch(
      mealPlanCalendarControllerProvider(widget.rangeKey),
    );
    final existingEntries = calendarState.byDate[_dateKey] ?? const [];
    final recipeState = ref.watch(recipeListControllerProvider);
    final recipeController = ref.read(recipeListControllerProvider.notifier);
    final mediaQuery = MediaQuery.of(context);
    final availableHeight =
        mediaQuery.size.height - mediaQuery.viewInsets.bottom;
    final maxHeight = availableHeight * 0.9;

    return SafeArea(
      top: false,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: mediaQuery.viewInsets.bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              HoomiSpacing.sm,
              HoomiSpacing.lg,
              HoomiSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.hairlineSoft,
                    borderRadius: BorderRadius.circular(
                      HoomiSpacing.radiusFull,
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.mealPlanMealsForDate(dateLabel),
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            l10n.mealPlanDaySheetSubtitle,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.inkSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: MaterialLocalizations.of(context)
                          .closeButtonTooltip,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Flexible(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _ExistingMeals(
                          entries: existingEntries,
                          colors: colors,
                          mealSlotLabel: (slot) =>
                              _mealSlotLabel(slot, l10n),
                          deletingEntryId: _deletingEntryId,
                          onDelete: _confirmDelete,
                        ),
                        const SizedBox(height: HoomiSpacing.xl),
                        Text(
                          l10n.mealPlanDaySheetAddMeal,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        if (recipeState.status == RecipeListStatus.loading &&
                            recipeState.recipes.isEmpty)
                          _SheetStatus(
                            icon: Icons.hourglass_top_rounded,
                            message: l10n.mealPlanRecipesLoading,
                            color: colors.info,
                            showProgress: true,
                          )
                        else if (recipeState.status ==
                            RecipeListStatus.failure &&
                            recipeState.recipes.isEmpty)
                          _SheetStatus(
                            icon: Icons.cloud_off_outlined,
                            message: l10n.mealPlanRecipesLoadFailure,
                            color: colors.danger,
                            actionLabel: l10n.mealPlanRetry,
                            onAction: recipeController.retry,
                          )
                        else if (recipeState.recipes.isEmpty)
                            _SheetStatus(
                              icon: Icons.menu_book_outlined,
                              message: l10n.mealPlanNoRecipes,
                              color: colors.inkMuted,
                            )
                          else
                            Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  DropdownButtonFormField<String>(
                                    key: ValueKey(_selectedRecipeId),
                                    initialValue: _selectedRecipeId,
                                    isExpanded: true,
                                    decoration: InputDecoration(
                                      labelText: l10n.mealPlanRecipeLabel,
                                      prefixIcon: const Icon(
                                        Icons.menu_book_outlined,
                                      ),
                                      filled: true,
                                      fillColor: colors.surfaceAlt,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          HoomiSpacing.radiusMd,
                                        ),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                    items: recipeState.recipes
                                        .map(
                                          (recipe) => DropdownMenuItem(
                                        value: recipe.id,
                                        child: Text(
                                          recipe.name,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                        .toList(growable: false),
                                    validator: (value) => value == null
                                        ? l10n.mealPlanRecipeRequired
                                        : null,
                                    onChanged: _isSubmitting
                                        ? null
                                        : (value) => setState(
                                          () => _selectedRecipeId = value,
                                    ),
                                  ),
                                  const SizedBox(height: HoomiSpacing.md),
                                  DropdownButtonFormField<MealSlot>(
                                    initialValue: _selectedMealSlot,
                                    isExpanded: true,
                                    decoration: InputDecoration(
                                      labelText: l10n.mealPlanMealTypeLabel,
                                      prefixIcon: const Icon(
                                        Icons.restaurant_outlined,
                                      ),
                                      filled: true,
                                      fillColor: colors.surfaceAlt,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          HoomiSpacing.radiusMd,
                                        ),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                    items: MealSlot.values
                                        .map(
                                          (slot) => DropdownMenuItem(
                                        value: slot,
                                        child: Text(
                                          _mealSlotLabel(slot, l10n),
                                        ),
                                      ),
                                    )
                                        .toList(growable: false),
                                    onChanged: _isSubmitting
                                        ? null
                                        : (value) {
                                      if (value != null) {
                                        setState(
                                              () => _selectedMealSlot = value,
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: recipeState.recipes.isEmpty || _isSubmitting
                        ? null
                        : _assignMeal,
                    icon: _isSubmitting
                        ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : const Icon(Icons.add_rounded),
                    label: Text(l10n.mealPlanDaySheetAssign),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExistingMeals extends StatelessWidget {
  const _ExistingMeals({
    required this.entries,
    required this.colors,
    required this.mealSlotLabel,
    required this.deletingEntryId,
    required this.onDelete,
  });

  final List<MealPlanOut> entries;
  final HoomiColors colors;
  final String Function(MealSlot slot) mealSlotLabel;
  final String? deletingEntryId;
  final Future<void> Function(MealPlanOut entry) onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (entries.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        ),
        child: Row(
          children: [
            Icon(Icons.free_breakfast_outlined, color: colors.inkMuted),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                l10n.mealPlanNoMealsForDay,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.inkSoft,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.mealPlanPlannedMeals,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        for (final entry in entries)
          Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: Container(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.xs,
                HoomiSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          mealSlotLabel(entry.mealSlot),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.inkSoft,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          entry.recipeName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.mealPlanRemoveTooltip(entry.recipeName),
                    icon: deletingEntryId == entry.id
                        ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : Icon(
                      Icons.delete_outline_rounded,
                      color: colors.danger,
                    ),
                    onPressed: deletingEntryId == null
                        ? () {
                      onDelete(entry);
                    }
                        : null,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _SheetStatus extends StatelessWidget {
  const _SheetStatus({
    required this.icon,
    required this.message,
    required this.color,
    this.showProgress = false,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final Color color;
  final bool showProgress;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).extension<HoomiColors>()!.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: Text(message)),
            ],
          ),
          if (showProgress) ...[
            const SizedBox(height: HoomiSpacing.md),
            const LinearProgressIndicator(),
          ],
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: HoomiSpacing.md),
            OutlinedButton.icon(
              onPressed: onAction,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}