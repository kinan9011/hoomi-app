import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/quill_delta_codec.dart';
import '../../../core/widgets/quill_editor.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/recipe_detail_controller.dart';
import '../data/recipe_list_controller.dart';
import '../models/recipe_models.dart';
import 'widgets/recipe_add_to_list_sheet.dart';
import 'widgets/recipe_cook_session.dart';
import 'widgets/recipe_detail_add_to_plan_sheet.dart';
import 'widgets/recipe_detail_header.dart';
import 'widgets/recipe_detail_sections.dart';
import 'widgets/recipe_gallery_manager.dart';
import 'widgets/recipe_ingredient_edit_dialog.dart';
import 'widgets/recipe_ingredient_row.dart';
import 'widgets/recipe_link_picker_sheet.dart';
import 'widgets/recipe_step_edit_dialog.dart';
import 'widgets/recipe_step_row.dart';

/// Recipe detail: header, actions (shopping list, meal plan, cooking mode),
/// scalable ingredients, steps with check-off and timers, notes, nutrition,
/// gallery and related recipes.
///
/// Draws its own AppBar (the route's shell chrome flags are off), including
/// in the loading, error and not-found states.
class RecipeDetailScreen extends ConsumerStatefulWidget {
  const RecipeDetailScreen({
    super.key,
    required this.recipeId,
    required this.showAppBar,
  });

  final String recipeId;
  final bool showAppBar;

  @override
  ConsumerState<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

enum _RecipeMenuAction { tickOff, share, duplicate, delete }

enum _RowAction { edit, delete }

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen> {
  /// Body width from which ingredients and steps sit side by side.
  static const double _twoColumnWidth = 640;

  /// Scroll offset after which the AppBar shows the recipe name.
  static const double _titleRevealOffset = 160;

  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<bool> _showAppBarTitle = ValueNotifier<bool>(false);
  final RecipeCookSession _cook = RecipeCookSession();
  bool _wakelockOn = false;

  bool _editingNotes = false;
  bool _savingNotes = false;
  List<dynamic> _notesDraft = const [];

  /// Servings the ingredient list is scaled to; null means the recipe's own.
  int? _servings;

  /// Set once the recipe was deleted and the screen is navigating away.
  bool _leaving = false;

  AutoDisposeStateNotifierProvider<RecipeDetailController, RecipeDetailState>
  get _provider => recipeDetailControllerProvider(widget.recipeId);

  RecipeDetailController get _controller => ref.read(_provider.notifier);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _cook
      ..addListener(_syncWakelock)
      ..onTimerFinished = _onTimerFinished;
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _showAppBarTitle.dispose();
    _cook
      ..removeListener(_syncWakelock)
      ..dispose();
    if (_wakelockOn) RecipeWakelock.release();
    super.dispose();
  }

  // ─── Cooking mode ──────────────────────────────────────────────────────────

  void _syncWakelock() {
    if (_cook.active == _wakelockOn) return;
    _wakelockOn = _cook.active;
    _wakelockOn ? RecipeWakelock.acquire() : RecipeWakelock.release();
  }

  void _onTimerFinished(String stepId) {
    if (!mounted) return;
    final steps = ref.read(_provider).detail?.steps ?? const <RecipeStepOut>[];
    final step = steps.where((s) => s.id == stepId).firstOrNull;
    if (step == null) return;
    HapticFeedback.heavyImpact();
    SystemSound.play(SystemSoundType.alert);
    final l10n = AppLocalizations.of(context)!;
    _showSnack(l10n.recipeDetailTimerDone(step.position));
    _cook.toggleStep(stepId);
  }

  void _onScroll() {
    final show =
        _scrollController.hasClients &&
        _scrollController.offset > _titleRevealOffset;
    if (_showAppBarTitle.value != show) _showAppBarTitle.value = show;
  }

  // ─── Feedback helpers ──────────────────────────────────────────────────────

