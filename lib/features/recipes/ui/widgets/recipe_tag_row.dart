import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_tag_chip.dart';

class RecipeTagRow extends StatelessWidget {
  const RecipeTagRow({super.key, required this.tags});

  final List<TagOut> tags;

  @override
  Widget build(BuildContext context) {
    if (tags.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      children: tags.map((t) => RecipeTagChip(tag: t)).toList(),
    );
  }
}
