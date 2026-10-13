import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/hoomi_card.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_readiness_badge.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Height of the text block under the cover image in grid layout at 1.0x
/// text scale. The list screen uses it to size grid tiles.
const double kRecipeGridCardDetailsExtent = 112;

/// Extra height per unit of text scale above 1.0 for the grid details block.
const double kRecipeGridCardDetailsScaleExtent = 88;

class RecipeCard extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
    this.isListLayout = false,
  });

  final RecipeOutSummary recipe;
  final VoidCallback onTap;
  final bool isListLayout;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final readiness = recipe.readiness;
    final presentation = RecipeReadinessPresentation.of(
      readiness?.status,
      colors,
      l10n,
    );
    final coverage = readiness?.coveragePercent.round().clamp(0, 100) ?? 0;
    final missing = readiness?.missingCount ?? 0;
    final semanticsLabel = readiness == null
        ? l10n.recipeCardSemanticsWithoutReadiness(recipe.name)
        : l10n.recipeCardSemantics(
            recipe.name,
            presentation.label,
            l10n.recipeCoverageLabel(coverage),
            l10n.recipeMissingLabel(missing),
          );

    return Semantics(
      button: true,
      label: semanticsLabel,
      onTap: onTap,
      excludeSemantics: true,
      child: HoomiCard(
        onTap: onTap,
        padding: EdgeInsets.zero,
        child: isListLayout
            ? _buildListCard(context, presentation, coverage, missing)
            : _buildGridCard(context, presentation, coverage, missing),
      ),
    );
  }

  Widget _buildGridCard(
    BuildContext context,
    RecipeReadinessPresentation presentation,
    int coverage,
    int missing,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _RecipeImage(
          recipe: recipe,
          badge: recipe.readiness == null
              ? null
              : _ReadinessPill(
                  presentation: presentation,
                  compact: MediaQuery.textScalerOf(context).scale(1) > 1.4,
                ),
          borderRadius: const BorderRadiusDirectional.only(
            topStart: Radius.circular(HoomiSpacing.radiusMd),
            topEnd: Radius.circular(HoomiSpacing.radiusMd),
          ),
          aspectRatio: 16 / 9,
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: _RecipeDetails(
              recipe: recipe,
              coverage: coverage,
              missing: missing,
              presentation: presentation,
              showReadinessLabel: false,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildListCard(
    BuildContext context,
    RecipeReadinessPresentation presentation,
    int coverage,
    int missing,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageWidth = (constraints.maxWidth * 0.32)
            .clamp(96.0, 168.0)
            .toDouble();
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: imageWidth,
              height: 128,
              child: _RecipeImage(
                recipe: recipe,
                borderRadius: const BorderRadiusDirectional.only(
                  topStart: Radius.circular(HoomiSpacing.radiusMd),
                  bottomStart: Radius.circular(HoomiSpacing.radiusMd),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: _RecipeDetails(
                  recipe: recipe,
                  coverage: coverage,
                  missing: missing,
                  presentation: presentation,
                  showReadinessLabel: true,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ReadinessPill extends StatelessWidget {
  const _ReadinessPill({required this.presentation, this.compact = false});

  final RecipeReadinessPresentation presentation;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      constraints: const BoxConstraints(minHeight: 28),
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: compact ? HoomiSpacing.xs : HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        // Opaque surface under the tint keeps the pill legible on photos.
        color: Color.alphaBlend(presentation.background, colors.surface),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(presentation.icon, size: 16, color: presentation.foreground),
          if (!compact) ...[
            const SizedBox(width: HoomiSpacing.xs),
            Flexible(
              child: Text(
                presentation.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: presentation.foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RecipeImage extends StatelessWidget {
  const _RecipeImage({
    required this.recipe,
    required this.borderRadius,
    this.badge,
    this.aspectRatio,
  });

  final RecipeOutSummary recipe;
  final BorderRadiusGeometry borderRadius;
  final Widget? badge;
  final double? aspectRatio;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final coverUrl = recipe.coverUrl;
    final image = ClipRRect(
      borderRadius: borderRadius,
      child: coverUrl != null && coverUrl.isNotEmpty
          ? HoomiNetworkImage(url: coverUrl, thumbWidth: 600, thumbQuality: 85)
          : ColoredBox(
              color: colors.surfaceAlt,
              child: Center(
                child: Icon(
                  Icons.restaurant_menu_rounded,
                  size: 36,
                  color: colors.inkMuted,
                ),
              ),
            ),
    );

    final stack = Stack(
      fit: StackFit.expand,
      children: [
        image,
        if (badge != null)
          PositionedDirectional(
            top: HoomiSpacing.xs,
            end: HoomiSpacing.xs,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 180),
              child: badge!,
            ),
          ),
      ],
    );

    if (aspectRatio == null) return stack;
    return AspectRatio(aspectRatio: aspectRatio!, child: stack);
  }
}

class _RecipeDetails extends StatelessWidget {
  const _RecipeDetails({
    required this.recipe,
    required this.coverage,
    required this.missing,
    required this.presentation,
    required this.showReadinessLabel,
  });

  final RecipeOutSummary recipe;
  final int coverage;
  final int missing;
  final RecipeReadinessPresentation presentation;
  final bool showReadinessLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          recipe.name,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (recipe.readiness != null) ...[
          const SizedBox(height: HoomiSpacing.sm),
          if (showReadinessLabel) ...[
            Row(
              children: [
                Icon(
                  presentation.icon,
                  size: 18,
                  color: presentation.foreground,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    presentation.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      color: presentation.foreground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.recipeCoverageLabel(coverage),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Flexible(
                child: Text(
                  l10n.recipeMissingLabel(missing),
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium?.copyWith(color: colors.inkSoft),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: coverage / 100,
              minHeight: 6,
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation<Color>(
                presentation.foreground,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
