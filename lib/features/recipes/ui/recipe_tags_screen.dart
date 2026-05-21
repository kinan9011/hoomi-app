import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../data/recipe_tags_controller.dart';
import '../models/recipe_models.dart';

class RecipeTagsScreen extends ConsumerStatefulWidget {
  const RecipeTagsScreen({super.key});

  @override
  ConsumerState<RecipeTagsScreen> createState() => _RecipeTagsScreenState();
}

class _RecipeTagsScreenState extends ConsumerState<RecipeTagsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final status = ref.read(recipeTagsControllerProvider).status;
      if (status == RecipeTagsStatus.initial) {
        ref.read(recipeTagsControllerProvider.notifier).load();
      }
    });
  }

  AppBar _appBar(
    BuildContext context,
    RecipeTagsController controller,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    return AppBar(
      title: const Text('Recipe Tags'),
      actions: [
        IconButton(
          icon: const Icon(Icons.add),
          tooltip: 'Add tag',
          onPressed: () =>
              _showAddTagDialog(context, controller, colors, textTheme),
        ),
      ],
    );
  }

  void _onDeleteTag(
    BuildContext context,
    TagOut tag,
    RecipeTagsController controller,
    HoomiColors colors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.label_off_outlined,
        title: 'Delete Tag',
        description:
            'This tag will be removed from all recipes. This cannot be undone.',
        destructiveLabel: 'Delete Tag',
        keepLabel: 'Keep',
        onConfirm: () => controller.deleteTag(tag.id),
      ),
    );
  }

  void _showAddTagDialog(
    BuildContext context,
    RecipeTagsController controller,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final nameCtrl = TextEditingController();
        return AlertDialog(
          title: const Text('New Tag'),
          content: TextField(
            controller: nameCtrl,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Tag name',
              filled: true,
              fillColor: colors.surfaceAlt,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final name = nameCtrl.text.trim();
                if (name.isNotEmpty) {
                  controller.createTag(TagCreate(name: name));
                  Navigator.of(ctx).pop();
                }
              },
              child: const Text('Create'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeTagsControllerProvider);
    final controller = ref.read(recipeTagsControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    if (state.status == RecipeTagsStatus.loading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Recipe Tags')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (state.status == RecipeTagsStatus.failure) {
      return Scaffold(
        appBar: AppBar(title: const Text('Recipe Tags')),
        body: ErrorView(
          message: 'Could not load tags.',
          retryLabel: 'Retry',
          onRetry: controller.load,
        ),
      );
    }

    if (state.status == RecipeTagsStatus.empty || state.tags.isEmpty) {
      return Scaffold(
        appBar: _appBar(context, controller, colors, textTheme),
        body: const EmptyStateView(
          icon: Icons.label_outlined,
          title: 'No tags',
          subtitle: 'Create tags to organize your recipes.',
        ),
      );
    }

    return Scaffold(
      appBar: _appBar(context, controller, colors, textTheme),
      body: ListView.builder(
        itemCount: state.tags.length,
        itemBuilder: (context, i) {
          final tag = state.tags[i];
          return ListTile(
            title: Text(tag.name, style: textTheme.titleLarge),
            trailing: IconButton(
              icon: Icon(Icons.delete_outlined, color: colors.danger),
              tooltip: 'Delete tag',
              onPressed: () =>
                  _onDeleteTag(context, tag, controller, colors),
            ),
          );
        },
      ),
    );
  }
}
