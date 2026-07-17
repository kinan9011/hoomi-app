import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/recipe_detail_controller.dart';
import '../data/recipes_repository.dart';
import '../models/recipe_models.dart';
import 'widgets/recipe_create_form.dart';
import 'widgets/recipe_gallery_manager.dart';
import 'widgets/recipe_ingredient_edit_dialog.dart';
import 'widgets/recipe_ingredient_row.dart';
import 'widgets/recipe_scrape_preview.dart';
import 'widgets/recipe_step_edit_dialog.dart';

class RecipeCreateScreen extends ConsumerStatefulWidget {
  const RecipeCreateScreen({super.key, this.recipeId});

  final String? recipeId;

  @override
  ConsumerState<RecipeCreateScreen> createState() => _RecipeCreateScreenState();
}

class _RecipeCreateScreenState extends ConsumerState<RecipeCreateScreen> {
  final _createFormKey = GlobalKey<RecipeCreateFormState>();
  late final TextEditingController _urlCtrl;
  late final TextEditingController _jsonCtrl;

  bool _isLoading = false;
  RecipeScrapeResponse? _scrapeResult;
  String? _scrapeError;
  bool _isImporting = false;
  String? _jsonError;

  bool get _isEdit => widget.recipeId != null;

  @override
  void initState() {
    super.initState();
    _urlCtrl = TextEditingController();
    _jsonCtrl = TextEditingController();
    _urlCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    _jsonCtrl.dispose();
    super.dispose();
  }

