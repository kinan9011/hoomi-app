import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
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
import '../../../core/widgets/quill_delta_codec.dart';
import '../../../core/widgets/quill_editor.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/meal_plan_calendar_controller.dart';
import '../data/recipe_detail_controller.dart';
import '../models/recipe_models.dart';
import 'widgets/recipe_add_to_list_sheet.dart';
import 'widgets/recipe_gallery_manager.dart';
import 'widgets/recipe_ingredient_edit_dialog.dart';
import 'widgets/recipe_ingredient_row.dart';
import 'widgets/recipe_link_picker_sheet.dart';
import 'widgets/recipe_readiness_badge.dart';
import 'widgets/recipe_step_edit_dialog.dart';
import 'widgets/recipe_step_row.dart';
import 'widgets/recipe_tag_row.dart';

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

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen> {
  static const double _mediumBreakpoint = 600;
  static const double _expandedBreakpoint = 840;
  static const double _maxContentWidth = 1180;

  bool _editingNotes = false;
  bool _savingNotes = false;
  List<dynamic> _notesDraft = const [];

  @override
  Widget build(BuildContext context) {
    final provider = recipeDetailControllerProvider(widget.recipeId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final l10n = AppLocalizations.of(context)!;

    ref.listen(provider.select((value) => value.deleteStatus), (
      previous,
      next,
    ) {
      if (next == previous) return;

      if (next == RecipeMutationStatus.success) {
        final messenger = ScaffoldMessenger.of(context);
        final queued = ref.read(provider).deleteError is QueuedOfflineException;
        controller.clearDeleteFeedback();
        if (!context.mounted) return;
        context.pop();
        messenger
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                queued
                    ? l10n.savedOfflineWillSync
                    : l10n.recipeDetailDeletedSuccess,
              ),
            ),
          );
      } else if (next == RecipeMutationStatus.failure) {
        controller.clearDeleteFeedback();
        if (!context.mounted) return;
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.recipeDetailDeleteFailed)),
          );
      }
    });

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: _DisplayFeaturePane(
          child: _buildBody(
            context,
            status: state.status,
            detail: state.detail,
            controller: controller,
            l10n: l10n,
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(leading: const BackButton());
  }

  Widget _buildBody(
    BuildContext context, {
    required RecipeDetailStatus status,
    required RecipeOut? detail,
    required RecipeDetailController controller,
    required AppLocalizations l10n,
  }) {
    if (detail == null && status == RecipeDetailStatus.loading) {
      return LoadingView(
        message: l10n.recipeDetailLoading,
        semanticsLabel: l10n.recipeDetailLoading,
      );
    }

    if (detail == null) {
      return ErrorView(
        message: l10n.recipeDetailError,
        retryLabel: l10n.recipeDetailRetry,
        onRetry: controller.retry,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final windowClass = width >= _expandedBreakpoint
            ? _RecipeWindowClass.expanded
            : width >= _mediumBreakpoint
            ? _RecipeWindowClass.medium
            : _RecipeWindowClass.compact;
        final horizontalPadding = windowClass == _RecipeWindowClass.compact
            ? HoomiSpacing.md
            : HoomiSpacing.lg;
        final contentWidth = math
            .min(
              _maxContentWidth,
              math.max(0.0, width - (horizontalPadding * 2)),
            )
            .toDouble();

        return CustomScrollView(
          key: PageStorageKey<String>('recipe-detail-${widget.recipeId}'),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            if (status == RecipeDetailStatus.loading)
              const SliverToBoxAdapter(child: LinearProgressIndicator()),
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(
                horizontalPadding,
                HoomiSpacing.lg,
                horizontalPadding,
                HoomiSpacing.xl,
              ),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: SizedBox(
                    width: contentWidth,
                    child: _buildLoadedContent(
                      context,
                      recipe: detail,
                      controller: controller,
                      l10n: l10n,
                      windowClass: windowClass,
                      showRefreshError: status == RecipeDetailStatus.failure,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLoadedContent(
    BuildContext context, {
    required RecipeOut recipe,
    required RecipeDetailController controller,
    required AppLocalizations l10n,
    required _RecipeWindowClass windowClass,
    required bool showRefreshError,
  }) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final hasInstructions = _decodeDelta(recipe.instructions).isNotEmpty;
    final hasNutrition = recipe.nutrition != null;

    final mainColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasInstructions) ...[
          _instructionsSection(context, recipe, l10n),
          _SectionGap(colors: colors),
        ],
        _ingredientsSection(context, recipe, controller, l10n),
        _SectionGap(colors: colors),
        _stepsSection(context, recipe, controller, l10n),
        _SectionGap(colors: colors),
        _notesSection(context, recipe, controller, l10n),
      ],
    );

    final supportingColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasNutrition) ...[
          _nutritionSection(context, recipe, l10n),
          _SectionGap(colors: colors),
        ],
        _gallerySection(recipe, l10n),
        if (recipe.tags.isNotEmpty) ...[
          _SectionGap(colors: colors),
          _tagsSection(recipe, l10n),
        ],
        _SectionGap(colors: colors),
        _relatedSection(context, recipe, l10n),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showRefreshError) ...[
          _InlineErrorBanner(
            message: l10n.recipeDetailRefreshError,
            retryLabel: l10n.recipeDetailRetry,
            onRetry: controller.retry,
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
        _viewingArea(context, recipe, l10n, windowClass),
        const SizedBox(height: HoomiSpacing.lg),
        _actionArea(context, recipe, controller, l10n, windowClass),
        const SizedBox(height: HoomiSpacing.xl),
        if (windowClass == _RecipeWindowClass.expanded)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 7, child: mainColumn),
              const SizedBox(width: HoomiSpacing.xl),
              SizedBox(width: 360, child: supportingColumn),
            ],
          )
        else ...[
          mainColumn,
          _SectionGap(colors: colors),
          supportingColumn,
        ],
      ],
    );
  }

  Widget _viewingArea(
    BuildContext context,
    RecipeOut recipe,
    AppLocalizations l10n,
    _RecipeWindowClass windowClass,
  ) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;
    final isCompact = windowClass == _RecipeWindowClass.compact;

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          recipe.name,
          style: (isCompact ? textTheme.headlineMedium : textTheme.displaySmall)
              ?.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w700,
                height: 1.08,
              ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: [
            if (recipe.category != null)
              _MetaChip(
                label: recipe.category!.name,
                color: colors.surfaceAlt,
                textColor: colors.inkSoft,
                icon: Icons.bookmark_outline_rounded,
              ),
            RecipeReadinessBadge(readiness: recipe.readiness),
            _MetaChip(
              label: _sourceLabel(recipe.sourceType, l10n),
              color: colors.accentSoft,
              textColor: colors.accentDeep,
              icon: Icons.source_outlined,
            ),
          ],
        ),
      ],
    );

    final summary = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (recipe.description.isNotEmpty) ...[
          Text(
            recipe.description,
            style: textTheme.bodyLarge?.copyWith(
              color: colors.inkSoft,
              height: 1.45,
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
        _statsGrid(context, recipe, l10n),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleBlock,
        const SizedBox(height: HoomiSpacing.lg),
        if (isCompact) ...[
          _coverImage(context, recipe, l10n),
          const SizedBox(height: HoomiSpacing.lg),
          summary,
        ] else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 5, child: _coverImage(context, recipe, l10n)),
              const SizedBox(width: HoomiSpacing.xl),
              Expanded(flex: 4, child: summary),
            ],
          ),
      ],
    );
  }

  Widget _coverImage(
    BuildContext context,
    RecipeOut recipe,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final coverPhoto = _findCoverPhoto(recipe.photos);

    return Semantics(
      button: recipe.coverUrl != null,
      label: recipe.coverUrl != null
          ? l10n.recipeDetailOpenCoverPhoto
          : l10n.recipeDetailCoverPlaceholder,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: recipe.coverUrl == null
              ? ColoredBox(
                  color: colors.surfaceAlt,
                  child: Center(
                    child: Icon(
                      Icons.image_outlined,
                      size: 56,
                      color: colors.inkMuted,
                    ),
                  ),
                )
              : HoomiNetworkImage(
                  url: recipe.coverUrl!,
                  thumbWidth: 1000,
                  thumbQuality: 90,
                  heroTag: 'recipe-${recipe.id}-cover',
                  onTap: () => _openCoverViewer(
                    context,
                    recipe: recipe,
                    coverPhoto: coverPhoto,
                  ),
                ),
        ),
      ),
    );
  }

  RecipePhotoOut? _findCoverPhoto(List<RecipePhotoOut> photos) {
    for (final photo in photos) {
      if (photo.isCover) return photo;
    }
    return null;
  }

  void _openCoverViewer(
    BuildContext context, {
    required RecipeOut recipe,
    required RecipePhotoOut? coverPhoto,
  }) {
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
              final messenger = ScaffoldMessenger.of(context);
              final l10n = AppLocalizations.of(context)!;
              final controller = ref.read(
                recipeDetailControllerProvider(recipe.id).notifier,
              );
              final bytes = await result.croppedFile.readAsBytes();
              if (!mounted) return false;
              final ok = await controller.replacePhotoBytes(
                coverPhoto.id,
                bytes: bytes,
                filename: 'cover.jpg',
              );
              if (!mounted) return false;
              messenger
                ..clearSnackBars()
                ..showSnackBar(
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
  }

  Widget _actionArea(
    BuildContext context,
    RecipeOut recipe,
    RecipeDetailController controller,
    AppLocalizations l10n,
    _RecipeWindowClass windowClass,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isCompact = windowClass == _RecipeWindowClass.compact;

    final addToList = FilledButton.icon(
      onPressed: () => _showAddToListSheet(context),
      icon: const Icon(Icons.add_shopping_cart_outlined),
      label: Text(l10n.recipeAddToShoppingList),
    );
    final addToPlan = OutlinedButton.icon(
      onPressed: () => _showAddToPlanSheet(context, recipe),
      icon: const Icon(Icons.calendar_month_outlined),
      label: Text(l10n.recipeDetailAddToPlan),
    );

    return Semantics(
      container: true,
      label: l10n.recipeDetailActions,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isCompact) ...[
                addToList,
                const SizedBox(height: HoomiSpacing.sm),
                addToPlan,
              ] else
                Row(
                  children: [
                    Expanded(child: addToList),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(child: addToPlan),
                  ],
                ),
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                alignment: WrapAlignment.start,
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: [
                  TextButton.icon(
                    onPressed: controller.toggleFavorite,
                    icon: Icon(
                      recipe.isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: recipe.isFavorite ? colors.danger : null,
                    ),
                    label: Text(
                      recipe.isFavorite
                          ? l10n.recipeDetailFavoriteRemove
                          : l10n.recipeDetailFavoriteAdd,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => context.push(
                      '${Routes.recipesDetail_(id: widget.recipeId)}/edit',
                    ),
                    icon: const Icon(Icons.edit_outlined),
                    label: Text(l10n.recipeDetailEdit),
                  ),
                  TextButton.icon(
                    onPressed: () => _showDeleteRecipe(context, l10n),
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      color: colors.danger,
                    ),
                    label: Text(
                      l10n.recipeDetailDelete,
                      style: TextStyle(color: colors.danger),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddToListSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => RecipeAddToListSheet(
        recipeId: widget.recipeId,
        rangeKey: _monthRangeKeyForDate(DateTime.now()),
      ),
    );
  }

  void _showDeleteRecipe(BuildContext context, AppLocalizations l10n) {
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
          ref
              .read(recipeDetailControllerProvider(widget.recipeId).notifier)
              .deleteRecipe();
        },
      ),
    );
  }

  Future<void> _showAddToPlanSheet(
    BuildContext context,
    RecipeOut recipe,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final notesController = TextEditingController();
    var selectedDate = DateUtils.dateOnly(DateTime.now());
    var slot = MealSlot.dinner;
    var saving = false;
    String? errorMessage;

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            final bottomInset = MediaQuery.viewInsetsOf(sheetContext).bottom;
            final maxHeight = MediaQuery.sizeOf(sheetContext).height * 0.9;
            final dateLabel = MaterialLocalizations.of(
              sheetContext,
            ).formatMediumDate(selectedDate);

            Future<void> submit() async {
              if (saving) return;
              setSheetState(() {
                saving = true;
                errorMessage = null;
              });

              try {
                await ref
                    .read(
                      mealPlanCalendarControllerProvider(
                        _monthRangeKeyForDate(selectedDate),
                      ).notifier,
                    )
                    .createEntry(
                      MealPlanCreate(
                        recipeId: recipe.id,
                        plannedDate: _backendDate(selectedDate),
                        mealSlot: slot,
                        notes: notesController.text.trim().isEmpty
                            ? null
                            : notesController.text.trim(),
                      ),
                    );
                if (!sheetContext.mounted) return;
                Navigator.pop(sheetContext, true);
              } catch (_) {
                if (!sheetContext.mounted) return;
                setSheetState(() {
                  saving = false;
                  errorMessage = l10n.recipeDetailAddToPlanError;
                });
              }
            }

            return SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomInset),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: maxHeight),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(HoomiSpacing.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _SheetHandle(),
                        const SizedBox(height: HoomiSpacing.md),
                        Text(
                          l10n.recipeDetailAddToPlanDialogTitle,
                          style: Theme.of(sheetContext).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          l10n.recipeDetailAddToPlanDialogDesc,
                          style: Theme.of(sheetContext).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        InkWell(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                          onTap: saving
                              ? null
                              : () async {
                                  FocusScope.of(sheetContext).unfocus();
                                  final picked = await showDatePicker(
                                    context: sheetContext,
                                    initialDate: selectedDate,
                                    firstDate: DateUtils.dateOnly(
                                      DateTime.now().subtract(
                                        const Duration(days: 365),
                                      ),
                                    ),
                                    lastDate: DateUtils.dateOnly(
                                      DateTime.now().add(
                                        const Duration(days: 365),
                                      ),
                                    ),
                                  );
                                  if (picked == null || !sheetContext.mounted) {
                                    return;
                                  }
                                  setSheetState(() {
                                    selectedDate = DateUtils.dateOnly(picked);
                                  });
                                },
                          child: InputDecorator(
                            decoration: InputDecoration(
                              labelText: l10n.recipeDetailMealPlanDate,
                              suffixIcon: const Icon(
                                Icons.calendar_today_outlined,
                              ),
                            ),
                            child: Text(dateLabel),
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        DropdownButtonFormField<MealSlot>(
                          initialValue: slot,
                          decoration: InputDecoration(
                            labelText: l10n.recipeDetailMealPlanMeal,
                          ),
                          items: [
                            for (final value in MealSlot.values)
                              DropdownMenuItem(
                                value: value,
                                child: Text(_mealSlotLabel(value, l10n)),
                              ),
                          ],
                          onChanged: saving
                              ? null
                              : (value) {
                                  if (value == null) return;
                                  setSheetState(() => slot = value);
                                },
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextField(
                          controller: notesController,
                          enabled: !saving,
                          minLines: 1,
                          maxLines: 4,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            labelText: l10n.recipeDetailMealPlanNotes,
                            hintText: l10n.recipeDetailMealPlanNotesHint,
                          ),
                          onSubmitted: (_) => submit(),
                        ),
                        if (errorMessage != null) ...[
                          const SizedBox(height: HoomiSpacing.md),
                          _InlineMessage(
                            icon: Icons.error_outline,
                            message: errorMessage!,
                            isError: true,
                          ),
                        ],
                        const SizedBox(height: HoomiSpacing.lg),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final stackActions = constraints.maxWidth < 360;
                            final cancelButton = OutlinedButton(
                              onPressed: saving
                                  ? null
                                  : () => Navigator.pop(sheetContext, false),
                              child: Text(l10n.recipeDetailCancel),
                            );
                            final saveButton = FilledButton(
                              onPressed: saving ? null : submit,
                              child: saving
                                  ? const SizedBox.square(
                                      dimension: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(l10n.recipeDetailAddToPlan),
                            );

                            if (stackActions) {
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
          },
        );
      },
    );

    notesController.dispose();
    if (!mounted || saved != true) return;

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(l10n.recipeDetailAddToPlanSuccess)),
      );
  }

  Widget _statsGrid(
    BuildContext context,
    RecipeOut recipe,
    AppLocalizations l10n,
  ) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final totalTime = recipe.prepTime + recipe.cookTime;
    final tiles = <_StatData>[
      _StatData(
        icon: Icons.people_outline,
        label: l10n.recipeDetailServings,
        value: recipe.servings > 0 ? numberFormat.format(recipe.servings) : '—',
      ),
      _StatData(
        icon: Icons.schedule_outlined,
        label: l10n.recipeDetailPrep,
        value: recipe.prepTime > 0
            ? l10n.recipeMinutesShort(recipe.prepTime)
            : '—',
      ),
      _StatData(
        icon: Icons.restaurant_outlined,
        label: l10n.recipeDetailCook,
        value: recipe.cookTime > 0
            ? l10n.recipeMinutesShort(recipe.cookTime)
            : '—',
      ),
      if (totalTime > 0)
        _StatData(
          icon: Icons.timelapse_outlined,
          label: l10n.recipeDetailStatTotalTime,
          value: l10n.recipeMinutesShort(totalTime),
        ),
      if (recipe.cuisine != null && recipe.cuisine!.trim().isNotEmpty)
        _StatData(
          icon: Icons.public_outlined,
          label: l10n.recipeDetailStatCuisine,
          value: recipe.cuisine!.trim(),
        ),
      if (recipe.calories != null)
        _StatData(
          icon: Icons.local_fire_department_outlined,
          label: l10n.recipeDetailStatCalories,
          value: numberFormat.format(recipe.calories),
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth >= 520 ? 3 : 2;
        final gap = HoomiSpacing.sm;
        final tileWidth = math
            .max(0.0, (constraints.maxWidth - (gap * (count - 1))) / count)
            .toDouble();

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final tile in tiles)
              SizedBox(
                width: tileWidth,
                child: _StatTile(
                  icon: tile.icon,
                  label: tile.label,
                  value: tile.value,
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _instructionsSection(
    BuildContext context,
    RecipeOut recipe,
    AppLocalizations l10n,
  ) {
    final delta = _decodeDelta(recipe.instructions);
    if (delta.isEmpty) return const SizedBox.shrink();

    return _SectionBlock(
      title: l10n.recipeDetailInstructions,
      child: HoomiQuillEditor(initialDelta: delta, readOnly: true),
    );
  }

  Widget _nutritionSection(
    BuildContext context,
    RecipeOut recipe,
    AppLocalizations l10n,
  ) {
    final nutrition = recipe.nutrition;
    if (nutrition == null) return const SizedBox.shrink();

    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final values = <(String, num?)>[
      (l10n.recipeDetailProtein, nutrition.protein),
      (l10n.recipeDetailFat, nutrition.fat),
      (l10n.recipeDetailCarbs, nutrition.carbs),
      (l10n.recipeDetailFiber, nutrition.fiber),
      (l10n.recipeDetailSugar, nutrition.sugar),
      (l10n.recipeDetailSodium, nutrition.sodium),
    ];

    return _SectionBlock(
      title: l10n.recipeDetailNutritionFacts,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final colors = Theme.of(context).extension<HoomiColors>()!;
          final textTheme = Theme.of(context).textTheme;
          final columns = constraints.maxWidth >= 320 ? 3 : 2;
          final gap = HoomiSpacing.sm;
          final width = math
              .max(
                0.0,
                (constraints.maxWidth - (gap * (columns - 1))) / columns,
              )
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            label,
                            style: textTheme.labelMedium?.copyWith(
                              color: colors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            value == null ? '—' : numberFormat.format(value),
                            style: textTheme.titleMedium?.copyWith(
                              color: colors.ink,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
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

  Widget _ingredientsSection(
    BuildContext context,
    RecipeOut recipe,
    RecipeDetailController controller,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return _SectionBlock(
      title: l10n.recipeDetailIngredients,
      actionLabel: l10n.recipeDetailAdd,
      onAction: () => _showAddIngredientDialog(context, controller),
      child: recipe.ingredients.isEmpty
          ? _EmptySectionMessage(message: l10n.recipeDetailIngredientsEmpty)
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recipe.ingredients.length,
              separatorBuilder: (_, _) =>
                  Divider(color: colors.hairlineSoft, height: 1),
              itemBuilder: (context, index) {
                final ingredient = recipe.ingredients[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.xs,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: RecipeIngredientRow(ingredient: ingredient),
                      ),
                      Tooltip(
                        message: l10n.recipeDetailEditIngredientTooltip(
                          ingredient.name,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _showEditIngredientDialog(
                            context,
                            controller,
                            ingredient,
                          ),
                        ),
                      ),
                      Tooltip(
                        message: l10n.recipeDetailDeleteIngredientTooltip(
                          ingredient.name,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: colors.danger,
                          ),
                          onPressed: () => _confirmDeleteIngredient(
                            context,
                            ingredient,
                            controller,
                            l10n,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Future<void> _confirmDeleteIngredient(
    BuildContext context,
    RecipeIngredientOut ingredient,
    RecipeDetailController controller,
    AppLocalizations l10n,
  ) async {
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
        title: l10n.recipeDetailDeleteIngredientTitle(ingredient.name),
        description: l10n.recipeDetailDeleteIngredientBody(ingredient.name),
        destructiveLabel: l10n.recipeDetailDeleteIngredientConfirm,
        keepLabel: l10n.recipeDetailKeep,
        onConfirm: () => Navigator.pop(sheetContext, true),
      ),
    );

    if (confirmed == true && mounted) {
      controller.deleteIngredient(ingredient.id);
    }
  }

  Widget _stepsSection(
    BuildContext context,
    RecipeOut recipe,
    RecipeDetailController controller,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return _SectionBlock(
      title: l10n.recipeDetailSteps,
      actionLabel: l10n.recipeDetailAdd,
      onAction: () => _showAddStepDialog(context, controller),
      child: recipe.steps.isEmpty
          ? _EmptySectionMessage(message: l10n.recipeDetailStepsEmpty)
          : ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: recipe.steps.length,
              onReorder: (oldIndex, newIndex) {
                if (newIndex > oldIndex) newIndex--;
                final ids = recipe.steps.map((step) => step.id).toList();
                final movedId = ids.removeAt(oldIndex);
                ids.insert(newIndex, movedId);
                controller.reorderSteps(ids);
              },
              itemBuilder: (context, index) {
                final step = recipe.steps[index];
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
                      Tooltip(
                        message: l10n.recipeDetailDragStep(step.position),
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
                        child: RecipeStepRow(recipeId: recipe.id, step: step),
                      ),
                      Tooltip(
                        message: l10n.recipeDetailEditStepTooltip(
                          step.position,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () =>
                              _showEditStepDialog(context, controller, step),
                        ),
                      ),
                      Tooltip(
                        message: l10n.recipeDetailDeleteStepTooltip(
                          step.position,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: colors.danger,
                          ),
                          onPressed: () => _confirmDeleteStep(
                            context,
                            step,
                            controller,
                            l10n,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Future<void> _confirmDeleteStep(
    BuildContext context,
    RecipeStepOut step,
    RecipeDetailController controller,
    AppLocalizations l10n,
  ) async {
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
        title: l10n.recipeDetailDeleteStepTitle(step.position),
        description: l10n.recipeDetailDeleteStepBody(step.position),
        destructiveLabel: l10n.recipeDetailDeleteStepConfirm,
        keepLabel: l10n.recipeDetailKeep,
        onConfirm: () => Navigator.pop(sheetContext, true),
      ),
    );

    if (confirmed == true && mounted) {
      controller.deleteStep(step.id);
    }
  }

  Widget _notesSection(
    BuildContext context,
    RecipeOut recipe,
    RecipeDetailController controller,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final currentDelta = _decodeDelta(recipe.notes);
    final hasNotes = currentDelta.isNotEmpty;
    final duration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 180);

    return _SectionBlock(
      title: l10n.recipeDetailNotes,
      action: _editingNotes
          ? null
          : TextButton.icon(
              onPressed: () {
                setState(() {
                  _notesDraft = List<dynamic>.from(currentDelta);
                  _editingNotes = true;
                });
              },
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: Text(l10n.recipeDetailEditNotes),
            ),
      child: AnimatedSwitcher(
        duration: duration,
        child: _editingNotes
            ? Column(
                key: const ValueKey('notes-editor'),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _NotesEditor(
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
                            : () {
                                setState(() {
                                  _editingNotes = false;
                                  _notesDraft = const [];
                                });
                              },
                        child: Text(l10n.recipeDetailCancel),
                      ),
                      FilledButton.icon(
                        onPressed: _savingNotes
                            ? null
                            : () =>
                                  _saveNotes(context, controller, recipe, l10n),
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
                key: const ValueKey('notes-readonly'),
                initialDelta: currentDelta,
                readOnly: true,
              )
            : Padding(
                key: const ValueKey('notes-empty'),
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Text(
                  l10n.recipeDetailNotesEmpty,
                  style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
                ),
              ),
      ),
    );
  }

  Future<void> _saveNotes(
    BuildContext context,
    RecipeDetailController controller,
    RecipeOut recipe,
    AppLocalizations l10n,
  ) async {
    if (_savingNotes) return;
    setState(() => _savingNotes = true);

    final raw = _notesDraft.isEmpty ? null : jsonEncode(_notesDraft);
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

    try {
      await controller.updateRecipe(update);
      if (!mounted) return;
      setState(() {
        _savingNotes = false;
        _editingNotes = false;
        _notesDraft = const [];
      });
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeDetailNotesSaveSuccess)),
        );
    } on QueuedOfflineException {
      if (!mounted || !context.mounted) return;
      setState(() {
        _savingNotes = false;
        _editingNotes = false;
        _notesDraft = const [];
      });
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.savedOfflineWillSync)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _savingNotes = false);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeDetailNotesSaveFailed)),
        );
    }
  }

  Widget _gallerySection(RecipeOut recipe, AppLocalizations l10n) {
    return _SectionBlock(
      title: l10n.recipeGalleryTitle,
      child: RecipeGalleryManager(recipeId: recipe.id, photos: recipe.photos),
    );
  }

  Widget _tagsSection(RecipeOut recipe, AppLocalizations l10n) {
    return _SectionBlock(
      title: l10n.recipeDetailTags,
      child: RecipeTagRow(tags: recipe.tags),
    );
  }

  Widget _relatedSection(
    BuildContext context,
    RecipeOut recipe,
    AppLocalizations l10n,
  ) {
    return _SectionBlock(
      title: l10n.recipeDetailRelatedRecipes,
      actionLabel: l10n.recipeLinksAdd,
      onAction: () => showRecipeLinkPickerSheet(
        context: context,
        recipeId: recipe.id,
        detail: recipe,
      ),
      child: recipe.relatedRecipes.isEmpty
          ? _EmptySectionMessage(message: l10n.recipeDetailRelatedEmpty)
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
                        child: _RelatedCard(
                          summary: summary,
                          onTap: () => context.push(
                            Routes.recipesDetail_(id: summary.id),
                          ),
                          onUnlink: () => ref
                              .read(
                                recipeDetailControllerProvider(
                                  recipe.id,
                                ).notifier,
                              )
                              .unlinkRelated(summary.id),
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

  String _sourceLabel(String sourceType, AppLocalizations l10n) {
    return switch (sourceType) {
      'import' => l10n.recipeDetailSourceImported,
      'url' => l10n.recipeDetailSourceUrl,
      _ => l10n.recipeDetailSourceManual,
    };
  }

  String _mealSlotLabel(MealSlot slot, AppLocalizations l10n) {
    return switch (slot) {
      MealSlot.breakfast => l10n.mealSlotBreakfast,
      MealSlot.lunch => l10n.mealSlotLunch,
      MealSlot.dinner => l10n.mealSlotDinner,
      MealSlot.snack => l10n.mealSlotSnack,
    };
  }

  static String _backendDate(DateTime value) {
    return '${value.year.toString().padLeft(4, '0')}-'
        '${value.month.toString().padLeft(2, '0')}-'
        '${value.day.toString().padLeft(2, '0')}';
  }

  static String _monthRangeKeyForDate(DateTime value) {
    final lastDay = DateTime(value.year, value.month + 1, 0).day;
    final month = value.month.toString().padLeft(2, '0');
    return '${value.year}-$month-01,'
        '${value.year}-$month-${lastDay.toString().padLeft(2, '0')}';
  }

  static List<dynamic> _decodeDelta(String? raw) => decodeQuillDelta(raw);

  Future<void> _showAddIngredientDialog(
    BuildContext context,
    RecipeDetailController controller,
  ) async {
    await showRecipeIngredientEditDialog(
      context,
      onCreate: (payload) async {
        await controller.addIngredient(payload);
        return ref
                .read(recipeDetailControllerProvider(widget.recipeId))
                .ingredientStatus ==
            RecipeMutationStatus.success;
      },
    );
  }

  Future<void> _showEditIngredientDialog(
    BuildContext context,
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

  void _showAddStepDialog(
    BuildContext context,
    RecipeDetailController controller,
  ) {
    showRecipeStepEditDialog(
      context: context,
      recipeId: widget.recipeId,
      onCreate: (payload) async {
        await controller.createStep(payload);
        return ref
                .read(recipeDetailControllerProvider(widget.recipeId))
                .stepStatus ==
            RecipeMutationStatus.success;
      },
    );
  }

  void _showEditStepDialog(
    BuildContext context,
    RecipeDetailController controller,
    RecipeStepOut step,
  ) {
    showRecipeStepEditDialog(
      context: context,
      recipeId: widget.recipeId,
      initial: step,
      onUpdate: (payload) async {
        await controller.updateStep(step.id, payload);
        return ref
                .read(recipeDetailControllerProvider(widget.recipeId))
                .stepStatus ==
            RecipeMutationStatus.success;
      },
    );
  }
}

enum _RecipeWindowClass { compact, medium, expanded }

class _DisplayFeaturePane extends StatelessWidget {
  const _DisplayFeaturePane({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final displayFeatures = MediaQuery.of(context).displayFeatures;
    final direction = Directionality.of(context);
    final pane = _largestVerticalPane(size, displayFeatures, direction);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        pane.left,
        0,
        math.max(0.0, size.width - pane.right).toDouble(),
        0,
      ),
      child: child,
    );
  }

  static Rect _largestVerticalPane(
    Size size,
    List<DisplayFeature> features,
    var direction,
  ) {
    final obstructions =
        features
            .map((feature) => feature.bounds)
            .where(
              (bounds) =>
                  bounds.height >= size.height * 0.5 && bounds.width > 0,
            )
            .toList()
          ..sort((a, b) => a.left.compareTo(b.left));

    if (obstructions.isEmpty) return Offset.zero & size;

    final panes = <Rect>[];
    var start = 0.0;
    for (final obstruction in obstructions) {
      if (obstruction.left > start) {
        panes.add(Rect.fromLTRB(start, 0, obstruction.left, size.height));
      }
      start = math.max(start, obstruction.right).toDouble();
    }
    if (start < size.width) {
      panes.add(Rect.fromLTRB(start, 0, size.width, size.height));
    }
    if (panes.isEmpty) return Offset.zero & size;

    panes.sort((a, b) {
      final widthCompare = b.width.compareTo(a.width);
      if (widthCompare != 0) return widthCompare;
      return direction == TextDirection.LTR
          ? a.left.compareTo(b.left)
          : b.right.compareTo(a.right);
    });
    return panes.first;
  }
}

class _SectionBlock extends StatelessWidget {
  const _SectionBlock({
    required this.title,
    required this.child,
    this.actionLabel,
    this.onAction,
    this.action,
  });

  final String title;
  final Widget child;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final headerAction = action;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (headerAction != null)
          Row(
            children: [
              Expanded(child: SectionHeader(label: title)),
              Flexible(child: headerAction),
            ],
          )
        else
          SectionHeader(
            label: title,
            actionLabel: actionLabel,
            onAction: onAction,
          ),
        const SizedBox(height: HoomiSpacing.sm),
        child,
      ],
    );
  }
}

class _SectionGap extends StatelessWidget {
  const _SectionGap({required this.colors});

  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
      child: Divider(color: colors.hairlineSoft, height: 1),
    );
  }
}

class _EmptySectionMessage extends StatelessWidget {
  const _EmptySectionMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Text(
        message,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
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
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: textColor),
            const SizedBox(width: HoomiSpacing.xs),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatData {
  const _StatData({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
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
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: colors.inkSoft),
            const SizedBox(width: HoomiSpacing.xs),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: textTheme.labelMedium?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RelatedCard extends StatelessWidget {
  const _RelatedCard({
    required this.summary,
    required this.onTap,
    required this.onUnlink,
    required this.unlinkLabel,
    required this.openLabel,
  });

  final RecipeOutSummary summary;
  final VoidCallback onTap;
  final VoidCallback onUnlink;
  final String unlinkLabel;
  final String openLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: openLabel,
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    summary.coverUrl != null
                        ? HoomiNetworkImage(
                            url: summary.coverUrl!,
                            thumbWidth: 480,
                          )
                        : ColoredBox(
                            color: colors.surfaceAlt,
                            child: Icon(
                              Icons.menu_book_outlined,
                              color: colors.inkMuted,
                            ),
                          ),
                    PositionedDirectional(
                      top: HoomiSpacing.xs,
                      end: HoomiSpacing.xs,
                      child: PopupMenuButton<_RelatedAction>(
                        tooltip: unlinkLabel,
                        onSelected: (value) {
                          if (value == _RelatedAction.unlink) onUnlink();
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: _RelatedAction.unlink,
                            child: Text(unlinkLabel),
                          ),
                        ],
                        icon: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.surface.withValues(alpha: 0.9),
                            shape: BoxShape.circle,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(HoomiSpacing.xs),
                            child: Icon(Icons.more_vert_rounded, size: 20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.sm),
                child: Text(
                  summary.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _RelatedAction { unlink }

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
    _delta = List<dynamic>.from(widget.initialDelta);
  }

  @override
  Widget build(BuildContext context) {
    return HoomiQuillEditor(
      initialDelta: _delta,
      minHeight: 160,
      onChanged: (delta) {
        _delta = delta;
        widget.onChanged(delta);
      },
    );
  }
}

class _InlineErrorBanner extends StatelessWidget {
  const _InlineErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.danger.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.danger.withValues(alpha: 0.35)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final content = Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline_rounded, color: colors.danger),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(child: Text(message)),
              ],
            );
            if (constraints.maxWidth < 420) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  content,
                  const SizedBox(height: HoomiSpacing.xs),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: onRetry,
                      child: Text(retryLabel),
                    ),
                  ),
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: content),
                const SizedBox(width: HoomiSpacing.sm),
                TextButton(onPressed: onRetry, child: Text(retryLabel)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _InlineMessage extends StatelessWidget {
  const _InlineMessage({
    required this.icon,
    required this.message,
    required this.isError,
  });

  final IconData icon;
  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final foreground = isError ? colors.danger : colors.inkSoft;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: foreground),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            message,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: foreground),
          ),
        ),
      ],
    );
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Center(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.hairlineSoft,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
        child: const SizedBox(width: 36, height: 4),
      ),
    );
  }
}
