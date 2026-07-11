import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;

import '../../../core/api/dio_provider.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/hoomi_network_image.dart';
import '../../../core/widgets/image_viewer/image_actions.dart';
import '../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/recipe_detail_controller.dart';
import '../models/recipe_models.dart';
import 'widgets/recipe_add_to_list_sheet.dart';
import 'widgets/recipe_gallery_manager.dart';
import 'widgets/recipe_ingredient_row.dart';
import 'widgets/recipe_readiness_badge.dart';
import 'widgets/recipe_step_row.dart';
import 'widgets/recipe_tag_row.dart';
import 'widgets/recipe_card.dart';

Future<bool> _pushCoverEdit(
  BuildContext context, {
  required WidgetRef ref,
  required String recipeId,
  required RecipePhotoOut photo,
  required ImageEditResult result,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final filename = (photo.caption?.isNotEmpty ?? false)
      ? photo.caption!
      : p.basename(result.croppedFile.path);
  final controller = ref.read(
    recipeDetailControllerProvider(recipeId).notifier,
  );
  final croppedBytes = await result.croppedFile.readAsBytes();
  final ok = await controller.replacePhotoBytes(
    photo.id,
    caption: photo.caption,
    bytes: croppedBytes,
    filename: filename,
  );
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        ok ? l10n.imageViewerEditSynced : l10n.imageViewerEditSyncFailed,
      ),
    ),
  );
  return ok;
}

class RecipeDetailScreen extends ConsumerWidget {
  const RecipeDetailScreen({super.key, required this.recipeId});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(recipeDetailControllerProvider(recipeId));
    final controller = ref.read(recipeDetailControllerProvider(recipeId).notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    ref.listen(
      recipeDetailControllerProvider(recipeId).select((s) => s.deleteStatus),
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

    ref.listen(
      recipeDetailControllerProvider(recipeId).select((s) => s.favoriteStatus),
      (prev, next) {
        if (next == RecipeMutationStatus.failure) {
          controller.clearFavoriteFeedback();
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                const SnackBar(content: Text('Could not update favorite')),
              );
          }
        }
      },
    );

    if (state.status == RecipeDetailStatus.loading) {
      return Scaffold(
        appBar: AppBar(),
        body: const LoadingView(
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
            title: Text(
              recipe.name,
              overflow: TextOverflow.ellipsis,
            ),
            pinned: true,
            actions: [
              IconButton(
                icon: Icon(
                  recipe.isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
                  color: recipe.isFavorite ? colors.danger : null,
                ),
                onPressed: controller.toggleFavorite,
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'Edit',
                onPressed: () => context.push('${AppRoutes.recipeDetail(recipeId)}/edit'),
              ),
              IconButton(
                icon: Icon(Icons.delete_outlined, color: colors.danger),
                tooltip: 'Delete',
                onPressed: () => _onDelete(context, recipeId, ref),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: _body(context, ref, recipe, colors, textTheme, controller),
          ),
        ],
      ),
    );
  }

