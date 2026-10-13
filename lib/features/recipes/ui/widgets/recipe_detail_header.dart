import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';
import 'recipe_detail_sections.dart';
import 'recipe_readiness_badge.dart';
import 'recipe_tag_row.dart';

/// Hero of the recipe detail screen: cover photo, title, meta chips (readiness,
/// category, source), tags, description and the time/servings stats.
///
/// Compact widths stack the cover above the text; wider ones put them side
/// by side.
class RecipeDetailHeader extends StatelessWidget {
  const RecipeDetailHeader({
    super.key,
    required this.recipe,
    required this.compact,
    required this.onOpenCover,
    required this.onOpenSource,
    this.onTagTap,
  });

  final RecipeOut recipe;
  final bool compact;
  final VoidCallback onOpenCover;

  /// Opens the recipe's source website; only used when it has a URL.
  final ValueChanged<Uri> onOpenSource;

  /// Opens the recipe list filtered by the tapped tag.
  final ValueChanged<TagOut>? onTagTap;

  static String coverHeroTag(String recipeId) => 'recipe-$recipeId-cover';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;
    final l10n = AppLocalizations.of(context)!;
    final hasCover = recipe.coverUrl != null;

    final textBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            recipe.name,
            style: (compact ? textTheme.headlineMedium : textTheme.displaySmall)
                ?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            RecipeReadinessBadge(readiness: recipe.readiness),
            if (recipe.category != null)
              RecipeDetailMetaChip(
                label: recipe.category!.name,
                icon: Icons.bookmark_outline_rounded,
                background: colors.surfaceAlt,
                foreground: colors.inkSoft,
              ),
            ?_sourceChip(colors, l10n),
          ],
        ),
        if (recipe.tags.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          RecipeTagRow(tags: recipe.tags, onTagTap: onTagTap),
        ],
        if (recipe.description.trim().isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.md),
          Text(
            recipe.description.trim(),
            style: textTheme.bodyLarge?.copyWith(
              color: colors.inkSoft,
              height: 1.5,
            ),
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),
        RecipeDetailStatsGrid(stats: _stats(context, l10n)),
      ],
    );

    if (!hasCover) return textBlock;

    final cover = _Cover(
      recipe: recipe,
      label: l10n.recipeDetailOpenCoverPhoto,
      onTap: onOpenCover,
    );

    if (compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          cover,
          const SizedBox(height: HoomiSpacing.lg),
          textBlock,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 5, child: cover),
        const SizedBox(width: HoomiSpacing.xl),
        Expanded(flex: 4, child: textBlock),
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

  List<RecipeDetailStat> _stats(BuildContext context, AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final totalTime = recipe.prepTime + recipe.cookTime;
    final cuisine = recipe.cuisine?.trim() ?? '';
    return [
      if (recipe.servings > 0)
        RecipeDetailStat(
          icon: Icons.people_outline_rounded,
          label: l10n.recipeDetailServings,
          value: numberFormat.format(recipe.servings),
        ),
      if (recipe.prepTime > 0)
        RecipeDetailStat(
          icon: Icons.content_cut_rounded,
          label: l10n.recipeDetailPrep,
          value: l10n.recipeMinutesShort(recipe.prepTime),
        ),
      if (recipe.cookTime > 0)
        RecipeDetailStat(
          icon: Icons.local_fire_department_outlined,
          label: l10n.recipeDetailCook,
          value: l10n.recipeMinutesShort(recipe.cookTime),
        ),
      if (recipe.prepTime > 0 && recipe.cookTime > 0)
        RecipeDetailStat(
          icon: Icons.schedule_rounded,
          label: l10n.recipeDetailStatTotalTime,
          value: l10n.recipeMinutesShort(totalTime),
        ),
      if (cuisine.isNotEmpty)
        RecipeDetailStat(
          icon: Icons.public_outlined,
          label: l10n.recipeDetailStatCuisine,
          value: cuisine,
        ),
      if (recipe.calories != null)
        RecipeDetailStat(
          icon: Icons.bolt_outlined,
          label: l10n.recipeDetailStatCalories,
          value: numberFormat.format(recipe.calories),
        ),
    ];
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
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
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
