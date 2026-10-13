import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/recipe_detail_controller.dart';
import '../data/recipes_repository.dart';
import '../models/recipe_models.dart';
import 'widgets/recipe_create_form.dart';
import 'widgets/recipe_form_kit.dart';
import 'widgets/recipe_gallery_manager.dart';
import 'widgets/recipe_ingredient_edit_dialog.dart';
import 'widgets/recipe_ingredient_row.dart';
import 'widgets/recipe_scrape_preview.dart';
import 'widgets/recipe_step_edit_dialog.dart';

/// Create a recipe (manually, from a URL or from JSON) or edit an existing
/// one. Leaving with unsaved changes asks for confirmation first.
class RecipeCreateScreen extends ConsumerStatefulWidget {
  const RecipeCreateScreen({
    super.key,
    this.recipeId,
    required this.showAppBar,
  });

  final String? recipeId;
  final bool showAppBar;

  @override
  ConsumerState<RecipeCreateScreen> createState() => _RecipeCreateScreenState();
}

class _RecipeCreateScreenState extends ConsumerState<RecipeCreateScreen>
    with SingleTickerProviderStateMixin {
  final _createFormKey = GlobalKey<RecipeCreateFormState>();
  final _urlFormKey = GlobalKey<FormState>();
  final _previewFormKey = GlobalKey<FormState>();
  final _urlCtrl = TextEditingController();
  final _jsonCtrl = TextEditingController();

  TabController? _tabController;
  int _selectedTabIndex = 0;
  int _previewRequestId = 0;

  bool _isManualSubmitting = false;
  bool _isPreviewLoading = false;
  bool _isUrlImporting = false;
  bool _isJsonImporting = false;
  bool _formDirty = false;
  RecipeScrapeResponse? _scrapeResult;
  String? _scrapeError;
  String? _jsonError;
  bool _jsonHadText = false;

  /// Step order shown while a reorder request is in flight, so the dragged
  /// step does not jump back until the server confirms.
  List<String>? _stepOrderOverride;
  List<String>? _ingredientOrderOverride;

  bool get _isEdit => widget.recipeId != null;

  bool get _busy => _isManualSubmitting || _isUrlImporting || _isJsonImporting;

  bool get _hasUnsavedChanges =>
      _formDirty || _scrapeResult != null || _jsonCtrl.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _configureTabController();
  }

  @override
  void didUpdateWidget(covariant RecipeCreateScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final wasEdit = oldWidget.recipeId != null;
    if (wasEdit != _isEdit) _configureTabController();
  }

  void _configureTabController() {
    _tabController?.removeListener(_handleTabChanged);
    _tabController?.dispose();
    _selectedTabIndex = 0;
    if (_isEdit) {
      _tabController = null;
      return;
    }
    _tabController = TabController(length: 3, vsync: this)
      ..addListener(_handleTabChanged);
  }

  void _handleTabChanged() {
    final controller = _tabController;
    if (controller == null || controller.index == _selectedTabIndex) return;
    FocusScope.of(context).unfocus();
    setState(() => _selectedTabIndex = controller.index);
  }

  @override
  void dispose() {
    _tabController?.removeListener(_handleTabChanged);
    _tabController?.dispose();
    _urlCtrl.dispose();
    _jsonCtrl.dispose();
    super.dispose();
  }

  // ─── Navigation ─────────────────────────────────────────────────────────────

  void _showSnackBar(String message, {bool error = false}) {
    if (!mounted) return;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: error ? colors.danger : null,
        ),
      );
  }

  /// Leaves the screen, also when it was opened directly from a deep link
  /// and there is nothing to pop back to.
  void _leave() {
    if (!mounted) return;
    final router = GoRouter.of(context);
    if (router.canPop()) {
      router.pop();
    } else {
      router.go(
        _isEdit
            ? Routes.recipesDetail_(id: widget.recipeId!)
            : Routes.recipesRoot_,
      );
    }
  }

  Future<void> _onClosePressed() async {
    if (_busy) return;
    if (_hasUnsavedChanges && !await confirmRecipeDiscard(context)) return;
    _leave();
  }

  Future<void> _onPopInvoked(bool didPop, Object? result) async {
    if (didPop || _busy) return;
    if (await confirmRecipeDiscard(context)) _leave();
  }

  /// A save that was queued in the offline outbox: there is no server result
  /// to show, so close the screen and say it will sync later.
  void _closeQueuedOffline() {
    _showSnackBar(AppLocalizations.of(context)!.savedOfflineWillSync);
    _leave();
  }

  void _openCreatedRecipe(String recipeId) {
    final router = GoRouter.of(context);
    if (router.canPop()) router.pop();
    router.push(Routes.recipesDetail_(id: recipeId));
  }

  // ─── Manual create / edit ───────────────────────────────────────────────────

  Future<void> _submitManual() async {
    final form = _createFormKey.currentState;
    if (form == null || _busy) return;
    if (_isEdit && !_formDirty) {
      // Nothing to save; don't send a full-replace PUT for no reason.
      _leave();
      return;
    }
    final submitted = await form.submit();
    if (!submitted && mounted) {
      _showSnackBar(AppLocalizations.of(context)!.recipeFormFixErrors);
    }
  }

  Future<void> _onManualSave(RecipeCreate create) async {
    if (_isManualSubmitting) return;
    setState(() => _isManualSubmitting = true);
    try {
      final recipe = await ref
          .read(recipesRepositoryProvider)
          .createRecipe(create);
      if (!mounted) return;
      setState(() {
        _isManualSubmitting = false;
        _formDirty = false;
      });
      _openCreatedRecipe(recipe.id);
    } on QueuedOfflineException {
      if (!mounted) return;
      setState(() {
        _isManualSubmitting = false;
        _formDirty = false;
      });
      _closeQueuedOffline();
    } catch (_) {
      if (!mounted) return;
      setState(() => _isManualSubmitting = false);
      _showSnackBar(
        AppLocalizations.of(context)!.recipeCreateSaveFailed,
        error: true,
      );
    }
  }

  Future<void> _onManualEdit(RecipeCreate create) async {
    if (_isManualSubmitting) return;
    // PUT /recipes/{id} replaces every field, so send the complete form.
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

    setState(() => _isManualSubmitting = true);
    try {
      await ref
          .read(recipesRepositoryProvider)
          .updateRecipe(widget.recipeId!, update);
      if (!mounted) return;
      setState(() {
        _isManualSubmitting = false;
        _formDirty = false;
      });
      ref
          .read(recipeDetailControllerProvider(widget.recipeId!).notifier)
          .refresh();
      _showSnackBar(AppLocalizations.of(context)!.recipeCreateEditSuccess);
      _leave();
    } on QueuedOfflineException {
      if (!mounted) return;
      setState(() {
        _isManualSubmitting = false;
        _formDirty = false;
      });
      _closeQueuedOffline();
    } catch (_) {
      if (!mounted) return;
      setState(() => _isManualSubmitting = false);
      _showSnackBar(
        AppLocalizations.of(context)!.recipeCreateSaveFailed,
        error: true,
      );
    }
  }

  void _onFormDirtyChanged(bool dirty) {
    if (dirty != _formDirty && mounted) setState(() => _formDirty = dirty);
  }

  // ─── Import from URL ────────────────────────────────────────────────────────

  /// Returns an absolute http(s) URL, adding `https://` when the user pasted
  /// a bare address such as `example.com/recipe`. Null when invalid.
  static String? _normalizeUrl(String raw) {
    var value = raw.trim();
    if (value.isEmpty) return null;
    if (!value.contains('://')) value = 'https://$value';
    final uri = Uri.tryParse(value);
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty ||
        !uri.host.contains('.')) {
      return null;
    }
    return uri.toString();
  }

  String? _validateRecipeUrl(String? value) {
    final l10n = AppLocalizations.of(context)!;
    if ((value?.trim() ?? '').isEmpty) return l10n.recipeCreateRequired;
    return _normalizeUrl(value!) == null
        ? l10n.recipeCreateImportUrlInvalid
        : null;
  }

  void _onUrlChanged(String _) {
    _previewRequestId++;
    if (_scrapeResult == null && _scrapeError == null && !_isPreviewLoading) {
      setState(() {}); // refresh the clear button
      return;
    }
    setState(() {
      _scrapeResult = null;
      _scrapeError = null;
      _isPreviewLoading = false;
    });
  }

  Future<void> _pasteUrl() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim() ?? '';
    if (text.isEmpty || !mounted) return;
    _urlCtrl.text = text;
    _onUrlChanged(text);
    _onPreview();
  }

  /// Maps scraped units onto the backend enum so what the preview shows is
  /// exactly what gets imported.
  static RecipeScrapeResponse _normalizeScrape(RecipeScrapeResponse result) {
    final ingredients = result.recipe.ingredients;
    if (ingredients == null) return result;
    return result.copyWith(
      recipe: result.recipe.copyWith(
        ingredients: [
          for (final ingredient in ingredients)
            ingredient.copyWith(
              unit: RecipesRepository.normalizeUnit(ingredient.unit),
              name: ingredient.name.trim(),
              quantity: ingredient.quantity < 0 ? 0 : ingredient.quantity,
            ),
        ],
      ),
    );
  }

  Future<void> _onPreview() async {
    if (_isPreviewLoading || !(_urlFormKey.currentState?.validate() ?? false)) {
      return;
    }
    FocusScope.of(context).unfocus();

    final requestId = ++_previewRequestId;
    final url = _normalizeUrl(_urlCtrl.text)!;
    setState(() {
      _isPreviewLoading = true;
      _scrapeResult = null;
      _scrapeError = null;
    });
    try {
      final result = await ref
          .read(recipesRepositoryProvider)
          .scrapeRecipe(url);
      if (!mounted || requestId != _previewRequestId) return;
      setState(() {
        _scrapeResult = _normalizeScrape(result);
        _isPreviewLoading = false;
      });
    } catch (_) {
      if (!mounted || requestId != _previewRequestId) return;
      setState(() {
        _scrapeError = AppLocalizations.of(context)!.recipeCreateScrapeFailed;
        _isPreviewLoading = false;
      });
    }
  }

  Future<void> _onImport() async {
    final scrape = _scrapeResult;
    if (scrape == null || _isUrlImporting) return;
    final l10n = AppLocalizations.of(context)!;
    if (!(_previewFormKey.currentState?.validate() ?? true)) {
      _showSnackBar(l10n.recipeFormFixErrors);
      return;
    }
    FocusScope.of(context).unfocus();

    final recipe = scrape.recipe;
    final request = RecipeImportRequest(
      sourceType: 'url',
      sourceUrl: _normalizeUrl(_urlCtrl.text) ?? recipe.sourceUrl,
      imageUrl: scrape.imageUrl.isEmpty ? null : scrape.imageUrl,
      recipe: RecipeCreate(
        name: recipe.name.trim(),
        description: recipe.description,
        servings: recipe.servings,
        prepTime: recipe.prepTime,
        cookTime: recipe.cookTime,
        instructions: recipe.instructions,
        notes: recipe.notes,
        cuisine: recipe.cuisine,
        calories: recipe.calories,
        nutrition: recipe.nutrition,
        categoryId: recipe.categoryId,
      ),
      ingredients: [
        for (final ingredient
            in recipe.ingredients ?? const <ScrapedIngredient>[])
          if (ingredient.name.trim().isNotEmpty)
            RecipeIngredientCreate(
              name: ingredient.name.trim(),
              quantity: ingredient.quantity,
              unit: RecipesRepository.normalizeUnit(ingredient.unit),
              optional: false,
            ),
      ],
      steps: [
        for (final step in recipe.steps ?? const <String>[])
          if (step.trim().isNotEmpty) step.trim(),
      ],
      tags: scrape.tags,
    );

    setState(() => _isUrlImporting = true);
    try {
      final created = await ref
          .read(recipesRepositoryProvider)
          .importRecipe(request);
      if (!mounted) return;
      setState(() {
        _isUrlImporting = false;
        _scrapeResult = null;
      });
      _openCreatedRecipe(created.id);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isUrlImporting = false);
      _showSnackBar(l10n.recipeCreateImportFailed, error: true);
    }
  }

  // ─── Import from JSON ───────────────────────────────────────────────────────

  Future<void> _onJsonImport() async {
    if (_isJsonImporting) return;
    final l10n = AppLocalizations.of(context)!;
    final raw = _jsonCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() => _jsonError = l10n.recipeCreateJsonEmpty);
      return;
    }

    final RecipeImportRequest request;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        setState(() => _jsonError = l10n.recipeCreateJsonInvalid);
        return;
      }
      // The backend defaults a missing sourceType to "json".
      decoded.putIfAbsent('sourceType', () => 'json');
      request = RecipeImportRequest.fromJson(decoded);
      if (request.recipe.name.trim().isEmpty) {
        setState(() => _jsonError = l10n.recipeCreateJsonInvalid);
        return;
      }
    } catch (_) {
      setState(() => _jsonError = l10n.recipeCreateJsonInvalid);
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() {
      _jsonError = null;
      _isJsonImporting = true;
    });
    try {
      final recipe = await ref
          .read(recipesRepositoryProvider)
          .importRecipe(request);
      if (!mounted) return;
      _jsonCtrl.clear();
      setState(() => _isJsonImporting = false);
      _openCreatedRecipe(recipe.id);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _jsonError = l10n.recipeCreateImportFailed;
        _isJsonImporting = false;
      });
    }
  }

  // ─── Edit mode: ingredients, steps, photos ──────────────────────────────────

  RecipeDetailState get _detailState =>
      ref.read(recipeDetailControllerProvider(widget.recipeId!));

  Future<void> _showAddIngredientDialog(
    RecipeDetailController controller,
  ) async {
    await showRecipeIngredientEditDialog(
      context,
      onCreate: (payload) async {
        await controller.addIngredient(payload);
        return _detailState.ingredientStatus == RecipeMutationStatus.success;
      },
    );
  }

  Future<void> _showEditIngredientDialog(
    RecipeDetailController controller,
    RecipeIngredientOut ingredient,
  ) async {
    await showRecipeIngredientEditDialog(
      context,
      initial: ingredient,
      onUpdate: (payload) async {
        await controller.updateIngredient(ingredient.id, payload);
        return _detailState.ingredientStatus == RecipeMutationStatus.success;
      },
    );
  }

  Future<bool> _confirmDelete({
    required String title,
    required String description,
    required String destructiveLabel,
  }) async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.delete_outline_rounded,
        title: title,
        description: description,
        destructiveLabel: destructiveLabel,
        keepLabel: AppLocalizations.of(context)!.recipeCreateKeep,
        onConfirm: () => Navigator.pop(sheetContext, true),
      ),
    );
    return confirmed == true;
  }

  Future<void> _deleteIngredient(
    RecipeDetailController controller,
    RecipeIngredientOut ingredient,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmDelete(
      title: l10n.recipeCreateDeleteIngredientTitle,
      description: l10n.recipeCreateDeleteIngredientBody,
      destructiveLabel: l10n.recipeCreateDeleteIngredientAction,
    );
    if (!confirmed || !mounted) return;
    await controller.deleteIngredient(ingredient.id);
    if (!mounted) return;
    if (_detailState.ingredientStatus == RecipeMutationStatus.failure) {
      _showSnackBar(l10n.recipeFormDeleteFailed, error: true);
    }
  }

  Future<void> _deleteStep(
    RecipeDetailController controller,
    RecipeStepOut step,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmDelete(
      title: l10n.recipeCreateDeleteStepTitle,
      description: l10n.recipeCreateDeleteStepBody,
      destructiveLabel: l10n.recipeCreateDeleteStepAction,
    );
    if (!confirmed || !mounted) return;
    await controller.deleteStep(step.id);
    if (!mounted) return;
    if (_detailState.stepStatus == RecipeMutationStatus.failure) {
      _showSnackBar(l10n.recipeFormDeleteFailed, error: true);
    }
  }

  Future<void> _reorderSteps(
    RecipeDetailController controller,
    List<RecipeStepOut> steps,
    int oldIndex,
    int newIndex,
  ) async {
    if (newIndex > oldIndex) newIndex--;
    if (newIndex == oldIndex) return;
    final ids = steps.map((step) => step.id).toList();
    ids.insert(newIndex, ids.removeAt(oldIndex));
    setState(() => _stepOrderOverride = ids);
    await controller.reorderSteps(ids);
    if (!mounted) return;
    final failed = _detailState.stepStatus == RecipeMutationStatus.failure;
    setState(() => _stepOrderOverride = null);
    if (failed) {
      _showSnackBar(
        AppLocalizations.of(context)!.recipeFormReorderFailed,
        error: true,
      );
    }
  }

  Future<void> _reorderIngredients(
    RecipeDetailController controller,
    List<RecipeIngredientOut> ingredients,
    int oldIndex,
    int newIndex,
  ) async {
    if (newIndex > oldIndex) newIndex--;
    if (newIndex == oldIndex) return;
    final ids = ingredients.map((ingredient) => ingredient.id).toList();
    ids.insert(newIndex, ids.removeAt(oldIndex));
    setState(() => _ingredientOrderOverride = ids);
    await controller.reorderIngredients(ids);
    if (!mounted) return;
    final failed =
        _detailState.ingredientStatus == RecipeMutationStatus.failure;
    setState(() => _ingredientOrderOverride = null);
    if (failed) {
      _showSnackBar(
        AppLocalizations.of(context)!.recipeFormReorderIngredientsFailed,
        error: true,
      );
    }
  }

  List<RecipeIngredientOut> _orderedIngredients(
    List<RecipeIngredientOut> ingredients,
  ) {
    final override = _ingredientOrderOverride;
    if (override == null || override.length != ingredients.length) {
      return ingredients;
    }
    final byId = {for (final i in ingredients) i.id: i};
    if (!override.every(byId.containsKey)) return ingredients;
    return [for (final id in override) byId[id]!];
  }

  List<RecipeStepOut> _orderedSteps(List<RecipeStepOut> steps) {
    final override = _stepOrderOverride;
    if (override == null || override.length != steps.length) return steps;
    final byId = {for (final step in steps) step.id: step};
    if (!override.every(byId.containsKey)) return steps;
    return [for (final id in override) byId[id]!];
  }

  Widget _ingredientsSection(
    RecipeOut detail,
    RecipeDetailController controller,
  ) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final ingredients = _orderedIngredients(detail.ingredients);

    return _ManagementSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            label: l10n.recipeIngredientsTitle,
            actionLabel: l10n.recipeDetailAdd,
            onAction: () => _showAddIngredientDialog(controller),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          if (ingredients.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              child: Text(
                l10n.recipeDetailIngredientsEmpty,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.inkMuted,
                ),
              ),
            )
          else
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: ingredients.length,
              buildDefaultDragHandles: false,
              onReorder: (oldIndex, newIndex) => _reorderIngredients(
                controller,
                ingredients,
                oldIndex,
                newIndex,
              ),
              itemBuilder: (context, index) {
                final ingredient = ingredients[index];
                return DecoratedBox(
                  key: ValueKey(ingredient.id),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    border: index == ingredients.length - 1
                        ? null
                        : Border(
                            bottom: BorderSide(color: colors.hairlineSoft),
                          ),
                  ),
                  child: Row(
                    children: [
                      ReorderableDragStartListener(
                        index: index,
                        child: Tooltip(
                          message: l10n.recipeCreateReorderIngredientTooltip,
                          child: const SizedBox(
                            width: 48,
                            height: 48,
                            child: Icon(Icons.drag_handle_rounded),
                          ),
                        ),
                      ),
                      Expanded(
                        child: RecipeIngredientRow(ingredient: ingredient),
                      ),
                      IconButton(
                        tooltip: l10n.recipeCreateEditIngredientTooltip,
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () =>
                            _showEditIngredientDialog(controller, ingredient),
                      ),
                      IconButton(
                        tooltip: l10n.recipeCreateDeleteIngredientTooltip,
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          color: colors.danger,
                        ),
                        onPressed: () =>
                            _deleteIngredient(controller, ingredient),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _stepsSection(RecipeOut detail, RecipeDetailController controller) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final steps = _orderedSteps(detail.steps);

    return _ManagementSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            label: l10n.recipeStepsTitle,
            actionLabel: l10n.recipeDetailAdd,
            onAction: () => showRecipeStepEditDialog(
              context: context,
              recipeId: widget.recipeId!,
              onCreate: (payload) async {
                await controller.createStep(payload);
                return _detailState.stepStatus == RecipeMutationStatus.success;
              },
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          if (steps.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              child: Text(
                l10n.recipeCreateStepsEmpty,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.inkMuted,
                ),
              ),
            )
          else
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: steps.length,
              buildDefaultDragHandles: false,
              onReorder: (oldIndex, newIndex) =>
                  _reorderSteps(controller, steps, oldIndex, newIndex),
              itemBuilder: (context, index) {
                final step = steps[index];
                return _ManagedStepTile(
                  key: ValueKey(step.id),
                  index: index,
                  step: step,
                  onEdit: () => showRecipeStepEditDialog(
                    context: context,
                    recipeId: widget.recipeId!,
                    initial: step,
                    onUpdate: (payload) async {
                      await controller.updateStep(step.id, payload);
                      return _detailState.stepStatus ==
                          RecipeMutationStatus.success;
                    },
                  ),
                  onDelete: () => _deleteStep(controller, step),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _gallerySection(RecipeOut detail) {
    final l10n = AppLocalizations.of(context)!;
    return _ManagementSection(
      showDivider: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(label: l10n.recipeGalleryTitle),
          const SizedBox(height: HoomiSpacing.sm),
          RecipeGalleryManager(
            recipeId: widget.recipeId!,
            photos: detail.photos,
          ),
        ],
      ),
    );
  }

  // ─── Bodies ─────────────────────────────────────────────────────────────────

  static const _pagePadding = EdgeInsetsDirectional.fromSTEB(
    HoomiSpacing.md,
    HoomiSpacing.lg,
    HoomiSpacing.md,
    HoomiSpacing.xl,
  );

  Widget _manualCreateTab() {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return _AdaptiveScrollFrame(
      maxWidth: 720,
      padding: _pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.recipeCreateSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          RecipeCreateForm(
            key: _createFormKey,
            onSave: _onManualSave,
            onDirtyChanged: _onFormDirtyChanged,
          ),
        ],
      ),
    );
  }

  Widget _editBody() {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(recipeDetailControllerProvider(widget.recipeId!));
    final controller = ref.read(
      recipeDetailControllerProvider(widget.recipeId!).notifier,
    );
    final detail = state.detail;

    if (detail == null) {
      if (state.status == RecipeDetailStatus.loading ||
          state.status == RecipeDetailStatus.initial) {
        return LoadingView(
          message: l10n.recipeDetailLoading,
          semanticsLabel: l10n.recipeDetailLoading,
        );
      }
      return ErrorView(
        message: l10n.recipeDetailError,
        retryLabel: l10n.recipeDetailRetry,
        onRetry: controller.retry,
      );
    }

    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final form = RecipeCreateForm(
      key: _createFormKey,
      initial: detail,
      onSave: _onManualEdit,
      onDirtyChanged: _onFormDirtyChanged,
    );
    final management = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RecipeFormMessage(
          icon: Icons.bolt_rounded,
          message: l10n.recipeFormManageInstantSave,
          color: colors.info,
        ),
        const SizedBox(height: HoomiSpacing.lg),
        _ingredientsSection(detail, controller),
        const SizedBox(height: HoomiSpacing.lg),
        _stepsSection(detail, controller),
        const SizedBox(height: HoomiSpacing.lg),
        _gallerySection(detail),
      ],
    );

    return _AdaptiveScrollFrame(
      maxWidth: 1120,
      padding: _pagePadding,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 900) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                form,
                const SizedBox(height: HoomiSpacing.lg),
                management,
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 5, child: form),
              const SizedBox(width: HoomiSpacing.xl),
              Expanded(flex: 4, child: management),
            ],
          );
        },
      ),
    );
  }

  Widget _urlTab() {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final compact = MediaQuery.sizeOf(context).width < 600;

    final previewButton = FilledButton.tonalIcon(
      icon: _isPreviewLoading
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.search_rounded),
      onPressed: _isPreviewLoading || _isUrlImporting ? null : _onPreview,
      label: Text(
        _isPreviewLoading
            ? l10n.recipeCreatePreviewing
            : l10n.recipeCreateImportPreview,
      ),
    );

    return _AdaptiveScrollFrame(
      maxWidth: 840,
      padding: _pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionIntro(
            title: l10n.recipeCreateUrlSectionTitle,
            body: l10n.recipeCreateUrlSectionBody,
          ),
          const SizedBox(height: HoomiSpacing.lg),
          Form(
            key: _urlFormKey,
            child: TextFormField(
              controller: _urlCtrl,
              enabled: !_isUrlImporting,
              decoration: InputDecoration(
                labelText: l10n.recipeCreateImportUrl,
                hintText: l10n.recipeCreateImportUrlHint,
                prefixIcon: const Icon(Icons.link_rounded),
                suffixIcon: _urlCtrl.text.isEmpty
                    ? IconButton(
                        tooltip: l10n.recipeScrapePaste,
                        icon: const Icon(Icons.content_paste_rounded),
                        onPressed: _pasteUrl,
                      )
                    : IconButton(
                        tooltip: l10n.recipeLinksClearSearch,
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _urlCtrl.clear();
                          _onUrlChanged('');
                        },
                      ),
              ),
              validator: _validateRecipeUrl,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.go,
              autocorrect: false,
              enableSuggestions: false,
              onChanged: _onUrlChanged,
              onFieldSubmitted: (_) => _onPreview(),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (compact)
            previewButton
          else
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: previewButton,
            ),
          if (_scrapeError != null) ...[
            const SizedBox(height: HoomiSpacing.md),
            RecipeFormMessage(
              icon: Icons.error_outline_rounded,
              message: _scrapeError!,
              color: theme.extension<HoomiColors>()!.danger,
              action: TextButton(
                onPressed: _isPreviewLoading ? null : _onPreview,
                child: Text(l10n.recipeDetailRetry),
              ),
            ),
          ],
          if (_scrapeResult != null) ...[
            const SizedBox(height: HoomiSpacing.xl),
            Form(
              key: _previewFormKey,
              child: RecipeScrapePreview(
                scrapeResult: _scrapeResult!,
                onChanged: (value) => _scrapeResult = value,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _jsonTab() {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return _AdaptiveScrollFrame(
      maxWidth: 840,
      padding: _pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionIntro(
            title: l10n.recipeCreateJsonSectionTitle,
            body: l10n.recipeCreateJsonSectionBody,
          ),
          const SizedBox(height: HoomiSpacing.lg),
          TextField(
            controller: _jsonCtrl,
            enabled: !_isJsonImporting,
            minLines: 10,
            maxLines: 20,
            keyboardType: TextInputType.multiline,
            textAlignVertical: TextAlignVertical.top,
            textDirection: TextDirection.ltr,
            style: theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
            decoration: InputDecoration(
              labelText: l10n.recipeCreateJsonLabel,
              hintText: l10n.recipeCreateImportJsonHint,
              alignLabelWithHint: true,
              errorText: _jsonError,
              errorMaxLines: 3,
              border: const OutlineInputBorder(),
            ),
            autocorrect: false,
            enableSuggestions: false,
            onChanged: (value) {
              // Rebuild only when the error clears or the text becomes
              // (non-)empty, which flips the unsaved-changes guard.
              final hasText = value.trim().isNotEmpty;
              if (_jsonError != null || hasText != _jsonHadText) {
                setState(() {
                  _jsonError = null;
                  _jsonHadText = hasText;
                });
              }
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton.icon(
            icon: _isJsonImporting
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.upload_rounded),
            onPressed: _isJsonImporting ? null : _onJsonImport,
            label: Text(
              _isJsonImporting
                  ? l10n.recipeCreateImporting
                  : l10n.recipeCreateImportJsonAction,
            ),
          ),
        ],
      ),
    );
  }

  TabBar _buildTabBar() {
    final l10n = AppLocalizations.of(context)!;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return TabBar(
      controller: _tabController,
      isScrollable: textScale > 1.3,
      tabAlignment: textScale > 1.3 ? TabAlignment.start : null,
      tabs: [
        Tab(
          icon: const Icon(Icons.edit_note_rounded),
          text: l10n.recipeCreateTabManual,
        ),
        Tab(
          icon: const Icon(Icons.link_rounded),
          text: l10n.recipeCreateTabImportUrl,
        ),
        Tab(
          icon: const Icon(Icons.data_object_rounded),
          text: l10n.recipeCreateTabImportJson,
        ),
      ],
    );
  }

  /// The sticky primary action for the visible tab, or null when the tab
  /// has its own inline action.
  Widget? _buildBottomAction() {
    final l10n = AppLocalizations.of(context)!;
    final Widget button;
    if (_isEdit || _selectedTabIndex == 0) {
      if (_isEdit &&
          ref.watch(recipeDetailControllerProvider(widget.recipeId!)).detail ==
              null) {
        return null;
      }
      button = FilledButton.icon(
        icon: _isManualSubmitting
            ? SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  semanticsLabel: l10n.recipeCreateSaving,
                ),
              )
            : const Icon(Icons.check_rounded),
        onPressed: _isManualSubmitting ? null : _submitManual,
        label: Text(
          _isManualSubmitting
              ? l10n.recipeCreateSaving
              : (_isEdit ? l10n.recipeFormSaveChanges : l10n.recipeCreateSave),
        ),
      );
    } else if (_selectedTabIndex == 1 && _scrapeResult != null) {
      button = FilledButton.icon(
        icon: _isUrlImporting
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.download_rounded),
        onPressed: _isUrlImporting ? null : _onImport,
        label: Text(
          _isUrlImporting
              ? l10n.recipeCreateImporting
              : l10n.recipeCreateImportRecipe,
        ),
      );
    } else {
      return null;
    }
    return _StickyActionBar(child: button);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = _isEdit ? l10n.recipeEditTitle : l10n.recipeCreateTitle;

    final Widget body;
    if (_isEdit) {
      body = _editBody();
    } else {
      final tabs = TabBarView(
        controller: _tabController,
        children: [
          _KeepAliveTab(child: _manualCreateTab()),
          _KeepAliveTab(child: _urlTab()),
          _KeepAliveTab(child: _jsonTab()),
        ],
      );
      body = widget.showAppBar
          ? tabs
          : Column(
              children: [
                _buildTabBar(),
                Expanded(child: tabs),
              ],
            );
    }

    return PopScope(
      canPop: !_busy && !_hasUnsavedChanges,
      onPopInvokedWithResult: _onPopInvoked,
      child: Scaffold(
        appBar: widget.showAppBar
            ? AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.close_rounded),
                  tooltip: l10n.recipeCreateCancel,
                  onPressed: _busy ? null : _onClosePressed,
                ),
                title: Text(title),
                bottom: _isEdit ? null : _buildTabBar(),
              )
            : null,
        body: SafeArea(top: !widget.showAppBar, bottom: false, child: body),
        bottomNavigationBar: _buildBottomAction(),
      ),
    );
  }
}

