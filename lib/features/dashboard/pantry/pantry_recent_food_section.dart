import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../food/ui/widgets/food_recent_items_section.dart';
import '../ui/widgets/dashboard_module_card.dart';
import '../data/dashboard_food_providers.dart';

/// The five most recently added food items.
class PantryRecentFoodSection extends ConsumerWidget {
  const PantryRecentFoodSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(dashboardRecentFoodProvider);

    Widget framed(Widget child) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          label: l10n.foodRecentItems,
          actionLabel: l10n.foodSeeAll,
          onAction: () => context.go(Routes.pantryFood_),
        ),
        child,
      ],
    );

    return async.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      loading: () => framed(const DashboardCardLoading()),
      error: (_, _) => framed(
        HoomiInlineErrorBanner(
          message: l10n.analyticsSectionError,
          retryLabel: l10n.commonRetry,
          onRetry: () => ref.invalidate(dashboardRecentFoodProvider),
        ),
      ),
      data: (page) {
        if (page.items.isEmpty) {
          return framed(
            DashboardCardMessage(
              icon: Icons.inventory_2_outlined,
              message: l10n.foodItemsEmpty,
              actionLabel: l10n.foodAddItem,
              onAction: () => context.push(Routes.pantryFoodNew_),
            ),
          );
        }
        return FoodRecentItemsSection(
          items: page.items,
          onSeeAll: () => context.go(Routes.pantryFood_),
          onOpenItem: (id) => context.push(Routes.pantryFoodDetail_(id: id)),
        );
      },
    );
  }
}
