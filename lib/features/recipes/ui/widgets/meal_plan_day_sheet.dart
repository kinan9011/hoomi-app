import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/meal_plan_calendar_controller.dart';
import '../../data/recipe_list_controller.dart';
import '../../models/recipe_models.dart';
import 'meal_plan_shared.dart';

/// Bottom sheet for one calendar day: lists the planned meals (open, edit,
/// remove with undo) and assigns another recipe to a meal slot.
///
/// Feedback is rendered inline (live region) instead of with SnackBars: a
/// SnackBar from inside a modal sheet lands on the Scaffold underneath and is
/// hidden behind the sheet.
class MealPlanDaySheet extends ConsumerStatefulWidget {
  const MealPlanDaySheet({
    super.key,
    required this.selectedDate,
    required this.rangeKey,
    this.onOpenRecipe,
  });

  final DateTime selectedDate;

  /// Provider-family key of the calendar range that contains [selectedDate].
  final String rangeKey;

  /// Opens the recipe detail. The caller closes the sheet first.
  final ValueChanged<String>? onOpenRecipe;

  @override
  ConsumerState<MealPlanDaySheet> createState() => _MealPlanDaySheetState();
}

class _SheetFeedback {
  const _SheetFeedback(this.message, {this.isError = false, this.undoEntry});

  final String message;
  final bool isError;
  final MealPlanOut? undoEntry;
}

class _MealPlanDaySheetState extends ConsumerState<MealPlanDaySheet> {
  static const _feedbackDuration = Duration(seconds: 8);

  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();
  String? _selectedRecipeId;
  late MealSlot _selectedMealSlot;
  bool _slotTouched = false;
  bool _isSubmitting = false;
  String? _busyEntryId;
  _SheetFeedback? _feedback;
  Timer? _feedbackTimer;

  String get _dateKey => mealPlanDateKey(widget.selectedDate);

  MealPlanCalendarController get _controller =>
      ref.read(mealPlanCalendarControllerProvider(widget.rangeKey).notifier);

  List<MealPlanOut> get _dayEntries =>
      ref
          .read(mealPlanCalendarControllerProvider(widget.rangeKey))
          .byDate[_dateKey] ??
      const [];

  bool get _isBusy => _isSubmitting || _busyEntryId != null;

  @override
  void initState() {
    super.initState();
    _selectedMealSlot = _suggestedSlot(_dayEntries);
    // The range may still be loading when the sheet opens; re-suggest once
    // the day's meals arrive unless the user already picked a slot.
    ref.listenManual(mealPlanCalendarControllerProvider(widget.rangeKey), (
      previous,
      next,
    ) {
      if (_slotTouched || _isBusy) return;
      final suggested = _suggestedSlot(next.byDate[_dateKey] ?? const []);
      if (suggested != _selectedMealSlot) {
        setState(() => _selectedMealSlot = suggested);
      }
    });
  }

  @override
  void dispose() {
    _feedbackTimer?.cancel();
    _notesController.dispose();
    super.dispose();
  }

  /// First main meal that is still free on this day; snack once all are set.
  MealSlot _suggestedSlot(List<MealPlanOut> entries) {
    final used = entries.map((e) => e.mealSlot).toSet();
    for (final slot in const [
      MealSlot.breakfast,
      MealSlot.lunch,
      MealSlot.dinner,
    ]) {
      if (!used.contains(slot)) return slot;
    }
    return MealSlot.snack;
  }

  void _showFeedback(_SheetFeedback feedback) {
    _feedbackTimer?.cancel();
    setState(() => _feedback = feedback);
    _feedbackTimer = Timer(_feedbackDuration, () {
      if (mounted) setState(() => _feedback = null);
    });
  }

  /// Runs a controller mutation and reports whether it succeeded. The
  /// controller never throws: failures land in `mutationStatus`.
  Future<bool> _mutate(
    Future<void> Function(MealPlanCalendarController controller) action,
  ) async {
    final controller = _controller;
    try {
      await action(controller);
    } catch (_) {
      return false;
    }
    if (!mounted) return false;
    final status = ref
        .read(mealPlanCalendarControllerProvider(widget.rangeKey))
        .mutationStatus;
    final ok = status == MealPlanMutationStatus.success;
    controller.clearMutationFeedback();
    return ok;
  }

