import 'package:flutter/material.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/hoomi_card.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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

  String _readinessLabel(AppLocalizations l10n) {
    switch (recipe.readiness?.status) {
      case RecipeReadinessStatus.ready:
        return l10n.recipeReadinessReady;
      case RecipeReadinessStatus.partial:
        return l10n.recipeReadinessPartial;
      case RecipeReadinessStatus.missing:
        return l10n.recipeReadinessMissing;
      case RecipeReadinessStatus.needsLinking:
        return l10n.recipeReadinessNeedsLinking;
      default:
        return '';
    }
  }

  IconData _readinessIcon() {
    switch (recipe.readiness?.status) {
      case RecipeReadinessStatus.ready:
        return Icons.check_circle_outline;
      case RecipeReadinessStatus.partial:
        return Icons.timelapse_outlined;
      case RecipeReadinessStatus.missing:
        return Icons.error_outline;
      case RecipeReadinessStatus.needsLinking:
        return Icons.link_off_outlined;
      default:
        return Icons.info_outline;
    }
  }

  Color _readinessBackground(HoomiColors colors) {
    switch (recipe.readiness?.status) {
      case RecipeReadinessStatus.ready:
        return colors.success.withValues(alpha: 0.12);
      case RecipeReadinessStatus.partial:
        return colors.warning.withValues(alpha: 0.12);
      case RecipeReadinessStatus.missing:
        return colors.danger.withValues(alpha: 0.12);
      case RecipeReadinessStatus.needsLinking:
        return colors.info.withValues(alpha: 0.12);
      default:
        return colors.surfaceAlt;
    }
  }

  Color _readinessForeground(HoomiColors colors) {
    switch (recipe.readiness?.status) {
      case RecipeReadinessStatus.ready:
        return colors.success;
      case RecipeReadinessStatus.partial:
        return colors.warning;
      case RecipeReadinessStatus.missing:
        return colors.danger;
      case RecipeReadinessStatus.needsLinking:
        return colors.info;
      default:
        return colors.inkSoft;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final readiness = recipe.readiness;
    final coverage = readiness?.coveragePercent.round() ?? 0;
    final missing = readiness?.missingCount ?? 0;
    final semanticsLabel = readiness == null
        ? l10n.recipeCardSemanticsWithoutReadiness(recipe.name)
        : l10n.recipeCardSemantics(
            recipe.name,
            _readinessLabel(l10n),
            l10n.recipeCoverageLabel(coverage),
            l10n.recipeMissingLabel(missing),
          );

    return Semantics(
      button: true,
      label: semanticsLabel,
      excludeSemantics: true,
      child: HoomiCard(
        onTap: onTap,
        child: isListLayout
            ? _buildListCard(context, coverage, missing)
            : _buildGridCard(context, coverage, missing),
      ),
    );
  }

  Widget _buildGridCard(BuildContext context, int coverage, int missing) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _RecipeImage(
          recipe: recipe,
          badge: recipe.readiness == null
              ? null
              : _buildReadinessBadge(
                  context,
                  compact: MediaQuery.textScalerOf(context).scale(1) > 1.4,
                ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(HoomiSpacing.radiusMd),
            topRight: Radius.circular(HoomiSpacing.radiusMd),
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
              readinessLabel: _readinessLabel(AppLocalizations.of(context)!),
              readinessIcon: _readinessIcon(),
              readinessColor: _readinessForeground(
                Theme.of(context).extension<HoomiColors>()!,
              ),
              showReadinessLabel: false,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildListCard(BuildContext context, int coverage, int missing) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageWidth = (constraints.maxWidth * 0.32)
            .clamp(112.0, 168.0)
            .toDouble();
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: imageWidth,
              height: 152,
              child: _RecipeImage(
                recipe: recipe,
                badge: recipe.readiness == null
                    ? null
                    : _buildReadinessBadge(context, compact: true),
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
                  readinessLabel: _readinessLabel(
                    AppLocalizations.of(context)!,
                  ),
                  readinessIcon: _readinessIcon(),
                  readinessColor: _readinessForeground(
                    Theme.of(context).extension<HoomiColors>()!,
                  ),
                  showReadinessLabel: true,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildReadinessBadge(BuildContext context, {bool compact = false}) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final foreground = _readinessForeground(colors);
    return Container(
      constraints: const BoxConstraints(minHeight: 32),
      padding: EdgeInsets.symmetric(
        horizontal: compact ? HoomiSpacing.xs : HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: _readinessBackground(colors),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_readinessIcon(), size: 16, color: foreground),
          if (!compact) ...[
            const SizedBox(width: HoomiSpacing.xs),
            Flexible(
              child: Text(
                _readinessLabel(AppLocalizations.of(context)!),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: foreground,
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
    final image = ClipRRect(
      borderRadius: borderRadius,
      child: recipe.coverUrl != null
          ? HoomiNetworkImage(
              url: recipe.coverUrl!,
              thumbWidth: 600,
              thumbQuality: 85,
            )
          : ColoredBox(
              color: colors.surfaceAlt,
              child: Center(
                child: Icon(
                  Icons.menu_book_outlined,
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
    required this.readinessLabel,
    required this.readinessIcon,
    required this.readinessColor,
    required this.showReadinessLabel,
  });

  final RecipeOutSummary recipe;
  final int coverage;
  final int missing;
  final String readinessLabel;
  final IconData readinessIcon;
  final Color readinessColor;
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
                Icon(readinessIcon, size: 18, color: readinessColor),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    readinessLabel,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      color: readinessColor,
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
                  maxLines: 2,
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
                  maxLines: 2,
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
              value: (coverage / 100).clamp(0.0, 1.0).toDouble(),
              minHeight: 6,
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation<Color>(readinessColor),
              semanticsLabel: l10n.recipeCoverageLabel(coverage),
            ),
          ),
        ],
      ],
    );
  }
}