  void _showSnack(String message, {ScaffoldMessengerState? messenger}) {
    final target = messenger ?? ScaffoldMessenger.maybeOf(context);
    target
      ?..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Runs a controller mutation and reports a failure. The controller records
  /// failures in a status field instead of throwing.
  Future<bool> _mutate(
    Future<void> Function() action,
    RecipeMutationStatus Function(RecipeDetailState state) status,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    await action();
    if (!mounted) return false;
    final ok = status(ref.read(_provider)) != RecipeMutationStatus.failure;
    if (!ok) _showSnack(l10n.commonActionFailed, messenger: messenger);
    return ok;
  }

  // ─── Navigation ────────────────────────────────────────────────────────────

  bool get _canPop => ModalRoute.of(context)?.canPop ?? false;

  /// Back to wherever the user came from, or the recipe list after a deep
  /// link.
  void _leave() {
    final router = GoRouter.maybeOf(context);
    if (_canPop) {
      Navigator.of(context).pop();
    } else if (router != null) {
      router.go(Routes.recipesRoot_);
    }
  }

  void _onDeleteStatus(
    RecipeMutationStatus? previous,
    RecipeMutationStatus next,
  ) {
    if (next == previous) return;
    final l10n = AppLocalizations.of(context)!;
    if (next == RecipeMutationStatus.success) {
      final queued = ref.read(_provider).deleteError is QueuedOfflineException;
      _controller.clearDeleteFeedback();
      _cook.stop();
      setState(() => _leaving = true);
      _showSnack(
        queued ? l10n.savedOfflineWillSync : l10n.recipeDetailDeletedSuccess,
      );
      _leave();
    } else if (next == RecipeMutationStatus.failure) {
      _controller.clearDeleteFeedback();
      _showSnack(l10n.recipeDetailDeleteFailed);
    }
  }

  // ─── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(_provider);
    final l10n = AppLocalizations.of(context)!;

    ref.listen(_provider.select((s) => s.deleteStatus), _onDeleteStatus);

    final recipe = _leaving || state.status == RecipeDetailStatus.notFound
        ? null
        : state.detail;
    final top = widget.showAppBar ? _buildTopBar(context, state, l10n) : null;

    final Widget body;
    if (recipe == null) {
      body = Column(
        children: [
          ?top,
          Expanded(child: _buildStateBody(context, state, l10n)),
        ],
      );
    } else {
      body = _buildLoaded(context, state, recipe, l10n, top);
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: RecipeDetailDisplayFeaturePane(child: body),
    );
  }

  /// Back, favourite, plan, edit and the overflow menu; the recipe name
  /// fades in once the hero scrolled away.
  PreferredSizeWidget _buildTopBar(
    BuildContext context,
    RecipeDetailState state,
    AppLocalizations l10n,
  ) {
    final recipe = _leaving || state.status == RecipeDetailStatus.notFound
        ? null
        : state.detail;
    final favoriteBusy =
        state.favoriteStatus == RecipeMutationStatus.submitting;
    final deleting = state.deleteStatus == RecipeMutationStatus.submitting;
    final animate = !MediaQuery.disableAnimationsOf(context);

    return GlassTopBar(
      leading: TopBarLeading.back,
      onLeading: _leave,
      title: recipe == null
          ? null
          : ValueListenableBuilder<bool>(
              valueListenable: _showAppBarTitle,
              builder: (context, show, _) => AnimatedOpacity(
                opacity: show ? 1 : 0,
                duration: animate
                    ? const Duration(milliseconds: 150)
                    : Duration.zero,
                child: Text(recipe.name),
              ),
            ),
      actions: recipe == null
          ? const []
          : [
              HIconButton(
                icon: recipe.isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                label: recipe.isFavorite
                    ? l10n.recipeDetailFavoriteRemove
                    : l10n.recipeDetailFavoriteAdd,
                accent: recipe.isFavorite,
                onPressed: favoriteBusy || deleting
                    ? null
                    : () => _mutate(
                        _controller.toggleFavorite,
                        (s) => s.favoriteStatus,
                      ),
              ),
              HIconButton(
                icon: Icons.edit_calendar_rounded,
                label: l10n.recipeDetailAddToPlan,
                onPressed: deleting ? null : () => _addToPlan(recipe),
              ),
              HIconButton(
                icon: Icons.edit_rounded,
                label: l10n.recipeDetailEdit,
                onPressed: deleting
                    ? null
                    : () => context.push(
                        Routes.recipesDetailEdit_(id: widget.recipeId),
                      ),
              ),
              _overflowMenu(recipe, l10n, enabled: !deleting),
            ],
    );
  }