  bool _isDuplicate(String recipeId, MealSlot slot) => _dayEntries.any(
    (entry) => entry.recipeId == recipeId && entry.mealSlot == slot,
  );

  Future<void> _assignMeal() async {
    if (_isBusy || !(_formKey.currentState?.validate() ?? false)) return;
    final recipeId = _selectedRecipeId;
    if (recipeId == null) return;
    final l10n = AppLocalizations.of(context)!;
    final notes = _notesController.text.trim();

    setState(() => _isSubmitting = true);
    final ok = await _mutate(
      (controller) => controller.createEntry(
        MealPlanCreate(
          recipeId: recipeId,
          plannedDate: _dateKey,
          mealSlot: _selectedMealSlot,
          notes: notes.isEmpty ? null : notes,
        ),
      ),
    );
    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      if (ok) {
        _selectedRecipeId = null;
        _notesController.clear();
        _slotTouched = false;
        _selectedMealSlot = _suggestedSlot(_dayEntries);
      }
    });
    _showFeedback(
      ok
          ? _SheetFeedback(l10n.mealPlanAssignSuccess)
          : _SheetFeedback(l10n.mealPlanAssignFailure, isError: true),
    );
  }

  Future<void> _remove(MealPlanOut entry) async {
    if (_isBusy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busyEntryId = entry.id);
    final ok = await _mutate((controller) => controller.deleteEntry(entry.id));
    if (!mounted) return;
    setState(() => _busyEntryId = null);
    _showFeedback(
      ok
          ? _SheetFeedback(
              l10n.mealPlanRemovedUndo(entry.recipeName),
              undoEntry: entry,
            )
          : _SheetFeedback(l10n.mealPlanRemoveFailure, isError: true),
    );
  }

  /// Undo re-creates the entry (the backend has no restore endpoint); the
  /// copy gets a new id.
  Future<void> _undoRemove(MealPlanOut entry) async {
    if (_isBusy) return;
    final l10n = AppLocalizations.of(context)!;
    _feedbackTimer?.cancel();
    setState(() {
      _feedback = null;
      _isSubmitting = true;
    });
    final ok = await _mutate(
      (controller) => controller.createEntry(
        MealPlanCreate(
          recipeId: entry.recipeId,
          plannedDate: entry.plannedDate,
          mealSlot: entry.mealSlot,
          notes: entry.notes,
          servings: entry.servings,
        ),
      ),
    );
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    if (!ok) {
      _showFeedback(_SheetFeedback(l10n.mealPlanUndoFailure, isError: true));
    }
  }

  /// Edits or moves the entry in place (`PUT`, same id).
  Future<void> _edit(MealPlanOut entry) async {
    if (_isBusy) return;
    final l10n = AppLocalizations.of(context)!;
    final result = await showDialog<_EntryEdit>(
      context: context,
      builder: (_) => _EditEntryDialog(entry: entry),
    );
    if (result == null || !mounted) return;
    final notes = result.notes.trim();
    final newDate = mealPlanDateKey(result.date);
    final unchanged =
        newDate == entry.plannedDate &&
        result.slot == entry.mealSlot &&
        notes == (entry.notes ?? '').trim() &&
        result.servings == entry.servings;
    if (unchanged) return;

    setState(() => _busyEntryId = entry.id);
    final ok = await _mutate(
      (controller) => controller.updateEntry(
        entry.id,
        MealPlanUpdate(
          plannedDate: newDate,
          mealSlot: result.slot,
          notes: notes.isEmpty ? null : notes,
          servings: result.servings,
        ),
      ),
    );
    if (!mounted) return;
    setState(() => _busyEntryId = null);
    _showFeedback(
      ok
          ? _SheetFeedback(l10n.mealPlanEditSuccess)
          : _SheetFeedback(l10n.mealPlanEditFailure, isError: true),
    );
  }

  void _openRecipe(MealPlanOut entry) {
    final open = widget.onOpenRecipe;
    if (open == null) return;
    open(entry.recipeId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final dateLabel = DateFormat.yMMMMEEEEd(locale).format(widget.selectedDate);

    final calendarState = ref.watch(
      mealPlanCalendarControllerProvider(widget.rangeKey),
    );
    final existingEntries = sortMealPlanEntries(
      calendarState.byDate[_dateKey] ?? const [],
    );
    final entriesLoading =
        existingEntries.isEmpty &&
        (calendarState.status == MealPlanCalendarStatus.loading ||
            calendarState.status == MealPlanCalendarStatus.initial);
    final recipeState = ref.watch(recipePickerControllerProvider);
    final mediaQuery = MediaQuery.of(context);
    final maxHeight =
        (mediaQuery.size.height - mediaQuery.viewInsets.bottom) * 0.9;
    final canAssign = recipeState.recipes.isNotEmpty && !_isBusy;

    return SafeArea(
      top: false,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(bottom: mediaQuery.viewInsets.bottom),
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
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colors.hairline,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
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
                          Semantics(
                            header: true,
                            child: Text(
                              l10n.mealPlanMealsForDate(dateLabel),
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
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
                      tooltip: MaterialLocalizations.of(
                        context,
                      ).closeButtonTooltip,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 180),
                  alignment: AlignmentDirectional.topStart,
                  child: _feedback == null
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                          child: _FeedbackBanner(
                            feedback: _feedback!,
                            onUndo: _feedback!.undoEntry == null || _isBusy
                                ? null
                                : () => _undoRemove(_feedback!.undoEntry!),
                          ),
                        ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Flexible(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (entriesLoading)
                          _SheetStatus(
                            icon: Icons.hourglass_top_rounded,
                            message: l10n.mealPlanLoading,
                            color: colors.info,
                            showProgress: true,
                          )
                        else
                          _ExistingMeals(
                            entries: existingEntries,
                            busyEntryId: _busyEntryId,
                            actionsEnabled: !_isBusy,
                            canOpenRecipe: widget.onOpenRecipe != null,
                            onOpen: _openRecipe,
                            onEdit: _edit,
                            onRemove: _remove,
                          ),
                        const SizedBox(height: HoomiSpacing.xl),
                        Semantics(
                          header: true,
                          child: Text(
                            l10n.mealPlanDaySheetAddMeal,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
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
                            onAction: ref
                                .read(recipePickerControllerProvider.notifier)
                                .retry,
                          )
                        else if (recipeState.recipes.isEmpty)
                          _SheetStatus(
                            icon: Icons.menu_book_outlined,
                            message: l10n.mealPlanNoRecipes,
                            color: colors.inkMuted,
                          )
                        else
                          _buildForm(recipeState.recipes, colors, l10n),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: canAssign ? _assignMeal : null,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.add_rounded),
                  label: Text(l10n.mealPlanDaySheetAssign),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm(
    List<RecipeOutSummary> recipes,
    HoomiColors colors,
    AppLocalizations l10n,
  ) {
    final textTheme = Theme.of(context).textTheme;
    InputDecoration decoration(String label, IconData icon) => InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: colors.surfaceAlt,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        borderSide: BorderSide.none,
      ),
    );

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            key: ValueKey('meal-plan-recipe-$_selectedRecipeId'),
            initialValue: _selectedRecipeId,
            isExpanded: true,
            decoration: decoration(
              l10n.mealPlanRecipeLabel,
              Icons.menu_book_outlined,
            ),
            items: [
              for (final recipe in recipes)
                DropdownMenuItem(
                  value: recipe.id,
                  child: Text(recipe.name, overflow: TextOverflow.ellipsis),
                ),
            ],
            validator: (value) {
              if (value == null) return l10n.mealPlanRecipeRequired;
              if (_isDuplicate(value, _selectedMealSlot)) {
                return l10n.mealPlanDuplicateEntry;
              }
              return null;
            },
            onChanged: _isSubmitting
                ? null
                : (value) => setState(() => _selectedRecipeId = value),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.mealPlanMealTypeLabel,
            style: textTheme.labelLarge?.copyWith(color: colors.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          _MealSlotChoice(
            selected: _selectedMealSlot,
            onSelected: _isSubmitting
                ? null
                : (slot) => setState(() {
                    _slotTouched = true;
                    _selectedMealSlot = slot;
                  }),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _notesController,
            enabled: !_isSubmitting,
            minLines: 1,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            inputFormatters: [LengthLimitingTextInputFormatter(500)],
            decoration: decoration(
              l10n.mealPlanNotesLabel,
              Icons.sticky_note_2_outlined,
            ),
          ),
        ],
      ),
    );
  }
}

