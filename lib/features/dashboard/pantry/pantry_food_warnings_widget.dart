import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../food/ui/widgets/food_warning_banner.dart';
import '../data/dashboard_food_providers.dart';

/// Active food safety warnings (recalls). Renders nothing when there are none
/// or while loading — it is an alert, not a section.
class PantryFoodWarningsWidget extends ConsumerWidget {
  const PantryFoodWarningsWidget({super.key});

  static const _maxShown = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final warnings =
        ref.watch(dashboardFoodWarningsProvider).valueOrNull ?? const [];
    if (warnings.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FoodWarningBanner(warnings: warnings.take(_maxShown).toList()),
        if (warnings.length > _maxShown)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(top: HoomiSpacing.xs),
              child: TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: () => context.go(Routes.pantryFood_),
                child: Text(l10n.foodWarningViewAll(warnings.length)),
              ),
            ),
          ),
      ],
    );
  }
}
