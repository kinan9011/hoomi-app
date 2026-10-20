import 'package:flutter/material.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_readiness_badge.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Grid tile height for [RecipeCard] at the effective text scale (system
/// scale × the app's text size): 10 padding, 104 photo, two name lines, the
/// status pill and the 44 px "Add to list" button.
double recipeGridCardExtent(double textScale) => 216 + 60 * textScale;

/// Recipe tile (`hoomi-screens3.jsx:98-104`): photo, name, then what the
/// pantry says — "Missing N" with "Add to list", or "Ready to cook".
///
/// [showPantry] is false when no pantry module is usable; the readiness
/// pill and the add action are hidden then. [onAddToList] null hides the
/// button (e.g. shopping is off).
class RecipeCard extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
    this.isListLayout = false,
    this.showPantry = true,
    this.onAddToList,
  });

  final RecipeOutSummary recipe;
  final VoidCallback onTap;
  final bool isListLayout;
  final bool showPantry;
  final VoidCallback? onAddToList;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final g = context.glass;
    final readiness = showPantry ? recipe.readiness : null;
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

    final name = Text(
      recipe.name,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: hText(context, 15.5, weight: FontWeight.w800, height: 1.25),
    );
    final Widget? pill = readiness == null
        ? null
        : missing > 0
        ? HPill(
            tone: HTone.warn,
            icon: Icons.shopping_basket_rounded,
            label: l10n.recipeListMissingCount(missing),
          )
        : HPill(
            tone: switch (readiness.status) {
              RecipeReadinessStatus.ready => HTone.ok,
              RecipeReadinessStatus.missing => HTone.danger,
              RecipeReadinessStatus.partial => HTone.warn,
              RecipeReadinessStatus.needsLinking => HTone.info,
            },
            icon: readiness.status == RecipeReadinessStatus.ready
                ? Icons.check_circle_rounded
                : presentation.icon,
            label: presentation.label,
          );
    // The card's tap node takes this label; the add button below stays its
    // own node so screen readers can reach it.
    final labelled = Semantics(
      label: semanticsLabel,
      child: ExcludeSemantics(child: name),
    );
    final add = missing > 0 && onAddToList != null
        ? Semantics(
            container: true,
            child: SizedBox(
              height: 44,
              child: HButton.tonal(
                small: true,
                full: true,
                label: l10n.recipeListAddToList,
                onPressed: onAddToList,
              ),
            ),
          )
        : null;
    final radius = (g.radius - 8).clamp(6.0, 999.0);

    final Widget body;
    if (isListLayout) {
      body = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: SizedBox.square(
              dimension: 84,
              child: _Photo(recipe: recipe, height: 84, radius: radius),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                labelled,
                if (pill != null) ...[
                  const SizedBox(height: 8),
                  ExcludeSemantics(child: pill),
                ],
                if (add != null) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: add,
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExcludeSemantics(
            child: _Photo(recipe: recipe, height: 104, radius: radius),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(2, 10, 2, 8),
            child: labelled,
          ),
          const Spacer(),
          if (pill != null)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ExcludeSemantics(child: pill),
            ),
          if (add != null) ...[const SizedBox(height: 8), add],
        ],
      );
    }

    return GlassCard(
      padding: const EdgeInsets.all(10),
      onTap: onTap,
      child: body,
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({
    required this.recipe,
    required this.height,
    required this.radius,
  });

  final RecipeOutSummary recipe;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final coverUrl = recipe.coverUrl;
    if (coverUrl == null || coverUrl.isEmpty) {
      return HPlaceholder(
        label: AppLocalizations.of(context)!.recipeListFoodPhoto,
        height: height,
        radius: radius,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        child: HoomiNetworkImage(
          url: coverUrl,
          thumbWidth: 600,
          thumbQuality: 85,
        ),
      ),
    );
  }
}