class _MealSlotChoice extends StatelessWidget {
  const _MealSlotChoice({required this.selected, required this.onSelected});

  final MealSlot selected;
  final ValueChanged<MealSlot>? onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.xs,
      children: [
        for (final slot in MealSlot.values)
          ChoiceChip(
            avatar: Icon(
              mealSlotIcon(slot),
              size: 18,
              color: mealSlotColor(slot, colors),
            ),
            showCheckmark: false,
            label: Text(mealSlotLabel(slot, l10n)),
            selected: slot == selected,
            onSelected: onSelected == null ? null : (_) => onSelected!(slot),
          ),
      ],
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({required this.feedback, required this.onUndo});

  final _SheetFeedback feedback;
  final VoidCallback? onUndo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final tone = feedback.isError ? colors.danger : colors.success;
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.xs,
          HoomiSpacing.xs,
          HoomiSpacing.xs,
        ),
        constraints: const BoxConstraints(minHeight: 48),
        decoration: BoxDecoration(
          color: tone.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Row(
          children: [
            Icon(
              feedback.isError
                  ? Icons.error_outline_rounded
                  : Icons.check_circle_outline_rounded,
              color: tone,
              size: 20,
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                feedback.message,
                style: theme.textTheme.bodyMedium?.copyWith(color: colors.ink),
              ),
            ),
            if (feedback.undoEntry != null)
              TextButton(onPressed: onUndo, child: Text(l10n.mealPlanUndo)),
          ],
        ),
      ),
    );
  }
}

