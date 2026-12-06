import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_tag_chip.dart';

class RecipeTagRow extends StatelessWidget {
  const RecipeTagRow({super.key, required this.tags, this.onTagTap});

  final List<TagOut> tags;

  /// Optional tap handler; makes every chip an action.
  final ValueChanged<TagOut>? onTagTap;

  @override
  Widget build(BuildContext context) {
    if (tags.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      children: [
        for (final tag in tags)
          RecipeTagChip(
            key: ValueKey(tag.id),
            tag: tag,
            onTap: onTagTap == null ? null : () => onTagTap!(tag),
          ),
      ],
    );
  }
}
