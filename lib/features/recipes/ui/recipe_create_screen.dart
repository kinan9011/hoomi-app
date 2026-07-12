import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../data/recipe_detail_controller.dart';
import '../data/recipes_repository.dart';
import '../models/recipe_models.dart';
import 'widgets/recipe_create_form.dart';
import 'widgets/recipe_scrape_preview.dart';

class RecipeCreateScreen extends ConsumerStatefulWidget {
  const RecipeCreateScreen({super.key, this.recipeId});

  final String? recipeId;

  @override
  ConsumerState<RecipeCreateScreen> createState() => _RecipeCreateScreenState();
}

class _RecipeCreateScreenState extends ConsumerState<RecipeCreateScreen> {
  final _createFormKey = GlobalKey<RecipeCreateFormState>();
  late final TextEditingController _urlCtrl;

  bool _isLoading = false;
  RecipeScrapeResponse? _scrapeResult;
  String? _scrapeError;
  bool _isImporting = false;

  @override
  void initState() {
    super.initState();
    _urlCtrl = TextEditingController();
    _urlCtrl.addListener(() => setState(() {}));
    if (widget.recipeId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final detail =
            ref.read(recipeDetailControllerProvider(widget.recipeId!)).detail;
        if (detail != null && _createFormKey.currentState != null) {
          _createFormKey.currentState!.prefill(detail);
        }
      });
    }
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    super.dispose();
  }

  Future<void> _onManualSave(RecipeCreate create) async {
    setState(() => _isLoading = true);
    try {
      final recipe =
          await ref.read(recipesRepositoryProvider).createRecipe(create);
      if (!mounted) return;
      setState(() => _isLoading = false);
      context.pop();
      context.push(Routes.recipesDetail_(id: recipe.id));
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      final colors = Theme.of(context).extension<HoomiColors>()!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(
          content: const Text('Could not create recipe. Try again.'),
          backgroundColor: colors.danger,
        ));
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
      context.pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      final colors = Theme.of(context).extension<HoomiColors>()!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(
          content: const Text('Could not save changes. Try again.'),
          backgroundColor: colors.danger,
        ));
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
        _scrapeError =
            'Could not fetch recipe from that URL. Check the URL and try again.';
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
          ?.map((i) => RecipeIngredientCreate(
                name: i.name,
                quantity: i.quantity,
                unit: i.unit,
                optional: false,
              ))
          .toList(),
      steps: scrape.recipe.steps,
      // ponytail: divergence #11 — backend omits tags when empty; pass null-safely
      tags: scrape.tags,
    );
    try {
      final recipe =
          await ref.read(recipesRepositoryProvider).importRecipe(request);
      if (!mounted) return;
      setState(() => _isImporting = false);
      context.pop();
      context.push(Routes.recipesDetail_(id: recipe.id));
    } catch (_) {
      if (!mounted) return;
      setState(() => _isImporting = false);
      final colors = Theme.of(context).extension<HoomiColors>()!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(
          content: const Text('Import failed. Try again.'),
          backgroundColor: colors.danger,
        ));
    }
  }

  Widget _manualTab() {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: RecipeCreateForm(
          key: _createFormKey,
          onSave:
              widget.recipeId != null ? _onManualEdit : _onManualSave,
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
            onPressed:
                _isLoading ? null : () => _createFormKey.currentState?.submit(),
            child: _isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.accentInk,
                    ),
                  )
                : const Text('Save Recipe'),
          ),
        ),
      ),
    );
  }

  Widget _importTab() {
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
                labelText: 'Recipe URL',
                hintText: 'Paste a recipe URL…',
                prefixIcon: const Icon(Icons.link_outlined),
                filled: true,
                fillColor: colors.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (!_isLoading)
              OutlinedButton(
                onPressed:
                    _urlCtrl.text.trim().isEmpty ? null : _onPreview,
                child: const Text('Preview'),
              )
            else
              const CircularProgressIndicator(),
            if (_scrapeError != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                _scrapeError!,
                style: textTheme.bodyMedium
                    ?.copyWith(color: colors.danger),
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
                    ? const Text('Importing…')
                    : const Text('Import Recipe'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditMode = widget.recipeId != null;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return DefaultTabController(
      length: isEditMode ? 1 : 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditMode ? 'Edit Recipe' : 'New Recipe'),
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: 'Close',
            onPressed: () => context.pop(),
          ),
          bottom: isEditMode
              ? null
              : TabBar(
                  tabs: const [
                    Tab(text: 'Manual'),
                    Tab(text: 'Import URL'),
                  ],
                  indicatorColor: colors.accent,
                  labelColor: colors.accent,
                  unselectedLabelColor: colors.inkSoft,
                ),
        ),
        body: isEditMode
            ? _manualTab()
            : TabBarView(children: [_manualTab(), _importTab()]),
      ),
    );
  }
}