enum _EntryAction { open, edit, remove }

class _ExistingMeals extends StatelessWidget {
  const _ExistingMeals({
    required this.entries,
    required this.busyEntryId,
    required this.actionsEnabled,
    required this.canOpenRecipe,
    required this.onOpen,
    required this.onEdit,
    required this.onRemove,
  });

  final List<MealPlanOut> entries;
  final String? busyEntryId;
  final bool actionsEnabled;
  final bool canOpenRecipe;
  final ValueChanged<MealPlanOut> onOpen;
  final ValueChanged<MealPlanOut> onEdit;
  final ValueChanged<MealPlanOut> onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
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
            Icon(Icons.restaurant_outlined, color: colors.inkMuted),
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.mealPlanPlannedMeals,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        for (final entry in entries)
          Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: MealPlanEntryTile(
              entry: entry,
              onTap: canOpenRecipe ? () => onOpen(entry) : null,
              trailing: busyEntryId == entry.id
                  ? const Padding(
                      padding: EdgeInsets.all(HoomiSpacing.md),
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : PopupMenuButton<_EntryAction>(
                      tooltip: l10n.mealPlanEntryActions(entry.recipeName),
                      enabled: actionsEnabled,
                      icon: const Icon(Icons.more_vert_rounded),
                      onSelected: (action) => switch (action) {
                        _EntryAction.open => onOpen(entry),
                        _EntryAction.edit => onEdit(entry),
                        _EntryAction.remove => onRemove(entry),
                      },
                      itemBuilder: (context) => [
                        if (canOpenRecipe)
                          PopupMenuItem(
                            value: _EntryAction.open,
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.menu_book_outlined),
                              title: Text(l10n.mealPlanOpenRecipe),
                            ),
                          ),
                        PopupMenuItem(
                          value: _EntryAction.edit,
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.edit_outlined),
                            title: Text(l10n.mealPlanEditEntry),
                          ),
                        ),
                        PopupMenuItem(
                          value: _EntryAction.remove,
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.delete_outline_rounded,
                              color: colors.danger,
                            ),
                            title: Text(
                              l10n.mealPlanRemoveAction,
                              style: TextStyle(color: colors.danger),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
      ],
    );
  }
}

