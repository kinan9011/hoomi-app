import 'dart:convert';

import 'package:flutter/material.dart';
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
import 'widgets/recipe_gallery_manager.dart';
import 'widgets/recipe_ingredient_edit_dialog.dart';
import 'widgets/recipe_ingredient_row.dart';
import 'widgets/recipe_scrape_preview.dart';
import 'widgets/recipe_step_edit_dialog.dart';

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
  late final TextEditingController _urlCtrl;
  late final TextEditingController _jsonCtrl;

  TabController? _tabController;
  int _selectedTabIndex = 0;
  int _previewRequestId = 0;

  bool _isManualSubmitting = false;
  bool _isPreviewLoading = false;
  bool _isUrlImporting = false;
  bool _isJsonImporting = false;
  RecipeScrapeResponse? _scrapeResult;
  String? _scrapeError;
  String? _jsonError;

  bool get _isEdit => widget.recipeId != null;

  @override
  void initState() {
    super.initState();
    _urlCtrl = TextEditingController();
    _jsonCtrl = TextEditingController();
    _configureTabController();
  }

  @override
  void didUpdateWidget(covariant RecipeCreateScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final wasEdit = oldWidget.recipeId != null;
    if (wasEdit != _isEdit) {
      _configureTabController();
    }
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

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(message), backgroundColor: colors.danger),
      );
  }

  /// A save that was queued in the offline outbox: there is no server result
  /// to show, so close the screen and say it will sync later.
  void _closeQueuedOffline() {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.savedOfflineWillSync),
        ),
      );
    context.pop();
  }

  void _openCreatedRecipe(String recipeId) {
    final router = GoRouter.of(context);
    context.pop();
    router.push(Routes.recipesDetail_(id: recipeId));
  }

  Future<void> _onManualSave(RecipeCreate create) async {
    if (_isManualSubmitting) return;
    setState(() => _isManualSubmitting = true);
    try {
      final recipe = await ref
          .read(recipesRepositoryProvider)
          .createRecipe(create);
      if (!mounted) return;
      setState(() => _isManualSubmitting = false);
      _openCreatedRecipe(recipe.id);
    } on QueuedOfflineException {
      if (!mounted) return;
      setState(() => _isManualSubmitting = false);
      _closeQueuedOffline();
    } catch (_) {
      if (!mounted) return;
      setState(() => _isManualSubmitting = false);
      _showErrorSnackBar(AppLocalizations.of(context)!.recipeCreateSaveFailed);
    }
  }

  Future<void> _onManualEdit(RecipeCreate create) async {
    if (_isManualSubmitting) return;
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
      setState(() => _isManualSubmitting = false);
      ref
          .read(recipeDetailControllerProvider(widget.recipeId!).notifier)
          .refresh();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context)!.recipeCreateEditSuccess,
            ),
          ),
        );
      context.pop();
    } on QueuedOfflineException {
      if (!mounted) return;
      setState(() => _isManualSubmitting = false);
      _closeQueuedOffline();
    } catch (_) {
      if (!mounted) return;
      setState(() => _isManualSubmitting = false);
      _showErrorSnackBar(AppLocalizations.of(context)!.recipeCreateSaveFailed);
    }
  }

  String? _validateRecipeUrl(String? value) {
    final l10n = AppLocalizations.of(context)!;
    final raw = value?.trim() ?? '';
    if (raw.isEmpty) return l10n.recipeCreateRequired;
    final uri = Uri.tryParse(raw);
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty) {
      return l10n.recipeCreateImportUrlInvalid;
    }
    return null;
  }

  void _onUrlChanged(String _) {
    _previewRequestId++;
    if (_scrapeResult == null && _scrapeError == null && !_isPreviewLoading) {
      return;
    }
    setState(() {
      _scrapeResult = null;
      _scrapeError = null;
      _isPreviewLoading = false;
    });
  }

  Future<void> _onPreview() async {
    if (_isPreviewLoading || !(_urlFormKey.currentState?.validate() ?? false)) {
      return;
    }

    final requestId = ++_previewRequestId;
    final url = _urlCtrl.text.trim();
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
        _scrapeResult = result;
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

    setState(() => _isUrlImporting = true);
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
        nutrition: scrape.recipe.nutrition,
        categoryId: scrape.recipe.categoryId,
      ),
      ingredients: scrape.recipe.ingredients
          ?.map(
            (ingredient) => RecipeIngredientCreate(
              name: ingredient.name,
              quantity: ingredient.quantity,
              unit: ingredient.unit,
              optional: false,
            ),
          )
          .toList(growable: false),
      steps: scrape.recipe.steps,
      tags: scrape.tags,
    );

    try {
      final recipe = await ref
          .read(recipesRepositoryProvider)
          .importRecipe(request);
      if (!mounted) return;
      setState(() => _isUrlImporting = false);
      _openCreatedRecipe(recipe.id);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isUrlImporting = false);
      _showErrorSnackBar(
        AppLocalizations.of(context)!.recipeCreateImportFailed,
      );
    }
  }

  Future<void> _onJsonImport() async {
    if (_isJsonImporting) return;
    final l10n = AppLocalizations.of(context)!;
    final raw = _jsonCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() => _jsonError = l10n.recipeCreateJsonEmpty);
      return;
    }

    late final RecipeImportRequest request;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        setState(() => _jsonError = l10n.recipeCreateJsonInvalid);
        return;
      }
      request = RecipeImportRequest.fromJson(decoded);
    } on FormatException {
      setState(() => _jsonError = l10n.recipeCreateJsonInvalid);
      return;
    } catch (_) {
      setState(() => _jsonError = l10n.recipeCreateJsonInvalid);
      return;
    }

    setState(() {
      _jsonError = null;
      _isJsonImporting = true;
    });
    try {
      final recipe = await ref
          .read(recipesRepositoryProvider)
          .importRecipe(request);
      if (!mounted) return;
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

  Future<void> _showAddIngredientDialog(
    RecipeDetailController controller,
  ) async {
    await showRecipeIngredientEditDialog(
      context,
      onCreate: (payload) async {
        await controller.addIngredient(payload);
        return ref
                .read(recipeDetailControllerProvider(widget.recipeId!))
                .ingredientStatus ==
            RecipeMutationStatus.success;
      },
    );
  }

  Future<void> _showEditIngredientDialog(
    RecipeDetailController controller,
    RecipeIngredientOut ingredient,
  ) async {
    final result = await showRecipeIngredientEditDialog(
      context,
      initial: ingredient,
    );
    if (!mounted) return;
    if (result is RecipeIngredientUpdate) {
      await controller.updateIngredient(ingredient.id, result);
    }
  }

  Future<bool> _confirmDelete({
    required IconData icon,
    required String title,
    required String description,
    required String destructiveLabel,
  }) async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: icon,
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
      icon: Icons.delete_outline_rounded,
      title: l10n.recipeCreateDeleteIngredientTitle,
      description: l10n.recipeCreateDeleteIngredientBody,
      destructiveLabel: l10n.recipeCreateDeleteIngredientAction,
    );
    if (!confirmed || !mounted) return;
    await controller.deleteIngredient(ingredient.id);
  }

  Future<void> _deleteStep(
    RecipeDetailController controller,
    RecipeStepOut step,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmDelete(
      icon: Icons.delete_outline_rounded,
      title: l10n.recipeCreateDeleteStepTitle,
      description: l10n.recipeCreateDeleteStepBody,
      destructiveLabel: l10n.recipeCreateDeleteStepAction,
    );
    if (!confirmed || !mounted) return;
    await controller.deleteStep(step.id);
  }

  Widget _ingredientsSection(
    RecipeOut detail,
    RecipeDetailController controller,
  ) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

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
          if (detail.ingredients.isEmpty)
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
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: detail.ingredients.length,
              separatorBuilder: (_, __) =>
                  Divider(color: colors.hairlineSoft, height: 1),
              itemBuilder: (context, index) {
                final ingredient = detail.ingredients[index];
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: RecipeIngredientRow(ingredient: ingredient),
                    ),
                    Tooltip(
                      message: l10n.recipeCreateEditIngredientTooltip,
                      child: IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () =>
                            _showEditIngredientDialog(controller, ingredient),
                      ),
                    ),
                    Tooltip(
                      message: l10n.recipeCreateDeleteIngredientTooltip,
                      child: IconButton(
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          color: colors.danger,
                        ),
                        onPressed: () =>
                            _deleteIngredient(controller, ingredient),
                      ),
                    ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  Future<bool> _createStep(
    RecipeDetailController controller,
    RecipeStepCreate payload,
  ) async {
    await controller.createStep(payload);
    return ref
            .read(recipeDetailControllerProvider(widget.recipeId!))
            .stepStatus ==
        RecipeMutationStatus.success;
  }

  Widget _stepsSection(RecipeOut detail, RecipeDetailController controller) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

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
              onCreate: (payload) => _createStep(controller, payload),
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          if (detail.steps.isEmpty)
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
              itemCount: detail.steps.length,
              buildDefaultDragHandles: false,
              onReorder: (oldIndex, newIndex) {
                if (newIndex > oldIndex) newIndex--;
                final ids = detail.steps.map((step) => step.id).toList();
                final movedId = ids.removeAt(oldIndex);
                ids.insert(newIndex, movedId);
                controller.reorderSteps(ids);
              },
              itemBuilder: (context, index) {
                final step = detail.steps[index];
                return DecoratedBox(
                  key: ValueKey(step.id),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: colors.hairlineSoft),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        label: l10n.recipeCreateReorderStepTooltip,
                        button: true,
                        child: ReorderableDragStartListener(
                          index: index,
                          child: const SizedBox(
                            width: 48,
                            height: 48,
                            child: Icon(Icons.drag_handle_rounded),
                          ),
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
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              if (step.body.isNotEmpty)
                                Text(
                                  step.body,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              if (step.durationMinutes > 0)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: HoomiSpacing.xs,
                                  ),
                                  child: Text(
                                    l10n.recipeMinutesShort(
                                      step.durationMinutes,
                                    ),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colors.inkSoft,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      Tooltip(
                        message: l10n.recipeCreateEditStepTooltip,
                        child: IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => showRecipeStepEditDialog(
                            context: context,
                            recipeId: widget.recipeId!,
                            initial: step,
                            onUpdate: (payload) async {
                              await controller.updateStep(step.id, payload);
                              return ref
                                      .read(
                                        recipeDetailControllerProvider(
                                          widget.recipeId!,
                                        ),
                                      )
                                      .stepStatus ==
                                  RecipeMutationStatus.success;
                            },
                          ),
                        ),
                      ),
                      Tooltip(
                        message: l10n.recipeCreateDeleteStepTooltip,
                        child: IconButton(
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: colors.danger,
                          ),
                          onPressed: () => _deleteStep(controller, step),
                        ),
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

  Widget _gallerySection(RecipeOut detail) {
    final l10n = AppLocalizations.of(context)!;
    return _ManagementSection(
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

  Widget _manualTab() {
    final l10n = AppLocalizations.of(context)!;

    if (!_isEdit) {
      return _AdaptiveScrollFrame(
        maxWidth: 840,
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.lg,
          HoomiSpacing.md,
          HoomiSpacing.xl,
        ),
        child: RecipeCreateForm(key: _createFormKey, onSave: _onManualSave),
      );
    }

    final state = ref.watch(recipeDetailControllerProvider(widget.recipeId!));
    final controller = ref.read(
      recipeDetailControllerProvider(widget.recipeId!).notifier,
    );

    if (state.status == RecipeDetailStatus.loading && state.detail == null) {
      return LoadingView(
        message: l10n.recipeDetailLoading,
        semanticsLabel: l10n.recipeDetailLoading,
      );
    }

    if (state.status == RecipeDetailStatus.failure && state.detail == null) {
      return ErrorView(
        message: l10n.recipeDetailError,
        retryLabel: l10n.recipeDetailRetry,
        onRetry: controller.retry,
      );
    }

    final detail = state.detail;
    if (detail == null) {
      return ErrorView(
        message: l10n.recipeDetailError,
        retryLabel: l10n.recipeDetailRetry,
        onRetry: controller.retry,
      );
    }

    return _AdaptiveScrollFrame(
      maxWidth: 1120,
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.xl,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final expanded = constraints.maxWidth >= 840;
          final form = RecipeCreateForm(
            key: _createFormKey,
            initial: detail,
            onSave: _onManualEdit,
          );
          final management = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ingredientsSection(detail, controller),
              const SizedBox(height: HoomiSpacing.lg),
              _stepsSection(detail, controller),
              const SizedBox(height: HoomiSpacing.lg),
              _gallerySection(detail),
            ],
          );

          if (!expanded) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                form,
                const SizedBox(height: HoomiSpacing.xl),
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
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return _AdaptiveScrollFrame(
      maxWidth: 1080,
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.xl,
      ),
      child: Form(
        key: _urlFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionIntro(
              title: l10n.recipeCreateUrlSectionTitle,
              body: l10n.recipeCreateUrlSectionBody,
            ),
            const SizedBox(height: HoomiSpacing.lg),
            TextFormField(
              controller: _urlCtrl,
              decoration: InputDecoration(
                labelText: l10n.recipeCreateImportUrl,
                hintText: l10n.recipeCreateImportUrlHint,
                prefixIcon: const Icon(Icons.link_outlined),
                filled: true,
                fillColor: colors.surfaceAlt,
              ),
              validator: _validateRecipeUrl,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              autocorrect: false,
              onChanged: _onUrlChanged,
              onFieldSubmitted: (_) => _onPreview(),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FilledButton.icon(
                icon: _isPreviewLoading
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.search_rounded),
                onPressed: _isPreviewLoading ? null : _onPreview,
                label: Text(l10n.recipeCreateImportPreview),
              ),
            ),
            if (_scrapeError != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              _InlineError(
                message: _scrapeError!,
                retryLabel: l10n.recipeDetailRetry,
                onRetry: _isPreviewLoading ? null : _onPreview,
              ),
            ],
            if (_scrapeResult != null) ...[
              const SizedBox(height: HoomiSpacing.xl),
              RecipeScrapePreview(
                scrapeResult: _scrapeResult!,
                onChanged: (value) => _scrapeResult = value,
              ),
              const SizedBox(height: HoomiSpacing.md),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: _isUrlImporting
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.download_outlined),
                  onPressed: _isUrlImporting ? null : _onImport,
                  label: Text(
                    _isUrlImporting
                        ? l10n.recipeCreateImporting
                        : l10n.recipeCreateImportRecipe,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _jsonTab() {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return _AdaptiveScrollFrame(
      maxWidth: 840,
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionIntro(
            title: l10n.recipeCreateJsonSectionTitle,
            body: l10n.recipeCreateJsonSectionBody,
          ),
          const SizedBox(height: HoomiSpacing.lg),
          TextField(
            controller: _jsonCtrl,
            minLines: 12,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            textAlignVertical: TextAlignVertical.top,
            style: theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
            decoration: InputDecoration(
              labelText: l10n.recipeCreateJsonLabel,
              hintText: l10n.recipeCreateImportJsonHint,
              alignLabelWithHint: true,
              errorText: _jsonError,
              filled: true,
              fillColor: colors.surfaceAlt,
            ),
            autocorrect: false,
            enableSuggestions: false,
            onChanged: (_) {
              if (_jsonError != null) setState(() => _jsonError = null);
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              icon: _isJsonImporting
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.upload_outlined),
              onPressed: _isJsonImporting ? null : _onJsonImport,
              label: Text(
                _isJsonImporting
                    ? l10n.recipeCreateImporting
                    : l10n.recipeCreateImportJsonAction,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInlineHeader() {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final title = _isEdit ? l10n.recipeEditTitle : l10n.recipeCreateTitle;
    final subtitle = _isEdit
        ? l10n.recipeCreateEditSubtitle
        : l10n.recipeCreateSubtitle;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.extension<HoomiColors>()!.inkSoft,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          IconButton.filledTonal(
            icon: const Icon(Icons.close_rounded),
            tooltip: l10n.recipeCreateCancel,
            onPressed:
                _isManualSubmitting || _isUrlImporting || _isJsonImporting
                ? null
                : () => context.pop(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    final controller = _tabController!;
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final textScale = MediaQuery.textScalerOf(context).scale(1);
          final scrollable = constraints.maxWidth < 600 || textScale > 1.2;
          return TabBar(
            controller: controller,
            isScrollable: scrollable,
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
        },
      ),
    );
  }

  Widget? _buildBottomAction() {
    if (!_isEdit && _selectedTabIndex != 0) return null;
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.hairlineSoft)),
      ),
      child: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final button = FilledButton.icon(
              icon: _isManualSubmitting
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check_rounded),
              onPressed: _isManualSubmitting
                  ? null
                  : () => _createFormKey.currentState?.submit(),
              label: Text(l10n.recipeCreateSave),
            );

            return Center(
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    HoomiSpacing.md,
                    HoomiSpacing.sm,
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                  ),
                  child: constraints.maxWidth < 600
                      ? SizedBox(width: double.infinity, child: button)
                      : Align(
                          heightFactor: 1,
                          alignment: AlignmentDirectional.centerEnd,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minWidth: 240),
                            child: button,
                          ),
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final body = _isEdit
        ? _manualTab()
        : TabBarView(
            controller: _tabController,
            children: [_manualTab(), _urlTab(), _jsonTab()],
          );

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildInlineHeader(),
            if (!_isEdit) _buildTabs(),
            Expanded(child: body),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAction(),
    );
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
        Text(
          title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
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

class _InlineError extends StatelessWidget {
  const _InlineError({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline_rounded, color: colors.danger),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.danger),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          TextButton(onPressed: onRetry, child: Text(retryLabel)),
        ],
      ),
    );
  }
}

class _ManagementSection extends StatelessWidget {
  const _ManagementSection({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.hairlineSoft)),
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
