import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/recipes_repository.dart';
import '../models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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
  late final TextEditingController _jsonCtrl;

  bool _isLoading = false;
  RecipeScrapeResponse? _scrapeResult;
  String? _scrapeError;
  bool _isImporting = false;
  String? _jsonError;
  bool _loadingDetail = false;

  bool get _isEdit => widget.recipeId != null;

  @override
  void initState() {
    super.initState();
    _urlCtrl = TextEditingController();
    _jsonCtrl = TextEditingController();
    _urlCtrl.addListener(() => setState(() {}));
    if (_isEdit) {
      _loadingDetail = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadForEdit());
    }
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    _jsonCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadForEdit() async {
    try {
      final detail = await ref
          .read(recipesRepositoryProvider)
          .fetchRecipe(widget.recipeId!);
      if (!mounted) return;
      setState(() => _loadingDetail = false);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _createFormKey.currentState?.prefill(detail);
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingDetail = false);
    }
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
      context.pop();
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

  Widget _manualTab() {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (_loadingDetail) {
      return Scaffold(body: LoadingView(message: l10n.recipeListLoading));
    }

    return Scaffold(
      body: RecipeCreateForm(
        key: _createFormKey,
        initial: null, // loaded via _loadForEdit in edit mode
        onSave: _isEdit ? _onManualEdit : _onManualSave,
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