class _StickyActionBar extends StatelessWidget {
  const _StickyActionBar({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.hairlineSoft)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 600) {
                return SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: child,
                );
              }
              return Align(
                alignment: AlignmentDirectional.centerEnd,
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 240,
                    minHeight: 48,
                  ),
                  child: child,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ManagedStepTile extends StatelessWidget {
  const _ManagedStepTile({
    super.key,
    required this.index,
    required this.step,
    required this.onEdit,
    required this.onDelete,
  });

  final int index;
  final RecipeStepOut step;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final subSteps = step.subSteps.where((s) => s.text.trim().isNotEmpty);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(bottom: BorderSide(color: colors.hairlineSoft)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReorderableDragStartListener(
            index: index,
            child: Semantics(
              label: l10n.recipeCreateReorderStepTooltip,
              child: Tooltip(
                message: l10n.recipeCreateReorderStepTooltip,
                child: const SizedBox(
                  width: 48,
                  height: 48,
                  child: Icon(Icons.drag_handle_rounded),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title.trim().isNotEmpty
                        ? '${index + 1}. ${step.title.trim()}'
                        : '${index + 1}.',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (step.body.trim().isNotEmpty)
                    Text(
                      step.body.trim(),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                  for (final subStep in subSteps)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: HoomiSpacing.sm,
                        top: HoomiSpacing.xs,
                      ),
                      child: Text(
                        '• ${subStep.text.trim()}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    ),
                  if (step.durationMinutes > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                      child: Text(
                        l10n.recipeMinutesShort(step.durationMinutes),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.recipeCreateEditStepTooltip,
            icon: const Icon(Icons.edit_outlined),
            onPressed: onEdit,
          ),
          IconButton(
            tooltip: l10n.recipeCreateDeleteStepTooltip,
            icon: Icon(Icons.delete_outline_rounded, color: colors.danger),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _KeepAliveTab extends StatefulWidget {
  const _KeepAliveTab({required this.child});

  final Widget child;

  @override
  State<_KeepAliveTab> createState() => _KeepAliveTabState();
}

/// Keeps a tab's state (typed form values, preview edits) alive while the
/// user looks at another tab.
class _KeepAliveTabState extends State<_KeepAliveTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}

class _SectionIntro extends StatelessWidget {
  const _SectionIntro({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Text(
          body,
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
        ),
      ],
    );
  }
}

class _ManagementSection extends StatelessWidget {
  const _ManagementSection({required this.child, this.showDivider = true});

  final Widget child;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: colors.hairlineSoft))
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
        child: child,
      ),
    );
  }
}

class _AdaptiveScrollFrame extends StatelessWidget {
  const _AdaptiveScrollFrame({
    required this.child,
    required this.maxWidth,
    required this.padding,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: padding,
      child: _AdaptivePageFrame(maxWidth: maxWidth, child: child),
    );
  }
}

/// Centers content at [maxWidth] and keeps it out from under a vertical
/// fold/hinge on foldables.
class _AdaptivePageFrame extends StatelessWidget {
  const _AdaptivePageFrame({required this.child, required this.maxWidth});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : MediaQuery.sizeOf(context).height;
        final obstructionInsets = _largestUnobstructedPaneInsets(
          context,
          constraints.maxWidth,
          availableHeight,
        );
        return Padding(
          padding: obstructionInsets,
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
        );
      },
    );
  }

  EdgeInsets _largestUnobstructedPaneInsets(
    BuildContext context,
    double width,
    double height,
  ) {
    if (!width.isFinite || !height.isFinite) return EdgeInsets.zero;
    final features = MediaQuery.of(context).displayFeatures;
    for (final feature in features) {
      final bounds = feature.bounds;
      final isVerticalObstruction =
          bounds.width > 0 && bounds.height >= height * 0.5;
      if (!isVerticalObstruction || bounds.left <= 0 || bounds.right >= width) {
        continue;
      }
      final leadingWidth = bounds.left;
      final trailingWidth = width - bounds.right;
      return leadingWidth >= trailingWidth
          ? EdgeInsets.only(right: width - bounds.left)
          : EdgeInsets.only(left: bounds.right);
    }
    return EdgeInsets.zero;
  }
}