  Future<void> _onManualSave(RecipeCreate create) async {
    setState(() => _isLoading = true);
    try {
      final recipe = await ref
          .read(recipesRepositoryProvider)
          .createRecipe(create);
      if (!mounted) return;
      setState(() => _isLoading = false);
      context.pop();
      context.push(Routes.recipesDetail_(id: recipe.id));
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      final l10n = AppLocalizations.of(context)!;
      final colors = Theme.of(context).extension<HoomiColors>()!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.recipeCreateSaveFailed),
            backgroundColor: colors.danger,
          ),
        );
    }
  }

  Future<void> _onManualEdit(RecipeCreate create) async {
    final update = RecipeUpdate(
      name: create.name,
      description: create.description ?? '',
      servings: create.servings,
      prepTime: create.prepTime,
      cookTime: create.cookTime,
      instructions: create.instructions,
      categoryId: create.categoryId,
      notes: create.notes,
      cuisine: create.cuisine,
      calories: create.calories,
      nutrition: create.nutrition,
    );
    setState(() => _isLoading = true);
    try {
      await ref
          .read(recipesRepositoryProvider)
          .updateRecipe(widget.recipeId!, update);
      if (!mounted) return;
      setState(() => _isLoading = false);
      // ponytail: refresh the live detail so ingredient/step/gallery
      // mutations that ran while the form was open stay consistent.
      ref
          .read(recipeDetailControllerProvider(widget.recipeId!).notifier)
          .refresh();
      final messenger = ScaffoldMessenger.of(context);
      messenger.clearSnackBars();
      messenger.showSnackBar(
        const SnackBar(content: Text('Recipe updated')),
      );
      if (mounted) context.pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      final l10n = AppLocalizations.of(context)!;
      final colors = Theme.of(context).extension<HoomiColors>()!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.recipeCreateSaveFailed),
            backgroundColor: colors.danger,
          ),
        );
    }
  }

  Future<void> _onPreview() async {
    setState(() {
      _isLoading = true;
      _scrapeResult = null;
      _scrapeError = null;
    });
    try {
      final result = await ref
          .read(recipesRepositoryProvider)
          .scrapeRecipe(_urlCtrl.text.trim());
      if (!mounted) return;
      setState(() {
        _scrapeResult = result;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _scrapeError = AppLocalizations.of(context)!.recipeCreateScrapeFailed;
        _isLoading = false;
      });
    }
  }

  Future<void> _onImport() async {
    if (_scrapeResult == null) return;
    setState(() => _isImporting = true);
    final scrape = _scrapeResult!;
    final request = RecipeImportRequest(
      sourceType: 'url',
      sourceUrl: _urlCtrl.text.trim(),
      imageUrl: scrape.imageUrl,
      recipe: RecipeCreate(
        name: scrape.recipe.name,
        description: scrape.recipe.description,
        servings: scrape.recipe.servings,
        prepTime: scrape.recipe.prepTime,
        cookTime: scrape.recipe.cookTime,
        instructions: scrape.recipe.instructions,
        notes: scrape.recipe.notes,
        cuisine: scrape.recipe.cuisine,
        calories: scrape.recipe.calories,
      ),
      ingredients: scrape.recipe.ingredients
          ?.map(
            (i) => RecipeIngredientCreate(
              name: i.name,
              quantity: i.quantity,
              unit: i.unit,
              optional: false,
            ),
          )
          .toList(),
      steps: scrape.recipe.steps,
      // ponytail: divergence — backend omits tags when null; pass only if present.
      tags: scrape.tags,
    );
    try {
      final recipe = await ref
          .read(recipesRepositoryProvider)
          .importRecipe(request);
      if (!mounted) return;
      setState(() => _isImporting = false);
      context.pop();
      context.push(Routes.recipesDetail_(id: recipe.id));
    } catch (_) {
      if (!mounted) return;
      setState(() => _isImporting = false);
      final l10n = AppLocalizations.of(context)!;
      final colors = Theme.of(context).extension<HoomiColors>()!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.recipeCreateImportFailed),
            backgroundColor: colors.danger,
          ),
        );
    }
  }

  Future<void> _onJsonImport() async {
    final raw = _jsonCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() => _jsonError = 'Empty');
      return;
    }
    try {
      final json = jsonDecode(raw);
      if (json is! Map<String, dynamic>) {
        throw const FormatException('Expected JSON object');
      }
      final request = RecipeImportRequest.fromJson(json);
      setState(() => _isImporting = true);
      final recipe = await ref
          .read(recipesRepositoryProvider)
          .importRecipe(request);
      if (!mounted) return;
      setState(() => _isImporting = false);
      context.pop();
      context.push(Routes.recipesDetail_(id: recipe.id));
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _jsonError = e.toString();
        _isImporting = false;
      });
    }
  }

  Future<void> _showAddIngredientDialog(
    RecipeDetailController controller,
  ) async {
    await showRecipeIngredientEditDialog(
      context,
      onCreate: (payload) async {
        await controller.addIngredient(payload);
        return ref.read(recipeDetailControllerProvider(widget.recipeId!))
                .ingredientStatus ==
            RecipeMutationStatus.success;
      },
    );
  }

  Future<void> _showEditIngredientDialog(
    RecipeDetailController controller,
    RecipeIngredientOut ing,
  ) async {
    final result =
        await showRecipeIngredientEditDialog(context, initial: ing);
    if (result is RecipeIngredientUpdate) {
      await controller.updateIngredient(ing.id, result);
    }
  }

  Widget _ingredientsSection(
    RecipeOut detail,
    RecipeDetailController controller,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          label: 'Ingredients',
          actionLabel: 'Add',
          onAction: () => _showAddIngredientDialog(controller),
        ),
        if (detail.ingredients.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: Text(
              'No ingredients yet.',
              style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: detail.ingredients.length,
            separatorBuilder: (_, __) =>
                Divider(color: colors.hairlineSoft, height: 1),
            itemBuilder: (_, i) {
              final ing = detail.ingredients[i];
              return Row(
                children: [
                  Expanded(child: RecipeIngredientRow(ingredient: ing)),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    onPressed: () =>
                        _showEditIngredientDialog(controller, ing),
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
    RecipeOut detail,
    RecipeDetailController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (detail.steps.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        SectionHeader(
          label: 'Steps',
          actionLabel: 'Add',
          onAction: () => showRecipeStepEditDialog(
            context: context,
            recipeId: widget.recipeId!,
            onCreate: (payload) async {
              await controller.createStep(payload);
              return ref.read(recipeDetailControllerProvider(widget.recipeId!))
                  .stepStatus == RecipeMutationStatus.success;
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
          child: Text(
            l10n.recipeDetailNotesEmpty,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          label: 'Steps',
          actionLabel: 'Add',
          onAction: () => showRecipeStepEditDialog(
            context: context,
            recipeId: widget.recipeId!,
            onCreate: (payload) async {
              await controller.createStep(payload);
              return ref.read(recipeDetailControllerProvider(widget.recipeId!))
                  .stepStatus == RecipeMutationStatus.success;
            },
          ),
        ),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: detail.steps.length,
          buildDefaultDragHandles: false,
          onReorder: (oldIndex, newIndex) {
            if (newIndex > oldIndex) newIndex--;
            final ids = detail.steps.map((s) => s.id).toList();
            final id = ids.removeAt(oldIndex);
            ids.insert(newIndex, id);
            controller.reorderSteps(ids);
          },
          itemBuilder: (_, i) {
            final step = detail.steps[i];
            return Row(
              key: ValueKey(step.id),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ReorderableDragStartListener(
                  index: i,
                  child: const Padding(
                    padding: EdgeInsets.only(right: HoomiSpacing.xs),
                    child: Icon(Icons.drag_handle, size: 20),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (step.title.isNotEmpty)
                          Text(
                            step.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        if (step.body.isNotEmpty)
                          Text(step.body),
                        if (step.durationMinutes > 0)
                          Text(
                            '${step.durationMinutes} min',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .extension<HoomiColors>()!
                                      .inkSoft,
                                ),
                          ),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: () => showRecipeStepEditDialog(
                    context: context,
                    recipeId: widget.recipeId!,
                    initial: step,
                    onUpdate: (payload) async {
                      await controller.updateStep(step.id, payload);
                      return ref
                              .read(recipeDetailControllerProvider(
                                widget.recipeId!,
                              ))
                              .stepStatus ==
                          RecipeMutationStatus.success;
                    },
                  ),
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

  Widget _gallerySection(RecipeOut detail, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: l10n.recipeGalleryTitle),
        const SizedBox(height: HoomiSpacing.sm),
        RecipeGalleryManager(
          recipeId: widget.recipeId!,
          photos: detail.photos,
        ),
      ],
    );
  }

  Widget _manualTab() {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (_isEdit) {
      final state = ref.watch(
        recipeDetailControllerProvider(widget.recipeId!),
      );
      if (state.status == RecipeDetailStatus.loading ||
          state.detail == null) {
        return Scaffold(
          body: LoadingView(message: l10n.recipeListLoading),
        );
      }
      final detail = state.detail!;
      final controller = ref.read(
        recipeDetailControllerProvider(widget.recipeId!).notifier,
      );
      final textTheme = Theme.of(context).textTheme;
      return Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RecipeCreateForm(
                key: _createFormKey,
                initial: detail,
                onSave: _onManualEdit,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              _ingredientsSection(detail, controller, colors, textTheme),
              const SizedBox(height: HoomiSpacing.lg),
              _stepsSection(detail, controller),
              const SizedBox(height: HoomiSpacing.lg),
              _gallerySection(detail, l10n),
              const SizedBox(height: HoomiSpacing.xl),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              0,
              HoomiSpacing.md,
              HoomiSpacing.md,
            ),
            child: FilledButton(
              onPressed: _isLoading
                  ? null
                  : () => _createFormKey.currentState?.submit(),
              child: _isLoading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colors.accentInk,
                      ),
                    )
                  : Text(l10n.recipeCreateSave),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: RecipeCreateForm(
          key: _createFormKey,
          initial: null,
          onSave: _onManualSave,
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            0,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          child: FilledButton(
            onPressed: _isLoading
                ? null
                : () => _createFormKey.currentState?.submit(),
            child: _isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.accentInk,
                    ),
                  )
                : Text(l10n.recipeCreateSave),
          ),
        ),
      ),
    );
  }

  Widget _urlTab() {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _urlCtrl,
              decoration: InputDecoration(
                labelText: l10n.recipeCreateImportUrl,
                hintText: l10n.recipeCreateImportUrlHint,
                prefixIcon: const Icon(Icons.link_outlined),
                filled: true,
                fillColor: colors.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (!_isLoading)
              OutlinedButton.icon(
                icon: const Icon(Icons.search),
                onPressed: _urlCtrl.text.trim().isEmpty ? null : _onPreview,
                label: Text(l10n.recipeCreateImportPreview),
              )
            else
              const Center(child: CircularProgressIndicator()),
            if (_scrapeError != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                _scrapeError!,
                style: textTheme.bodyMedium?.copyWith(color: colors.danger),
              ),
            ],
            if (_scrapeResult != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              RecipeScrapePreview(scrapeResult: _scrapeResult!),
              const SizedBox(height: HoomiSpacing.md),
              FilledButton.icon(
                icon: const Icon(Icons.download_outlined),
                onPressed: _isImporting ? null : _onImport,
                label: _isImporting
                    ? Text(l10n.recipeCreateImporting)
                    : Text(l10n.recipeCreateImportRecipe),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _jsonTab() {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: TextField(
                controller: _jsonCtrl,
                maxLines: null,
                expands: true,
                keyboardType: TextInputType.multiline,
                textAlignVertical: TextAlignVertical.top,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                decoration: InputDecoration(
                  hintText: l10n.recipeCreateImportJsonHint,
                  filled: true,
                  fillColor: colors.surfaceAlt,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            if (_jsonError != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                _jsonError!,
                style: textTheme.bodyMedium?.copyWith(color: colors.danger),
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
            FilledButton.icon(
              icon: const Icon(Icons.upload_outlined),
              onPressed: _isImporting ? null : _onJsonImport,
              label: _isImporting
                  ? Text(l10n.recipeCreateImporting)
                  : Text(l10n.recipeCreateImportJsonAction),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditMode = _isEdit;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: isEditMode ? 1 : 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            isEditMode ? l10n.recipeEditTitle : l10n.recipeCreateTitle,
          ),
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: l10n.recipeCreateCancel,
            onPressed: () => context.pop(),
          ),
          bottom: isEditMode
              ? null
              : TabBar(
                  tabs: [
                    Tab(text: l10n.recipeCreateTabManual),
                    Tab(text: l10n.recipeCreateTabImportUrl),
                    Tab(text: l10n.recipeCreateTabImportJson),
                  ],
                  indicatorColor: colors.accent,
                  labelColor: colors.accent,
                  unselectedLabelColor: colors.inkSoft,
                ),
        ),
        body: isEditMode
            ? _manualTab()
            : TabBarView(children: [_manualTab(), _urlTab(), _jsonTab()]),
      ),
    );
  }
}