  void _onDelete(BuildContext context, String id, WidgetRef ref) {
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

  Widget _body(
    BuildContext context,
    WidgetRef ref,
    RecipeOut recipe,
    HoomiColors colors,
    TextTheme textTheme,
    RecipeDetailController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: HoomiSpacing.md),
          _coverHeader(recipe, colors, textTheme, context, ref),
          _addToListButton(context, recipeId, colors),
          const SizedBox(height: HoomiSpacing.lg),
          _ingredientsSection(context, recipe, colors, textTheme, controller),
          const SizedBox(height: HoomiSpacing.xl),
          _stepsSection(context, recipe, textTheme, controller),
          const SizedBox(height: HoomiSpacing.xl),
          if (recipe.photos.isNotEmpty) ...[
            _gallerySection(context, recipe, textTheme),
            const SizedBox(height: HoomiSpacing.xl),
          ],
          if (recipe.tags.isNotEmpty) ...[
            _tagsSection(recipe, textTheme),
            const SizedBox(height: HoomiSpacing.xl),
          ],
          if (recipe.relatedRecipes.isNotEmpty) ...[
            _relatedSection(recipe, context, textTheme),
            const SizedBox(height: HoomiSpacing.xl),
          ],
        ],
      ),
    );
  }

  Widget _coverHeader(
    RecipeOut recipe,
    HoomiColors colors,
    TextTheme textTheme,
    BuildContext context,
    WidgetRef ref,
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
                            : (result) => _pushCoverEdit(
                                context,
                                ref: ref,
                                recipeId: recipe.id,
                                photo: coverPhoto,
                                result: result,
                              ),
                      );
                    },
                  ),
                )
              : AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: colors.surfaceAlt,
                    child: Icon(Icons.image_outlined, size: 48, color: colors.inkMuted),
                  ),
                ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Row(
          children: [
            Icon(Icons.timer_outlined, size: 16, color: colors.inkSoft),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              recipe.prepTime > 0 ? '${recipe.prepTime} min' : '—',
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Icon(Icons.people_outlined, size: 16, color: colors.inkSoft),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              recipe.servings > 0 ? '${recipe.servings} servings' : '—',
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        RecipeReadinessBadge(readiness: recipe.readiness),
        if (recipe.description.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.md),
          Text(recipe.description, style: textTheme.bodyLarge),
        ],
      ],
    );
  }

  Widget _addToListButton(BuildContext context, String id, HoomiColors colors) {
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
              recipeId: id,
              rangeKey: _currentMonthRangeKey(),
            ),
          ),
        ),
      ),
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
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: recipe.ingredients.length,
          separatorBuilder: (ctx, idx) =>
              Divider(color: colors.hairlineSoft, height: 1),
          itemBuilder: (_, i) {
            final ing = recipe.ingredients[i];
            return Row(
              children: [
                Expanded(child: RecipeIngredientRow(ingredient: ing)),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: () => _showEditIngredientDialog(context, controller, ing),
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline, color: colors.danger, size: 20),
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
                Expanded(child: RecipeStepRow(recipeId: recipe.id, step: step)),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: () => _showEditStepDialog(context, controller, step),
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
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name *')),
              const SizedBox(height: 8),
              TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity')),
              const SizedBox(height: 8),
              TextField(controller: unitCtrl, decoration: const InputDecoration(labelText: 'Unit (e.g. g, ml, cup)')),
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
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                final name = nameCtrl.text.trim();
                if (name.isEmpty) return;
                controller.addIngredient(RecipeIngredientCreate(
                  name: name,
                  quantity: num.tryParse(qtyCtrl.text) ?? 1,
                  unit: unitCtrl.text.trim(),
                  optional: optional,
                ));
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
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
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    final durationCtrl = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Step'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title (optional)')),
            const SizedBox(height: 8),
            TextField(controller: bodyCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Instructions *')),
            const SizedBox(height: 8),
            TextField(controller: durationCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Duration (min)')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final body = bodyCtrl.text.trim();
              if (body.isEmpty) return;
              controller.createStep(RecipeStepCreate(
                title: titleCtrl.text.trim().isEmpty ? null : titleCtrl.text.trim(),
                body: body,
                durationMinutes: int.tryParse(durationCtrl.text),
              ));
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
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
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name *')),
              const SizedBox(height: 8),
              TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity')),
              const SizedBox(height: 8),
              TextField(controller: unitCtrl, decoration: const InputDecoration(labelText: 'Unit (e.g. g, ml, cup)')),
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
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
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

  void _showEditStepDialog(
    BuildContext context,
    RecipeDetailController controller,
    RecipeStepOut step,
  ) {
    final titleCtrl = TextEditingController(text: step.title);
    final bodyCtrl = TextEditingController(text: step.body);
    final durationCtrl = TextEditingController(
      text: step.durationMinutes > 0 ? step.durationMinutes.toString() : '',
    );
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Step'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title (optional)')),
            const SizedBox(height: 8),
            TextField(controller: bodyCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Instructions *')),
            const SizedBox(height: 8),
            TextField(controller: durationCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Duration (min)')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final body = bodyCtrl.text.trim();
              if (body.isEmpty) return;
              controller.updateStep(
                step.id,
                RecipeStepUpdate(
                  title: titleCtrl.text.trim().isEmpty ? null : titleCtrl.text.trim(),
                  body: body,
                  durationMinutes: int.tryParse(durationCtrl.text),
                ),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _gallerySection(BuildContext context, RecipeOut recipe, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: AppLocalizations.of(context)!.recipeGalleryTitle),
        const SizedBox(height: HoomiSpacing.md),
        RecipeGalleryManager(recipeId: recipe.id, photos: recipe.photos),
      ],
    );
  }

  Widget _tagsSection(RecipeOut recipe, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Tags'),
        const SizedBox(height: HoomiSpacing.sm),
        RecipeTagRow(tags: recipe.tags),
      ],
    );
  }

  Widget _relatedSection(RecipeOut recipe, BuildContext context, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Related Recipes'),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: recipe.relatedRecipes.length,
            separatorBuilder: (ctx, idx) => const SizedBox(width: HoomiSpacing.sm),
            itemBuilder: (_, i) {
              final r = recipe.relatedRecipes[i];
              return SizedBox(
                width: 160,
                child: RecipeCard(
                  recipe: r,
                  onTap: () => context.push(AppRoutes.recipeDetail(r.id)),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _currentMonthRangeKey() {
    final now = DateTime.now();
    final lastDay = DateTime(now.year, now.month + 1, 0).day;
    String pad2(int n) => n.toString().padLeft(2, '0');
    return '${now.year}-${pad2(now.month)}-01,${now.year}-${pad2(now.month)}-${pad2(lastDay)}';
  }
}