  Widget _overflowMenu(
    RecipeOut recipe,
    AppLocalizations l10n, {
    required bool enabled,
  }) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    PopupMenuItem<_RecipeMenuAction> item(
      _RecipeMenuAction value,
      IconData icon,
      String label, {
      Color? color,
    }) => PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 12),
          Flexible(
            child: Text(label, style: TextStyle(color: color)),
          ),
        ],
      ),
    );

    return PopupMenuButton<_RecipeMenuAction>(
      tooltip: l10n.commonMore,
      enabled: enabled,
      icon: Icon(Icons.more_horiz_rounded, color: context.glass.ink),
      onSelected: (action) => switch (action) {
        _RecipeMenuAction.tickOff =>
          _cook.active ? _cook.stop() : _cook.start(),
        _RecipeMenuAction.share => _shareRecipe(recipe),
        _RecipeMenuAction.duplicate => _duplicateRecipe(recipe),
        _RecipeMenuAction.delete => _confirmDeleteRecipe(l10n),
      },
      itemBuilder: (_) => [
        item(
          _RecipeMenuAction.tickOff,
          _cook.active
              ? Icons.check_circle_outline_rounded
              : Icons.checklist_rounded,
          _cook.active ? l10n.recipeDetailCookStop : l10n.recipeDetailTickOff,
        ),
        item(
          _RecipeMenuAction.share,
          Icons.share_outlined,
          l10n.recipeDetailShare,
        ),
        item(
          _RecipeMenuAction.duplicate,
          Icons.copy_all_outlined,
          l10n.recipesDuplicateAction,
        ),
        item(
          _RecipeMenuAction.delete,
          Icons.delete_outline_rounded,
          l10n.recipeDetailDelete,
          color: colors.danger,
        ),
      ],
    );
  }

  /// Loading, load error and not-found, under the top bar.
  Widget _buildStateBody(
    BuildContext context,
    RecipeDetailState state,
    AppLocalizations l10n,
  ) {
    if (_leaving) return const SizedBox.shrink();

    if (state.status == RecipeDetailStatus.notFound) {
      return Center(
        child: SingleChildScrollView(
          child: EmptyStateView(
            icon: Icons.no_food_outlined,
            title: l10n.recipeDetailNotFoundTitle,
            subtitle: l10n.recipeDetailNotFoundBody,
            action: HButton(
              onPressed: _leave,
              icon: Icons.menu_book_rounded,
              label: l10n.recipeDetailBackToRecipes,
            ),
          ),
        ),
      );
    }

    if (state.status == RecipeDetailStatus.failure) {
      return RefreshIndicator(
        onRefresh: _controller.retry,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: ErrorView(
                  message: l10n.recipeDetailError,
                  retryLabel: l10n.recipeDetailRetry,
                  onRetry: _controller.retry,
                ),
              ),
            ),
          ),
        ),
      );
    }
    return LoadingView(
      message: l10n.recipeDetailLoading,
      semanticsLabel: l10n.recipeDetailLoading,
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    RecipeDetailState state,
    RecipeOut recipe,
    AppLocalizations l10n,
    PreferredSizeWidget? top,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final usable = ref.watch(usableModulesProvider);
    final pantry =
        usable.contains(HoomiModule.food.id) ||
        usable.contains(HoomiModule.supplies.id);
    final canShop = usable.contains(HoomiModule.shopping.id);
    final instructions = decodeQuillDelta(recipe.instructions);

    final ingredients = _ingredientsSection(recipe, l10n, pantry: pantry);
    final steps = _stepsSection(recipe, l10n);
    final instructionsSection = instructions.isEmpty
        ? null
        : RecipeDetailSection(
            title: l10n.recipeDetailInstructions,
            child: GlassCard(
              flat: true,
              child: HoomiQuillEditor(
                initialDelta: instructions,
                readOnly: true,
              ),
            ),
          );
    final notes = _notesSection(recipe, l10n);
    final nutrition = recipe.nutrition == null
        ? null
        : _nutritionSection(recipe.nutrition!, l10n);
    final gallery = RecipeDetailSection(
      title: l10n.recipeGalleryTitle,
      child: RecipeGalleryManager(recipeId: recipe.id, photos: recipe.photos),
    );
    final related = _relatedSection(recipe, l10n);

    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RecipeDetailHeader(
          recipe: recipe,
          servings: _servings ?? recipe.servings,
          showReadiness: pantry,
          onOpenCover: () => _openCoverViewer(recipe),
          onOpenSource: _openSource,
          onTagTap: (tag) {
            unawaited(
              ref
                  .read(recipeListControllerProvider.notifier)
                  .applyQuery(RecipeQuery(tag: [tag.name])),
            );
            context.go(Routes.recipesRoot_);
          },
        ),
        _actionBar(recipe, l10n, pantry: pantry, canShop: canShop),
      ],
    );

    final body = LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < _twoColumnWidth) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ingredients,
              steps,
              ?instructionsSection,
              notes,
              ?nutrition,
              gallery,
              related,
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [ingredients, ?nutrition],
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [steps, ?instructionsSection, notes],
                  ),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: gallery),
                const SizedBox(width: 24),
                Expanded(child: related),
              ],
            ),
          ],
        );
      },
    );

    return GlassScreen(
      // Restores the scroll offset when the branch rebuilds.
      key: PageStorageKey<String>('recipe-detail-${widget.recipeId}'),
      bottomBar: false,
      top: top,
      controller: _scrollController,
      onRefresh: _controller.refresh,
      children: [
        if (state.status == RecipeDetailStatus.loading ||
            state.deleteStatus == RecipeMutationStatus.submitting)
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: LinearProgressIndicator(minHeight: 2),
          ),
        if (state.status == RecipeDetailStatus.failure)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RecipeDetailBanner(
              icon: Icons.cloud_off_rounded,
              message: l10n.recipeDetailRefreshError,
              color: colors.danger,
              actionLabel: l10n.recipeDetailRetry,
              onAction: _controller.retry,
            ),
          ),
        DetailLayout(hero: hero, body: [body]),
      ],
    );
  }

  // ─── Actions ───────────────────────────────────────────────────────────────

  /// Missing / have-everything banner, "Start cooking" and the shopping
  /// action (`hoomi-details1.jsx:220-222`), plus the tick-off banner.
  Widget _actionBar(
    RecipeOut recipe,
    AppLocalizations l10n, {
    required bool pantry,
    required bool canShop,
  }) {
    return ListenableBuilder(
      listenable: _cook,
      builder: (context, _) {
        final readiness = recipe.readiness;
        final missing = [
          for (final i in recipe.ingredients)
            if (i.availabilityStatus == 'missing') i.name,
        ];
        final hasIngredients = recipe.ingredients.isNotEmpty;
        void addToList() => showRecipeAddToListSheet(
          context,
          recipeId: recipe.id,
          initialServings: _servings,
        );

        final Widget? banner;
        if (!pantry || !hasIngredients) {
          banner = null;
        } else if (readiness.missingCount > 0) {
          banner = HBanner(
            tone: HTone.warn,
            icon: Icons.shopping_basket_rounded,
            title: l10n.recipeDetailMissingTitle(readiness.missingCount),
            subtitle: missing.isEmpty ? null : missing.join(', '),
            actionLabel: canShop ? l10n.recipeListAddToList : null,
            onAction: canShop ? addToList : null,
          );
        } else if (readiness.status == RecipeReadinessStatus.ready) {
          banner = HBanner(
            tone: HTone.ok,
            icon: Icons.check_circle_rounded,
            title: l10n.recipeDetailHaveEverything,
            subtitle: l10n.recipeDetailHaveEverythingSub,
          );
        } else {
          banner = null;
        }
        final bannerAdds =
            canShop && banner != null && readiness.missingCount > 0;

        return Semantics(
          container: true,
          label: l10n.recipeDetailActions,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ?banner,
              const SizedBox(height: 16),
              HButton(
                full: true,
                icon: Icons.soup_kitchen_rounded,
                label: l10n.recipeDetailCookStart,
                onPressed: () =>
                    context.push(Routes.recipesCook_(id: recipe.id)),
              ),
              if (canShop && !bannerAdds) ...[
                const SizedBox(height: 10),
                HButton.tonal(
                  full: true,
                  icon: Icons.add_shopping_cart_rounded,
                  label: l10n.recipeAddToShoppingList,
                  onPressed: hasIngredients ? addToList : null,
                ),
              ],
              // HBanner's default 16 px top margin spaces it from the buttons.
              if (_cook.active)
                HBanner(
                  icon: Icons.light_mode_rounded,
                  title: l10n.recipeDetailCookModeBanner,
                  actionLabel: l10n.recipeDetailCookStop,
                  onAction: _cook.stop,
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _addToPlan(RecipeOut recipe) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    final saved = await showRecipeAddToPlanSheet(context, recipeId: recipe.id);
    if (!mounted || !saved) return;
    _showSnack(l10n.recipeDetailAddToPlanSuccess, messenger: messenger);
  }

  void _confirmDeleteRecipe(AppLocalizations l10n) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 560),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.delete_outlined,
        title: l10n.recipeDetailDeleteRecipe,
        description: l10n.recipeDetailDeleteRecipeBody,
        destructiveLabel: l10n.recipeDetailDeleteRecipeConfirm,
        keepLabel: l10n.recipeDetailDeleteRecipeKeep,
        onConfirm: () {
          Navigator.pop(sheetContext);
          _controller.deleteRecipe();
        },
      ),
    );
  }

  /// Copies the recipe (with photos) and opens the copy.
  Future<void> _duplicateRecipe(RecipeOut recipe) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final newId = await _controller.duplicateRecipe(
      name: l10n.recipesDuplicateName(recipe.name),
    );
    if (!mounted) return;
    if (newId == null) {
      _showSnack(l10n.recipesDuplicateFailure, messenger: messenger);
      return;
    }
    _showSnack(l10n.recipesDuplicateSuccess, messenger: messenger);
    unawaited(router.push(Routes.recipesDetail_(id: newId)));
  }

  Future<void> _shareRecipe(RecipeOut recipe) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final text = buildRecipeShareText(
      recipe,
      l10n: l10n,
      localeTag: Localizations.localeOf(context).toLanguageTag(),
      servings: _servings,
    );
    try {
      await SharePlus.instance.share(
        ShareParams(text: text, subject: recipe.name),
      );
    } catch (_) {
      if (!mounted) return;
      _showSnack(l10n.commonActionFailed, messenger: messenger);
    }
  }

  Future<void> _openSource(Uri uri) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    var opened = false;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (!opened && mounted) {
      _showSnack(l10n.commonActionFailed, messenger: messenger);
    }
  }

  void _openCoverViewer(RecipeOut recipe) {
    final coverUrl = recipe.coverUrl;
    if (coverUrl == null) return;
    final coverPhoto = recipe.photos.where((p) => p.isCover).firstOrNull;
    final heroTag = RecipeDetailHeader.coverHeroTag(recipe.id);

    ImageViewer.openOne(
      context,
      image: ViewerImage.url(
        coverUrl,
        heroTag: heroTag,
        accessToken: ref.read(activeAuthTokenProvider),
      ),
      onEdit: coverPhoto == null
          ? null
          : (result) async {
              final messenger = ScaffoldMessenger.of(context);
              final l10n = AppLocalizations.of(context)!;
              final bytes = await result.croppedFile.readAsBytes();
              if (!mounted) return false;
              final ok = await _controller.replacePhotoBytes(
                coverPhoto.id,
                caption: coverPhoto.caption,
                bytes: bytes,
                filename: 'cover.jpg',
              );
              if (!mounted) return ok;
              _showSnack(
                ok
                    ? l10n.imageViewerEditSynced
                    : l10n.imageViewerEditSyncFailed,
                messenger: messenger,
              );
              return ok;
            },
    );
  }

  // ─── Ingredients ───────────────────────────────────────────────────────────

  Widget _ingredientsSection(
    RecipeOut recipe,
    AppLocalizations l10n, {
    required bool pantry,
  }) {
    return ListenableBuilder(
      listenable: _cook,
      builder: (context, _) {
        final cooking = _cook.active;
        final base = recipe.servings;
        final servings = _servings ?? base;
        final scale = base > 0 && servings > 0 ? servings / base : 1.0;
        final readiness = recipe.readiness;

        return RecipeDetailSection(
          title: l10n.recipeDetailIngredients,
          subtitle: recipe.ingredients.isEmpty || readiness.requiredCount == 0
              ? null
              : Text(
                  l10n.recipeDetailIngredientsInStock(
                    readiness.availableCount,
                    readiness.requiredCount,
                  ),
                ),
          action: cooking
              ? null
              : RecipeDetailSectionAction(
                  label: l10n.recipeDetailAdd,
                  icon: Icons.add_rounded,
                  onPressed: _addIngredient,
                ),
          child: recipe.ingredients.isEmpty
              ? RecipeDetailEmptyMessage(
                  icon: Icons.egg_outlined,
                  message: l10n.recipeDetailIngredientsEmpty,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (base > 0) ...[
                      RecipeDetailServingsScaler(
                        servings: servings,
                        baseServings: base,
                        onChanged: (value) => setState(
                          () => _servings = value == base ? null : value,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    GlassList(
                      children: [
                        for (final ingredient in recipe.ingredients)
                          RecipeIngredientRow(
                            key: ValueKey('ingredient-${ingredient.id}'),
                            ingredient: ingredient,
                            scale: scale,
                            showPantryStatus: pantry,
                            checked: cooking
                                ? _cook.isIngredientChecked(ingredient.id)
                                : null,
                            onTap: cooking
                                ? () => _cook.toggleIngredient(ingredient.id)
                                : () => _editIngredient(ingredient),
                            tapHint: cooking
                                ? null
                                : l10n.recipeDetailEditIngredientTooltip(
                                    ingredient.name,
                                  ),
                            trailing: cooking
                                ? null
                                : _RowMenu(
                                    tooltip: l10n.recipeDetailItemActions(
                                      ingredient.name,
                                    ),
                                    onSelected: (action) => switch (action) {
                                      _RowAction.edit => _editIngredient(
                                        ingredient,
                                      ),
                                      _RowAction.delete =>
                                        _confirmDeleteIngredient(ingredient),
                                    },
                                  ),
                          ),
                      ],
                    ),
                  ],
                ),
        );
      },
    );
  }

  Future<void> _addIngredient() async {
    await showRecipeIngredientEditDialog(
      context,
      onCreate: (payload) async {
        await _controller.addIngredient(payload);
        return ref.read(_provider).ingredientStatus ==
            RecipeMutationStatus.success;
      },
    );
  }

  Future<void> _editIngredient(RecipeIngredientOut ingredient) async {
    await showRecipeIngredientEditDialog(
      context,
      initial: ingredient,
      onUpdate: (payload) async {
        await _controller.updateIngredient(ingredient.id, payload);
        return ref.read(_provider).ingredientStatus ==
            RecipeMutationStatus.success;
      },
    );
  }

  Future<void> _confirmDeleteIngredient(RecipeIngredientOut ingredient) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmDelete(
      title: l10n.recipeDetailDeleteIngredientTitle(ingredient.name),
      description: l10n.recipeDetailDeleteIngredientBody(ingredient.name),
      confirmLabel: l10n.recipeDetailDeleteIngredientConfirm,
    );
    if (!confirmed || !mounted) return;
    await _mutate(
      () => _controller.deleteIngredient(ingredient.id),
      (s) => s.ingredientStatus,
    );
  }

  Future<bool> _confirmDelete({
    required String title,
    required String description,
    required String confirmLabel,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 560),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.delete_outline_rounded,
        title: title,
        description: description,
        destructiveLabel: confirmLabel,
        keepLabel: l10n.recipeDetailKeep,
        onConfirm: () => Navigator.pop(sheetContext, true),
      ),
    );
    return confirmed ?? false;
  }

  // ─── Steps ─────────────────────────────────────────────────────────────────

  Widget _stepsSection(RecipeOut recipe, AppLocalizations l10n) {
    return ListenableBuilder(
      listenable: _cook,
      builder: (context, _) {
        final colors = Theme.of(context).extension<HoomiColors>()!;
        final cooking = _cook.active;
        final steps = recipe.steps;
        final done = _cook.completedStepCount(steps.map((s) => s.id));

        Widget stepRow(RecipeStepOut step) => RecipeStepRow(
          recipeId: recipe.id,
          step: step,
          done: cooking ? _cook.isStepDone(step.id) : null,
          onToggleDone: () => _cook.toggleStep(step.id),
          timerRemaining: _cook.timerRemaining(step.id),
          onStartTimer: () => _cook.startTimer(
            step.id,
            Duration(minutes: step.durationMinutes),
          ),
          onCancelTimer: () => _cook.cancelTimer(step.id),
        );

        final Widget child;
        if (steps.isEmpty) {
          child = RecipeDetailEmptyMessage(
            icon: Icons.format_list_numbered_rounded,
            message: l10n.recipeDetailStepsEmpty,
          );
        } else if (cooking) {
          child = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, step) in steps.indexed) ...[
                if (index > 0) Divider(color: colors.hairlineSoft, height: 1),
                KeyedSubtree(key: ValueKey(step.id), child: stepRow(step)),
              ],
            ],
          );
        } else {
          child = ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: steps.length,
            // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
            onReorder: (oldIndex, newIndex) {
              if (newIndex > oldIndex) newIndex--;
              if (newIndex == oldIndex) return;
              final ids = steps.map((step) => step.id).toList();
              final movedId = ids.removeAt(oldIndex);
              ids.insert(newIndex, movedId);
              _mutate(() => _controller.reorderSteps(ids), (s) => s.stepStatus);
            },
            itemBuilder: (context, index) {
              final step = steps[index];
              return DecoratedBox(
                key: ValueKey(step.id),
                decoration: BoxDecoration(
                  border: index == steps.length - 1
                      ? null
                      : Border(bottom: BorderSide(color: colors.hairlineSoft)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: stepRow(step)),
                    Padding(
                      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                      child: Column(
                        children: [
                          _RowMenu(
                            tooltip: l10n.recipeDetailItemActions(
                              l10n.recipeDetailStepNumber(step.position),
                            ),
                            onSelected: (action) => switch (action) {
                              _RowAction.edit => _editStep(step),
                              _RowAction.delete => _confirmDeleteStep(step),
                            },
                          ),
                          if (steps.length > 1)
                            Tooltip(
                              message: l10n.recipeDetailDragStep(step.position),
                              child: ReorderableDragStartListener(
                                index: index,
                                child: SizedBox.square(
                                  dimension: 48,
                                  child: Icon(
                                    Icons.drag_handle_rounded,
                                    color: colors.inkMuted,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }

        return RecipeDetailSection(
          title: l10n.recipeDetailSteps,
          subtitle: cooking && steps.isNotEmpty
              ? Text(l10n.recipeDetailStepsProgress(done, steps.length))
              : null,
          action: cooking
              ? null
              : RecipeDetailSectionAction(
                  label: l10n.recipeDetailAdd,
                  icon: Icons.add_rounded,
                  onPressed: _addStep,
                ),
          child: steps.isEmpty
              ? child
              : GlassCard(
                  flat: true,
                  padding: const EdgeInsetsDirectional.fromSTEB(14, 4, 4, 4),
                  child: child,
                ),
        );
      },
    );
  }

  void _addStep() {
    showRecipeStepEditDialog(
      context: context,
      recipeId: widget.recipeId,
      onCreate: (payload) async {
        await _controller.createStep(payload);
        return ref.read(_provider).stepStatus == RecipeMutationStatus.success;
      },
    );
  }

  void _editStep(RecipeStepOut step) {
    showRecipeStepEditDialog(
      context: context,
      recipeId: widget.recipeId,
      initial: step,
      onUpdate: (payload) async {
        await _controller.updateStep(step.id, payload);
        return ref.read(_provider).stepStatus == RecipeMutationStatus.success;
      },
    );
  }

  Future<void> _confirmDeleteStep(RecipeStepOut step) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmDelete(
      title: l10n.recipeDetailDeleteStepTitle(step.position),
      description: l10n.recipeDetailDeleteStepBody(step.position),
      confirmLabel: l10n.recipeDetailDeleteStepConfirm,
    );
    if (!confirmed || !mounted) return;
    await _mutate(() => _controller.deleteStep(step.id), (s) => s.stepStatus);
  }

  // ─── Notes ─────────────────────────────────────────────────────────────────

  Widget _notesSection(RecipeOut recipe, AppLocalizations l10n) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final currentDelta = decodeQuillDelta(recipe.notes);
    final hasNotes = !_isBlankDelta(currentDelta);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 180);

    return RecipeDetailSection(
      title: l10n.recipeDetailNotes,
      action: _editingNotes
          ? null
          : RecipeDetailSectionAction(
              label: l10n.recipeDetailEditNotes,
              icon: Icons.edit_outlined,
              onPressed: () => setState(() {
                _notesDraft = List<dynamic>.from(currentDelta);
                _editingNotes = true;
              }),
            ),
      child: AnimatedSwitcher(
        duration: duration,
        child: _editingNotes
            ? Column(
                key: const ValueKey('notes-editor'),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  RecipeDetailNotesEditor(
                    initialDelta: _notesDraft,
                    onChanged: (delta) => _notesDraft = delta,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Wrap(
                    alignment: WrapAlignment.end,
                    spacing: HoomiSpacing.sm,
                    runSpacing: HoomiSpacing.sm,
                    children: [
                      TextButton(
                        onPressed: _savingNotes
                            ? null
                            : () => setState(() {
                                _editingNotes = false;
                                _notesDraft = const [];
                              }),
                        child: Text(l10n.recipeDetailCancel),
                      ),
                      FilledButton.icon(
                        onPressed: _savingNotes
                            ? null
                            : () => _saveNotes(recipe, l10n),
                        icon: _savingNotes
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.check_rounded, size: 18),
                        label: Text(l10n.recipeDetailSaveNotes),
                      ),
                    ],
                  ),
                ],
              )
            : hasNotes
            ? HoomiQuillEditor(
                key: ValueKey('notes-readonly-${recipe.notes.hashCode}'),
                initialDelta: currentDelta,
                readOnly: true,
              )
            : Text(
                key: const ValueKey('notes-empty'),
                l10n.recipeDetailNotesEmpty,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
              ),
      ),
    );
  }

  static bool _isBlankDelta(List<dynamic> delta) {
    for (final op in delta) {
      if (op is! Map) return false;
      final insert = op['insert'];
      if (insert is! String || insert.trim().isNotEmpty) return false;
    }
    return true;
  }

  Future<void> _saveNotes(RecipeOut recipe, AppLocalizations l10n) async {
    if (_savingNotes) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _savingNotes = true);

    final raw = _isBlankDelta(_notesDraft) ? null : jsonEncode(_notesDraft);
    final update = RecipeUpdate(
      name: recipe.name,
      description: recipe.description,
      servings: recipe.servings,
      prepTime: recipe.prepTime,
      cookTime: recipe.cookTime,
      instructions: recipe.instructions,
      categoryId: recipe.category?.id,
      notes: raw,
      cuisine: recipe.cuisine,
      calories: recipe.calories,
      nutrition: recipe.nutrition,
    );

    String message;
    var saved = false;
    try {
      // Throws on failure (QueuedOfflineException when saved offline).
      await _controller.updateRecipe(update);
      saved = true;
      message = l10n.recipeDetailNotesSaveSuccess;
    } on QueuedOfflineException {
      saved = true;
      message = l10n.savedOfflineWillSync;
    } catch (_) {
      message = l10n.recipeDetailNotesSaveFailed;
    }
    if (!mounted) return;
    setState(() {
      _savingNotes = false;
      if (saved) {
        _editingNotes = false;
        _notesDraft = const [];
      }
    });
    _showSnack(message, messenger: messenger);
  }

  // ─── Nutrition / related ───────────────────────────────────────────────────

  Widget _nutritionSection(NutritionInfo nutrition, AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final values = <(String, num?)>[
      (l10n.recipeDetailProtein, nutrition.protein),
      (l10n.recipeDetailFat, nutrition.fat),
      (l10n.recipeDetailCarbs, nutrition.carbs),
      (l10n.recipeDetailFiber, nutrition.fiber),
      (l10n.recipeDetailSugar, nutrition.sugar),
      (l10n.recipeDetailSodium, nutrition.sodium),
    ].where((entry) => entry.$2 != null).toList(growable: false);
    if (values.isEmpty) return const SizedBox.shrink();

    return RecipeDetailSection(
      title: l10n.recipeDetailNutritionFacts,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final colors = Theme.of(context).extension<HoomiColors>()!;
          final textTheme = Theme.of(context).textTheme;
          final columns = constraints.maxWidth >= 320 ? 3 : 2;
          const gap = HoomiSpacing.sm;
          final innerWidth = constraints.maxWidth - (HoomiSpacing.md * 2);
          final width = math
              .max(0.0, (innerWidth - (gap * (columns - 1))) / columns)
              .toDouble();

          return DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceAlt,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
            ),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Wrap(
                spacing: gap,
                runSpacing: HoomiSpacing.md,
                children: [
                  for (final (label, value) in values)
                    SizedBox(
                      width: width,
                      child: Semantics(
                        container: true,
                        label: '$label: ${numberFormat.format(value)}',
                        child: ExcludeSemantics(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                label,
                                style: textTheme.labelMedium?.copyWith(
                                  color: colors.inkMuted,
                                ),
                              ),
                              Text(
                                numberFormat.format(value),
                                style: textTheme.titleMedium?.copyWith(
                                  color: colors.ink,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _relatedSection(RecipeOut recipe, AppLocalizations l10n) {
    return RecipeDetailSection(
      title: l10n.recipeDetailRelatedRecipes,
      action: RecipeDetailSectionAction(
        label: l10n.recipeLinksAdd,
        icon: Icons.add_link_rounded,
        onPressed: () => showRecipeLinkPickerSheet(
          context: context,
          recipeId: recipe.id,
          detail: recipe,
        ),
      ),
      child: recipe.relatedRecipes.isEmpty
          ? RecipeDetailEmptyMessage(
              icon: Icons.link_rounded,
              message: l10n.recipeDetailRelatedEmpty,
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth = constraints.maxWidth >= 520
                    ? (constraints.maxWidth - HoomiSpacing.sm) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    for (final summary in recipe.relatedRecipes)
                      SizedBox(
                        width: cardWidth,
                        child: RecipeDetailRelatedCard(
                          key: ValueKey('related-${summary.id}'),
                          summary: summary,
                          onTap: () => context.push(
                            Routes.recipesDetail_(id: summary.id),
                          ),
                          onUnlink: () => _mutate(
                            () => _controller.unlinkRelated(summary.id),
                            (s) => s.relatedStatus,
                          ),
                          unlinkLabel: l10n.recipeLinksUnlink,
                          openLabel: l10n.recipeDetailOpenRelatedRecipe(
                            summary.name,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
    );
  }
}

/// Overflow menu (edit / delete) for an ingredient or step row.
class _RowMenu extends StatelessWidget {
  const _RowMenu({required this.tooltip, required this.onSelected});

  final String tooltip;
  final ValueChanged<_RowAction> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return PopupMenuButton<_RowAction>(
      tooltip: tooltip,
      icon: Icon(Icons.more_vert_rounded, color: colors.inkSoft),
      onSelected: onSelected,
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _RowAction.edit,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.edit_outlined),
            title: Text(l10n.recipeDetailEdit),
          ),
        ),
        PopupMenuItem(
          value: _RowAction.delete,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.delete_outline_rounded, color: colors.danger),
            title: Text(
              l10n.recipeDetailDelete,
              style: TextStyle(color: colors.danger),
            ),
          ),
        ),
      ],
    );
  }
}

/// Plain-text version of a recipe for the system share sheet. Quantities are
/// scaled when [servings] differs from the recipe's own.
String buildRecipeShareText(
  RecipeOut recipe, {
  required AppLocalizations l10n,
  required String localeTag,
  int? servings,
}) {
  final base = recipe.servings;
  final target = servings ?? base;
  final scale = base > 0 && target > 0 ? target / base : 1.0;
  final buffer = StringBuffer()..writeln(recipe.name);

  final meta = [
    if (target > 0) l10n.recipeDetailServingsCount(target),
    if (recipe.prepTime + recipe.cookTime > 0)
      l10n.recipeMinutesShort(recipe.prepTime + recipe.cookTime),
  ];
  if (meta.isNotEmpty) buffer.writeln(meta.join(' · '));

  final description = recipe.description.trim();
  if (description.isNotEmpty) {
    buffer
      ..writeln()
      ..writeln(description);
  }

  if (recipe.ingredients.isNotEmpty) {
    buffer
      ..writeln()
      ..writeln(l10n.recipeDetailIngredients);
    for (final ingredient in recipe.ingredients) {
      final amount = formatRecipeAmount(
        l10n,
        localeTag,
        ingredient.quantity * scale,
        ingredient.unit,
      );
      buffer.writeln(
        amount.isEmpty
            ? '• ${ingredient.name}'
            : '• $amount ${ingredient.name}',
      );
    }
  }

  if (recipe.steps.isNotEmpty) {
    buffer
      ..writeln()
      ..writeln(l10n.recipeDetailSteps);
    for (final step in recipe.steps) {
      final parts = [
        step.title.trim(),
        step.body.trim(),
      ].where((part) => part.isNotEmpty).join(': ');
      buffer.writeln('${step.position}. $parts');
      for (final subStep in step.subSteps) {
        buffer.writeln('   – ${subStep.text}');
      }
    }
  }

  final source = recipe.sourceUrl?.trim() ?? '';
  if (source.isNotEmpty) {
    buffer
      ..writeln()
      ..writeln(source);
  }
  return buffer.toString().trimRight();
}
