import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_network_image.dart';
import '../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/quill_editor.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/meal_plan_calendar_controller.dart';
import '../data/recipe_detail_controller.dart';
import '../models/recipe_models.dart';

import 'widgets/recipe_add_to_list_sheet.dart';
import 'widgets/recipe_gallery_manager.dart';
import 'widgets/recipe_ingredient_row.dart';
import 'widgets/recipe_readiness_badge.dart';
import 'widgets/recipe_step_row.dart';
import 'widgets/recipe_tag_row.dart';
import 'widgets/recipe_link_picker_sheet.dart';

class RecipeDetailScreen extends ConsumerStatefulWidget {
  const RecipeDetailScreen({super.key, required this.recipeId});

  final String recipeId;

  @override
  ConsumerState<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen> {
  bool _editingNotes = false;
  late TextEditingController _notesCtrl;

  @override
  void initState() {
    super.initState();
    _notesCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  void _showDelete(BuildContext context, String id) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outlined,
        title: 'Delete Recipe',
        description:
            'This will permanently delete the recipe and all its data. This cannot be undone.',
        destructiveLabel: 'Delete Recipe',
        keepLabel: 'Keep',
        onConfirm: () {
          ref.read(recipeDetailControllerProvider(id).notifier).deleteRecipe();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeDetailControllerProvider(widget.recipeId));
    final controller = ref.read(
      recipeDetailControllerProvider(widget.recipeId).notifier,
    );
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    ref.listen(
      recipeDetailControllerProvider(
        widget.recipeId,
      ).select((s) => s.deleteStatus),
      (prev, next) {
        if (next == RecipeMutationStatus.success) {
          controller.clearDeleteFeedback();
          if (context.mounted) {
            context.pop();
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(const SnackBar(content: Text('Recipe deleted')));
          }
        }
      },
    );

    if (state.status == RecipeDetailStatus.loading) {
      return Scaffold(
        appBar: AppBar(),
        body: LoadingView(
          message: 'Loading recipe…',
          semanticsLabel: 'Loading recipe…',
        ),
      );
    }

    if (state.status == RecipeDetailStatus.failure || state.detail == null) {
      return Scaffold(
        appBar: AppBar(),
        body: ErrorView(
          message: 'Could not load recipe.',
          retryLabel: 'Retry',
          onRetry: controller.retry,
        ),
      );
    }

    final recipe = state.detail!;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text(recipe.name, overflow: TextOverflow.ellipsis),
            pinned: true,
            actions: [
              IconButton(
                icon: Icon(
                  recipe.isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border_outlined,
                  color: recipe.isFavorite ? colors.danger : null,
                ),
                onPressed: controller.toggleFavorite,
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'Edit',
                onPressed: () => context.push(
                  '${Routes.recipesDetail_(id: widget.recipeId)}/edit',
                ),
              ),
              IconButton(
                icon: Icon(Icons.delete_outlined, color: colors.danger),
                tooltip: 'Delete',
                onPressed: () => _showDelete(context, widget.recipeId),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: _body(
              context,
              ref,
              recipe,
              colors,
              textTheme,
              l10n,
              controller,
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(
    BuildContext context,
    WidgetRef ref,
    RecipeOut recipe,
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
    RecipeDetailController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: HoomiSpacing.md),
          _coverHeader(context, ref, recipe, colors, textTheme),
          _addToListButton(context, colors),
          _addToPlanButton(context, recipe, colors),
          const SizedBox(height: HoomiSpacing.lg),
          _instructionsSection(recipe, textTheme, l10n),
          const SizedBox(height: HoomiSpacing.lg),
          _nutritionSection(recipe, colors, textTheme, l10n),
          const SizedBox(height: HoomiSpacing.lg),
          _ingredientsSection(context, recipe, colors, textTheme, controller),
          const SizedBox(height: HoomiSpacing.lg),
          _stepsSection(context, recipe, textTheme, controller),
          const SizedBox(height: HoomiSpacing.lg),
          _notesSection(recipe, colors, textTheme, l10n, controller),
          const SizedBox(height: HoomiSpacing.lg),
          if (recipe.photos.isNotEmpty) ...[
            _gallerySection(context, recipe, textTheme, l10n),
            const SizedBox(height: HoomiSpacing.lg),
          ],
          if (recipe.tags.isNotEmpty) ...[
            _tagsSection(recipe, textTheme, l10n),
            const SizedBox(height: HoomiSpacing.lg),
          ],
          if (recipe.relatedRecipes.isNotEmpty) ...[
            _relatedSection(recipe, context, ref, textTheme, l10n),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ],
      ),
    );
  }

  Widget _coverHeader(
    BuildContext context,
    WidgetRef ref,
    RecipeOut recipe,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: recipe.coverUrl != null
              ? AspectRatio(
                  aspectRatio: 16 / 9,
                  child: HoomiNetworkImage(
                    url: recipe.coverUrl!,
                    thumbWidth: 800,
                    thumbQuality: 90,
                    heroTag: 'recipe-${recipe.id}-cover',
                    onTap: () {
                      final coverPhoto = recipe.photos
                          .where((p) => p.isCover)
                          .cast<RecipePhotoOut?>()
                          .firstWhere((_) => true, orElse: () => null);
                      final image = ViewerImage.url(
                        recipe.coverUrl!,
                        heroTag: 'recipe-${recipe.id}-cover',
                        accessToken: ref.read(activeAuthTokenProvider),
                      );
                      ImageViewer.openOne(
                        context,
                        image: image,
                        onEdit: coverPhoto == null
                            ? null
                            : (result) async {
                                final l10n = AppLocalizations.of(context)!;
                                final messenger = ScaffoldMessenger.of(context);
                                final ctrl = ref.read(
                                  recipeDetailControllerProvider(
                                    recipe.id,
                                  ).notifier,
                                );
                                final bytes = await result.croppedFile
                                    .readAsBytes();
                                final ok = await ctrl.replacePhotoBytes(
                                  coverPhoto.id,
                                  bytes: bytes,
                                  filename: 'cover.jpg',
                                );
                                messenger.clearSnackBars();
                                messenger.showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      ok
                                          ? l10n.imageViewerEditSynced
                                          : l10n.imageViewerEditSyncFailed,
                                    ),
                                  ),
                                );
                                return ok;
                              },
                      );
                    },
                  ),
                )
              : AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: colors.surfaceAlt,
                    child: Icon(
                      Icons.image_outlined,
                      size: 48,
                      color: colors.inkMuted,
                    ),
                  ),
                ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: [
            if (recipe.category != null)
              _MetaChip(
                label: recipe.category!.name,
                color: colors.surfaceAlt,
                textColor: colors.inkSoft,
                icon: Icons.bookmark_outline,
              ),
            RecipeReadinessBadge(readiness: recipe.readiness),
            _MetaChip(
              label: _sourceLabel(recipe.sourceType),
              color: colors.accentSoft,
              textColor: colors.accentDeep,
              icon: Icons.source_outlined,
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (recipe.description.isNotEmpty)
          Text(recipe.description, style: textTheme.bodyLarge),
        const SizedBox(height: HoomiSpacing.md),
        _statsGrid(recipe, colors, textTheme),
      ],
    );
  }

  String _sourceLabel(String sourceType) {
    switch (sourceType) {
      case 'import':
        return 'Imported';
      case 'url':
        return 'From URL';
      default:
        return 'Manual';
    }
  }

  Widget _statsGrid(RecipeOut recipe, HoomiColors colors, TextTheme textTheme) {
    final total = recipe.prepTime + recipe.cookTime;
    final l10n = AppLocalizations.of(context);
    final tiles = <Widget>[
      _StatTile(
        icon: Icons.people_outline,
        label: 'Servings',
        value: recipe.servings > 0 ? '${recipe.servings}' : '—',
      ),
      _StatTile(
        icon: Icons.timer_outlined,
        label: 'Prep',
        value: recipe.prepTime > 0 ? '${recipe.prepTime} min' : '—',
      ),
      _StatTile(
        icon: Icons.timer_outlined,
        label: 'Cook',
        value: recipe.cookTime > 0 ? '${recipe.cookTime} min' : '—',
      ),
      if (total > 0)
        _StatTile(
          icon: Icons.timelapse_outlined,
          label: l10n?.recipeDetailStatTotalTime ?? 'Total Time',
          value: '$total min',
        ),
      if (recipe.cuisine != null && recipe.cuisine!.isNotEmpty)
        _StatTile(
          icon: Icons.public,
          label: l10n?.recipeDetailStatCuisine ?? 'Cuisine',
          value: recipe.cuisine!,
        ),
      if (recipe.calories != null)
        _StatTile(
          icon: Icons.local_fire_department_outlined,
          label: l10n?.recipeDetailStatCalories ?? 'kcal',
          value: '${recipe.calories}',
        ),
    ];
    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: tiles,
    );
  }

  Widget _addToListButton(BuildContext context, HoomiColors colors) {
    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.md),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          icon: const Icon(Icons.add_shopping_cart_outlined),
          label: const Text('Add to Shopping List'),
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(HoomiSpacing.radiusXl),
              ),
            ),
            builder: (_) => RecipeAddToListSheet(
              recipeId: widget.recipeId,
              rangeKey: _currentMonthRangeKey(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _addToPlanButton(
    BuildContext context,
    RecipeOut recipe,
    HoomiColors colors,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          icon: const Icon(Icons.calendar_month_outlined),
          label: Text(l10n.recipeDetailAddToPlan),
          onPressed: () => _showAddToPlanDialog(context, recipe),
        ),
      ),
    );
  }

  Future<void> _showAddToPlanDialog(
    BuildContext context,
    RecipeOut recipe,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final dateCtrl = TextEditingController(text: _todayInputDate());
    MealSlot slot = MealSlot.dinner;
    final notesCtrl = TextEditingController();
    bool saving = false;

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: HoomiSpacing.lg,
                right: HoomiSpacing.lg,
                top: HoomiSpacing.lg,
                bottom: MediaQuery.viewInsetsOf(ctx).bottom + HoomiSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.recipeDetailAddToPlanDialogTitle,
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.recipeDetailAddToPlanDialogDesc,
                    style: Theme.of(ctx).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextField(
                    controller: dateCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.recipeDetailMealPlanDate,
                    ),
                    keyboardType: TextInputType.datetime,
                    onTap: () async {
                      FocusScope.of(ctx).requestFocus(FocusNode());
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now().subtract(
                          const Duration(days: 365),
                        ),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (picked != null) {
                        final y = picked.year.toString().padLeft(4, '0');
                        final m = picked.month.toString().padLeft(2, '0');
                        final d = picked.day.toString().padLeft(2, '0');
                        dateCtrl.text = '$y-$m-$d';
                      }
                    },
                    readOnly: true,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  DropdownButtonFormField<MealSlot>(
                    initialValue: slot,
                    decoration: InputDecoration(
                      labelText: l10n.recipeDetailMealPlanMeal,
                    ),
                    items: MealSlot.values
                        .map(
                          (s) => DropdownMenuItem(
                            value: s,
                            child: Text(_mealSlotLabel(s, l10n)),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setSheetState(() {
                      if (v != null) slot = v;
                    }),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextField(
                    controller: notesCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.recipeDetailMealPlanNotes,
                      hintText: l10n.recipeDetailMealPlanNotesHint,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(
                        child: FilledButton(
                          onPressed: saving
                              ? null
                              : () async {
                                  if (dateCtrl.text.isEmpty) return;
                                  setSheetState(() => saving = true);
                                  try {
                                    await ref
                                        .read(
                                          mealPlanCalendarControllerProvider(
                                            _currentMonthRangeKey(),
                                          ).notifier,
                                        )
                                        .createEntry(
                                          MealPlanCreate(
                                            recipeId: recipe.id,
                                            plannedDate: dateCtrl.text,
                                            mealSlot: slot,
                                            notes: notesCtrl.text.trim().isEmpty
                                                ? null
                                                : notesCtrl.text.trim(),
                                          ),
                                        );
                                    if (!ctx.mounted) return;
                                    Navigator.pop(ctx, true);
                                  } catch (_) {
                                    if (!ctx.mounted) return;
                                    setSheetState(() => saving = false);
                                  }
                                },
                          child: saving
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(l10n.recipeDetailAddToPlan),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    if (saved == true) {
      messenger.clearSnackBars();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.recipeDetailAddToPlanSuccess)),
      );
    }
  }

  String _mealSlotLabel(MealSlot slot, AppLocalizations l10n) {
    switch (slot) {
      case MealSlot.breakfast:
        return l10n.mealSlotBreakfast;
      case MealSlot.lunch:
        return l10n.mealSlotLunch;
      case MealSlot.dinner:
        return l10n.mealSlotDinner;
      case MealSlot.snack:
        return l10n.mealSlotSnack;
    }
  }

  Widget _instructionsSection(
    RecipeOut recipe,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    final steps = recipe.steps;
    if (steps.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: 'Instructions'),
        const SizedBox(height: HoomiSpacing.sm),
        for (final step in steps)
          Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).extension<HoomiColors>()!.accentSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${step.position}',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (step.title.isNotEmpty)
                        Text(
                          step.title,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      if (step.body.isNotEmpty)
                        Text(step.body, style: textTheme.bodyLarge),
                      if (step.durationMinutes > 0)
                        Text(
                          '${step.durationMinutes} min',
                          style: textTheme.bodySmall?.copyWith(
                            color: Theme.of(
                              context,
                            ).extension<HoomiColors>()!.inkSoft,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _nutritionSection(
    RecipeOut recipe,
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    final n = recipe.nutrition;
    if (n == null) return const SizedBox.shrink();
    final fields = <(String, num?)>[
      ('Protein (g)', n.protein),
      ('Fat (g)', n.fat),
      ('Carbs (g)', n.carbs),
      ('Fiber (g)', n.fiber),
      ('Sugar (g)', n.sugar),
      ('Sodium (mg)', n.sodium),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: l10n.recipeDetailNutritionFacts),
        const SizedBox(height: HoomiSpacing.sm),
        Container(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Wrap(
            spacing: HoomiSpacing.lg,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final (label, value) in fields)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: textTheme.labelSmall),
                    Text(
                      value?.toString() ?? '—',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _ingredientsSection(
    BuildContext context,
    RecipeOut recipe,
    HoomiColors colors,
    TextTheme textTheme,
    RecipeDetailController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          label: 'Ingredients',
          actionLabel: 'Add',
          onAction: () => _showAddIngredientDialog(context, controller),
        ),
        if (recipe.ingredients.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
            child: Text('No ingredients yet.', style: textTheme.bodyMedium),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recipe.ingredients.length,
            separatorBuilder: (_, __) =>
                Divider(color: colors.hairlineSoft, height: 1),
            itemBuilder: (_, i) {
              final ing = recipe.ingredients[i];
              return Row(
                children: [
                  Expanded(child: RecipeIngredientRow(ingredient: ing)),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    onPressed: () =>
                        _showEditIngredientDialog(context, controller, ing),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: colors.danger,
                      size: 20,
                    ),
                    onPressed: () => controller.deleteIngredient(ing.id),
                  ),
                ],
              );
            },
          ),
      ],
    );
  }

  Widget _stepsSection(
    BuildContext context,
    RecipeOut recipe,
    TextTheme textTheme,
    RecipeDetailController controller,
  ) {
    if (recipe.steps.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          label: 'Steps',
          actionLabel: 'Add',
          onAction: () => _showAddStepDialog(context, controller),
        ),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: recipe.steps.length,
          onReorder: (oldIndex, newIndex) {
            if (newIndex > oldIndex) newIndex--;
            final ids = recipe.steps.map((s) => s.id).toList();
            final id = ids.removeAt(oldIndex);
            ids.insert(newIndex, id);
            controller.reorderSteps(ids);
          },
          itemBuilder: (_, i) {
            final step = recipe.steps[i];
            return Row(
              key: ValueKey(step.id),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: RecipeStepRow(recipeId: recipe.id, step: step),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: () =>
                      _showEditStepDialog(context, controller, step),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20),
                  onPressed: () => controller.deleteStep(step.id),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _notesSection(
    RecipeOut recipe,
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
    RecipeDetailController controller,
  ) {
    final initial = _decodeDelta(recipe.notes);
    final hasNotes = initial.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: SectionHeader(label: 'Notes & Tips')),
            if (!_editingNotes)
              TextButton.icon(
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: Text(l10n.recipeDetailEditNotes),
                onPressed: () => setState(() => _editingNotes = true),
              )
            else
              Row(
                children: [
                  TextButton(
                    onPressed: () => setState(() => _editingNotes = false),
                    child: const Text('Cancel'),
                  ),
                  FilledButton.icon(
                    icon: const Icon(Icons.check, size: 18),
                    label: Text(l10n.recipeDetailSaveNotes),
                    onPressed: () async {
                      await _saveNotes(controller, recipe);
                      if (!mounted) return;
                      setState(() => _editingNotes = false);
                    },
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.xs),
        if (_editingNotes)
          _NotesEditor(
            initialDelta: initial,
            onChanged: (delta) {
              _notesCtrl.text = delta.isEmpty ? '' : jsonEncode(delta);
            },
          )
        else if (hasNotes)
          HoomiQuillEditor(initialDelta: initial, readOnly: true)
        else
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: Text(
              l10n.recipeDetailNotesEmpty,
              style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
            ),
          ),
      ],
    );
  }

  Future<void> _saveNotes(
    RecipeDetailController controller,
    RecipeOut recipe,
  ) async {
    final raw = _notesCtrl.text;
    final update = RecipeUpdate(
      name: recipe.name,
      description: recipe.description,
      servings: recipe.servings,
      prepTime: recipe.prepTime,
      cookTime: recipe.cookTime,
      instructions: recipe.instructions,
      categoryId: recipe.category?.id,
      notes: raw.isEmpty ? null : raw,
      cuisine: recipe.cuisine,
      calories: recipe.calories,
      nutrition: recipe.nutrition,
    );
    await controller.updateRecipe(update);
  }

  Widget _gallerySection(
    BuildContext context,
    RecipeOut recipe,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: l10n.recipeGalleryTitle),
        const SizedBox(height: HoomiSpacing.md),
        RecipeGalleryManager(recipeId: recipe.id, photos: recipe.photos),
      ],
    );
  }

  Widget _tagsSection(
    RecipeOut recipe,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Tags'),
        const SizedBox(height: HoomiSpacing.sm),
        RecipeTagRow(tags: recipe.tags),
      ],
    );
  }

  Widget _relatedSection(
    RecipeOut recipe,
    BuildContext context,
    WidgetRef ref,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          label: 'Related Recipes',
          actionLabel: l10n.recipeLinksAdd,
          onAction: () => showRecipeLinkPickerSheet(
            context: context,
            recipeId: recipe.id,
            detail: recipe,
          ),
        ),
        SizedBox(
          height: 140,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: recipe.relatedRecipes.length,
            separatorBuilder: (_, __) => const SizedBox(width: HoomiSpacing.sm),
            itemBuilder: (_, i) {
              final r = recipe.relatedRecipes[i];
              return SizedBox(
                width: 160,
                child: Stack(
                  children: [
                    Positioned.fill(child: _RelatedCard(summary: r)),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: PopupMenuButton<String>(
                        icon: Container(
                          decoration: BoxDecoration(
                            color: colors.surface.withValues(alpha: 0.85),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(4),
                          child: const Icon(Icons.more_vert, size: 16),
                        ),
                        onSelected: (v) {
                          if (v == 'unlink') {
                            ref
                                .read(
                                  recipeDetailControllerProvider(
                                    recipe.id,
                                  ).notifier,
                                )
                                .unlinkRelated(r.id);
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'unlink',
                            child: Text(l10n.recipeLinksUnlink),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  static String _todayInputDate() {
    final now = DateTime.now();
    return '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
  }

  String _currentMonthRangeKey() {
    final now = DateTime.now();
    String pad2(int n) => n.toString().padLeft(2, '0');
    final lastDay = DateTime(now.year, now.month + 1, 0).day;
    return '${now.year}-${pad2(now.month)}-01,${now.year}-${pad2(now.month)}-${pad2(lastDay)}';
  }

  static List<dynamic> _decodeDelta(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];
    try {
      final v = jsonDecode(raw);
      if (v is List) return v;
    } catch (_) {}
    return const [];
  }

  void _showAddIngredientDialog(
    BuildContext context,
    RecipeDetailController controller,
  ) {
    final nameCtrl = TextEditingController();
    final qtyCtrl = TextEditingController(text: '1');
    final unitCtrl = TextEditingController();
    var optional = false;
    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Add Ingredient'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Name *'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: qtyCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Quantity'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: unitCtrl,
                decoration: const InputDecoration(
                  labelText: 'Unit (e.g. g, ml, cup)',
                ),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                value: optional,
                onChanged: (v) => setState(() => optional = v ?? false),
                title: const Text('Optional'),
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final name = nameCtrl.text.trim();
                if (name.isEmpty) return;
                controller.addIngredient(
                  RecipeIngredientCreate(
                    name: name,
                    quantity: num.tryParse(qtyCtrl.text) ?? 1,
                    unit: unitCtrl.text.trim(),
                    optional: optional,
                  ),
                );
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditIngredientDialog(
    BuildContext context,
    RecipeDetailController controller,
    RecipeIngredientOut ing,
  ) {
    final nameCtrl = TextEditingController(text: ing.name);
    final qtyCtrl = TextEditingController(text: ing.quantity.toString());
    final unitCtrl = TextEditingController(text: ing.unit);
    var optional = ing.optional;
    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Edit Ingredient'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Name *'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: qtyCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Quantity'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: unitCtrl,
                decoration: const InputDecoration(
                  labelText: 'Unit (e.g. g, ml, cup)',
                ),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                value: optional,
                onChanged: (v) => setState(() => optional = v ?? false),
                title: const Text('Optional'),
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final name = nameCtrl.text.trim();
                if (name.isEmpty) return;
                controller.updateIngredient(
                  ing.id,
                  RecipeIngredientUpdate(
                    name: name,
                    quantity: num.tryParse(qtyCtrl.text) ?? ing.quantity,
                    unit: unitCtrl.text.trim(),
                    optional: optional,
                  ),
                );
                Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddStepDialog(
    BuildContext context,
    RecipeDetailController controller,
  ) {
    showDialog<void>(
      context: context,
      builder: (_) => _StepEditDialog(
        onSave: (title, body) {
          controller.createStep(RecipeStepCreate(title: title, body: body));
        },
      ),
    );
  }

  void _showEditStepDialog(
    BuildContext context,
    RecipeDetailController controller,
    RecipeStepOut step,
  ) {
    showDialog<void>(
      context: context,
      builder: (_) => _StepEditDialog(
        initial: step,
        onSave: (title, body) {
          controller.updateStep(
            step.id,
            RecipeStepUpdate(title: title, body: body),
          );
        },
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.label,
    required this.color,
    required this.textColor,
    required this.icon,
  });
  final String label;
  final Color color;
  final Color textColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      constraints: const BoxConstraints(minWidth: 96),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colors.inkSoft),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: colors.inkMuted),
              ),
              Text(
                value,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RelatedCard extends StatelessWidget {
  const _RelatedCard({required this.summary});
  final RecipeOutSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
              child: summary.coverUrl != null
                  ? HoomiNetworkImage(url: summary.coverUrl!)
                  : Container(
                      color: colors.surfaceAlt,
                      child: Icon(
                        Icons.menu_book_outlined,
                        color: colors.inkMuted,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            summary.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _NotesEditor extends StatefulWidget {
  const _NotesEditor({required this.initialDelta, required this.onChanged});
  final List<dynamic> initialDelta;
  final ValueChanged<List<dynamic>> onChanged;

  @override
  State<_NotesEditor> createState() => _NotesEditorState();
}

class _NotesEditorState extends State<_NotesEditor> {
  late List<dynamic> _delta;

  @override
  void initState() {
    super.initState();
    _delta = widget.initialDelta;
  }

  @override
  Widget build(BuildContext context) {
    return HoomiQuillEditor(
      initialDelta: _delta,
      onChanged: (d) {
        _delta = d;
        widget.onChanged(d);
      },
      minHeight: 160,
    );
  }
}

class _StepEditDialog extends StatefulWidget {
  const _StepEditDialog({this.initial, required this.onSave});
  final RecipeStepOut? initial;
  final void Function(String title, String body) onSave;

  @override
  State<_StepEditDialog> createState() => _StepEditDialogState();
}

class _StepEditDialogState extends State<_StepEditDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _bodyCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.initial?.title ?? '');
    _bodyCtrl = TextEditingController(text: widget.initial?.body ?? '');
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initial == null ? 'Add Step' : 'Edit Step'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _bodyCtrl,
            decoration: const InputDecoration(labelText: 'Body'),
            maxLines: 4,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            widget.onSave(_titleCtrl.text.trim(), _bodyCtrl.text.trim());
            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
