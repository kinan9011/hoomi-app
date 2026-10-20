import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';
import 'recipe_detail_sections.dart';
import 'recipe_readiness_badge.dart';
import 'recipe_tag_row.dart';

/// Top of the recipe detail hero (`hoomi-details1.jsx:217-220`): photo,
/// [HeroTitle] with time / people / cuisine / kcal pills, then the
/// readiness, category and source chips and the tags.
class RecipeDetailHeader extends StatelessWidget {
  const RecipeDetailHeader({
    super.key,
    required this.recipe,
    required this.servings,
    required this.showReadiness,
    required this.onOpenCover,
    required this.onOpenSource,
    this.onTagTap,
  });

  final RecipeOut recipe;

  /// Servings the ingredients are scaled to (the "people" pill).
  final int servings;

  /// False when no pantry module is usable.
  final bool showReadiness;
  final VoidCallback onOpenCover;

  /// Opens the recipe's source website; only used when it has a URL.
  final ValueChanged<Uri> onOpenSource;

  /// Opens the recipe list filtered by the tapped tag.
  final ValueChanged<TagOut>? onTagTap;

  static String coverHeroTag(String recipeId) => 'recipe-$recipeId-cover';

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final totalTime = recipe.prepTime + recipe.cookTime;
    final cuisine = recipe.cuisine?.trim() ?? '';
    final description = recipe.description.trim();
    final source = _sourceChip(colors, l10n);
    final chips = [
      if (showReadiness) RecipeReadinessBadge(readiness: recipe.readiness),
      if (recipe.category != null)
        RecipeDetailMetaChip(
          label: recipe.category!.name,
          icon: Icons.bookmark_outline_rounded,
          background: colors.surfaceAlt,
          foreground: colors.inkSoft,
        ),
      ?source,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (recipe.coverUrl != null)
          _Cover(
            recipe: recipe,
            label: l10n.recipeDetailOpenCoverPhoto,
            onTap: onOpenCover,
          )
        else
          HPlaceholder(label: l10n.recipeListFoodPhoto, height: 210),
        HeroTitle(
          title: recipe.name,
          subtitle: description.isEmpty ? null : description,
          chips: [
            if (totalTime > 0)
              HPill(
                icon: Icons.schedule_rounded,
                label: l10n.recipeMinutesShort(totalTime),
              ),
            if (servings > 0)
              HPill(
                icon: Icons.group_rounded,
                label: l10n.recipeDetailPeopleCount(servings),
              ),
            if (cuisine.isNotEmpty)
              HPill(icon: Icons.public_rounded, label: cuisine),
            if (recipe.calories != null)
              HPill(
                icon: Icons.bolt_rounded,
                label:
                    '${numberFormat.format(recipe.calories)} '
                    '${l10n.recipeDetailStatCalories}',
              ),
          ],
        ),
        if (chips.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: chips,
          ),
        ],
        if (recipe.tags.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          RecipeTagRow(tags: recipe.tags, onTagTap: onTagTap),
        ],
      ],
    );
  }

  Widget? _sourceChip(HoomiColors colors, AppLocalizations l10n) {
    final uri = Uri.tryParse(recipe.sourceUrl?.trim() ?? '');
    final hasLink =
        uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
    final name = recipe.sourceName?.trim() ?? '';

    if (hasLink) {
      final label = name.isNotEmpty
          ? name
          : uri.host.replaceFirst(RegExp(r'^www\.'), '');
      return RecipeDetailMetaChip(
        label: label,
        icon: Icons.open_in_new_rounded,
        background: colors.accentSoft,
        foreground: colors.accentDeep,
        semanticsLabel: l10n.recipeDetailOpenSource(label),
        onTap: () => onOpenSource(uri),
      );
    }

    final label = switch (recipe.sourceType) {
      'import' => l10n.recipeDetailSourceImported,
      'url' => l10n.recipeDetailSourceUrl,
      // "Manual" says nothing useful; leave it out.
      _ => null,
    };
    if (label == null) return null;
    return RecipeDetailMetaChip(
      label: name.isNotEmpty ? name : label,
      icon: Icons.source_outlined,
      background: colors.accentSoft,
      foreground: colors.accentDeep,
    );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({
    required this.recipe,
    required this.label,
    required this.onTap,
  });

  final RecipeOut recipe;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Semantics(
      button: true,
      label: label,
      onTap: onTap,
      child: ExcludeSemantics(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(context.glass.radius),
          child: ColoredBox(
            color: colors.surfaceAlt,
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: HoomiNetworkImage(
                url: recipe.coverUrl!,
                thumbWidth: 1000,
                thumbQuality: 90,
                heroTag: RecipeDetailHeader.coverHeroTag(recipe.id),
                onTap: onTap,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