/// One planned meal: slot icon + label, recipe name and notes. Shared by the
/// day sheet and the calendar agenda.
class MealPlanEntryTile extends StatelessWidget {
  const MealPlanEntryTile({
    super.key,
    required this.entry,
    this.onTap,
    this.trailing,
  });

  final MealPlanOut entry;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final slotColor = mealSlotColor(entry.mealSlot, colors);
    final notes = entry.notes?.trim() ?? '';

    return Material(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      clipBehavior: Clip.antiAlias,
      child: Semantics(
        hint: onTap == null ? null : l10n.mealPlanOpenRecipe,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                trailing == null ? HoomiSpacing.md : 0,
                HoomiSpacing.sm,
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: slotColor.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      mealSlotIcon(entry.mealSlot),
                      size: 20,
                      color: slotColor,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          mealSlotLabel(entry.mealSlot, l10n),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.inkSoft,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          entry.recipeName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.ink,
                          ),
                        ),
                        if (notes.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            notes,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.inkSoft,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  ?trailing,
                ],
              ),
            ),
          ),
        ),
      ),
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

class _EntryEdit {
  const _EntryEdit({
    required this.date,
    required this.slot,
    required this.notes,
    this.servings,
  });

  final DateTime date;
  final MealSlot slot;
  final String notes;

  /// `null` = the recipe's default servings.
  final int? servings;
}

class _EditEntryDialog extends StatefulWidget {
  const _EditEntryDialog({required this.entry});

  final MealPlanOut entry;

  @override
  State<_EditEntryDialog> createState() => _EditEntryDialogState();
}

class _EditEntryDialogState extends State<_EditEntryDialog> {
  late DateTime _date;
  late MealSlot _slot;
  late final TextEditingController _notes;
  late final TextEditingController _servings;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _date =
        parseMealPlanDate(widget.entry.plannedDate) ??
        mealPlanDay(DateTime.now());
    _slot = widget.entry.mealSlot;
    _notes = TextEditingController(text: widget.entry.notes ?? '');
    _servings = TextEditingController(
      text: widget.entry.servings?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _notes.dispose();
    _servings.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() => _date = mealPlanDay(picked));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();

    return AlertDialog(
      title: Text(l10n.mealPlanEditEntry),
      scrollable: true,
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.entry.recipeName,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            InkWell(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              onTap: _pickDate,
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.mealPlanDateLabel,
                  prefixIcon: const Icon(Icons.event_outlined),
                  filled: true,
                  fillColor: colors.surfaceAlt,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    borderSide: BorderSide.none,
                  ),
                ),
                child: Text(DateFormat.yMMMEd(locale).format(_date)),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.mealPlanMealTypeLabel,
              style: textTheme.labelLarge?.copyWith(color: colors.inkSoft),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            _MealSlotChoice(
              selected: _slot,
              onSelected: (slot) => setState(() => _slot = slot),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _notes,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              inputFormatters: [LengthLimitingTextInputFormatter(500)],
              decoration: InputDecoration(
                labelText: l10n.mealPlanNotesLabel,
                prefixIcon: const Icon(Icons.sticky_note_2_outlined),
                filled: true,
                fillColor: colors.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            // Empty = the recipe's default servings.
            TextFormField(
              key: const ValueKey('meal-plan-edit-servings'),
              controller: _servings,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(3),
              ],
              decoration: InputDecoration(
                labelText: l10n.recipeDetailServings,
                hintText: widget.entry.recipeServings > 0
                    ? '${widget.entry.recipeServings}'
                    : null,
                prefixIcon: const Icon(Icons.people_outline),
                filled: true,
                fillColor: colors.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
              validator: (value) {
                final text = value?.trim() ?? '';
                if (text.isEmpty) return null;
                final n = int.tryParse(text);
                return n == null || n < 1
                    ? l10n.recipeAddToListServingsInvalid
                    : null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            Navigator.of(context).pop(
              _EntryEdit(
                date: _date,
                slot: _slot,
                notes: _notes.text,
                servings: int.tryParse(_servings.text.trim()),
              ),
            );
          },
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
