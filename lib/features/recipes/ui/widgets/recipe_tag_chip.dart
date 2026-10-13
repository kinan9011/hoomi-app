import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';

/// Compact, read-only tag pill used on recipe detail.
///
/// When [onTap] is set the chip becomes an action (e.g. "show recipes with
/// this tag") with a 48dp touch target.
class RecipeTagChip extends StatelessWidget {
  const RecipeTagChip({super.key, required this.tag, this.onTap});

  final TagOut tag;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
    );
    final avatar = Icon(Icons.sell_outlined, size: 16, color: colors.inkSoft);
    final label = Text(
      tag.name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: textTheme.labelLarge?.copyWith(color: colors.ink),
    );

    if (onTap != null) {
      return ActionChip(
        avatar: avatar,
        label: label,
        onPressed: onTap,
        backgroundColor: colors.surfaceAlt,
        side: BorderSide.none,
        shape: shape,
        materialTapTargetSize: MaterialTapTargetSize.padded,
      );
    }

    return Chip(
      avatar: avatar,
      label: label,
      backgroundColor: colors.surfaceAlt,
      side: BorderSide.none,
      shape: shape,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
