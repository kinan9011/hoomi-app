import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../../recipes/data/recipe_list_controller.dart';
import '../../recipes/models/recipe_models.dart';
import '../../recipes/ui/widgets/recipe_readiness_badge.dart';
import '../ui/widgets/dashboard_module_card.dart';

class ActiveRecipesWidget extends ConsumerWidget {
  const ActiveRecipesWidget({super.key});

  static const _maxShown = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    // The picker provider is the unfiltered list: the main recipes provider
    // carries the Recipes screen's search/filters, which must not leak here.
    final state = ref.watch(recipePickerControllerProvider);
    final recipes = state.recipes.take(_maxShown).toList(growable: false);

    final Widget body;
    if (recipes.isEmpty &&
        (state.status == RecipeListStatus.initial ||
            state.status == RecipeListStatus.loading)) {
      body = const DashboardCardLoading();
    } else if (recipes.isEmpty && state.status == RecipeListStatus.failure) {
      body = HoomiInlineErrorBanner(
        message: l10n.analyticsSectionError,
        retryLabel: l10n.commonRetry,
        onRetry: () =>
            ref.read(recipePickerControllerProvider.notifier).retry(),
      );
    } else if (recipes.isEmpty) {
      body = DashboardCardMessage(
        icon: Icons.menu_book_outlined,
        message: l10n.recipeListEmpty,
        actionLabel: l10n.recipeListEmptyCta,
        onAction: () => context.push(Routes.recipesNew_),
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final recipe in recipes)
            _RecipeRow(
              recipe: recipe,
              onTap: () => context.push(Routes.recipesDetail_(id: recipe.id)),
            ),
        ],
      );
    }

    return DashboardModuleCard(
      icon: Icons.menu_book_outlined,
      title: l10n.recipesTitle,
      actionLabel: l10n.dashboardSeeAll,
      onAction: () => context.go(Routes.recipesRoot_),
      child: body,
    );
  }
}

class _RecipeRow extends StatelessWidget {
  const _RecipeRow({required this.recipe, required this.onTap});

  final RecipeOutSummary recipe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final readiness = recipe.readiness;
    final presentation = readiness == null
        ? null
        : RecipeReadinessPresentation.of(readiness.status, colors, l10n);
    final readinessText = readiness == null || readiness.requiredCount == 0
        ? null
        : '${presentation!.label} · '
              '${readiness.availableCount}/${readiness.requiredCount}';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      minVerticalPadding: HoomiSpacing.xs,
      leading: ExcludeSemantics(
        child: Icon(
          presentation?.icon ?? Icons.menu_book_outlined,
          color: presentation?.foreground ?? colors.inkMuted,
        ),
      ),
      title: Text(
        recipe.name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: readinessText == null
          ? null
          : Text(
              readinessText,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
      trailing: Icon(Icons.chevron_right, color: colors.inkMuted),
      onTap: onTap,
    );
  }
}
