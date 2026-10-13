import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_analytics_controller.dart';
import '../../models/shopping_models.dart';

/// "In season now: …" hint built from the seasonal analytics endpoint.
class ShoppingDetailSeasonalBanner extends ConsumerWidget {
  const ShoppingDetailSeasonalBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seasonal = ref.watch(seasonalProvider(DateTime.now().month));
    final suggestions =
        seasonal.value?.suggestions.take(3).toList() ?? const <SeasonalItem>[];
    if (suggestions.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(HoomiSpacing.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.eco_outlined,
                color: theme.colorScheme.onSecondaryContainer,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.shoppingSeasonalInSeason(
                    suggestions.map((item) => item.name).join(', '),
                  ),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One "Shop at …" shortcut per saved store; opens the aisle-sorted
/// trip directly for that store.
class ShoppingDetailShopAtStoreButtons extends StatelessWidget {
  const ShoppingDetailShopAtStoreButtons({
    super.key,
    required this.listId,
    required this.stores,
  });

  final String listId;
  final List<StoreOut> stores;

  @override
  Widget build(BuildContext context) {
    if (stores.isEmpty || listId.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Wrap(
        spacing: HoomiSpacing.xs,
        runSpacing: HoomiSpacing.xs,
        children: [
          for (final store in stores)
            OutlinedButton.icon(
              icon: const Icon(Icons.storefront_outlined, size: 18),
              label: Text(
                l10n.shoppingShopAtStore(store.name),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onPressed: () => context.push(
                '${Routes.shoppingListTrip_(id: listId)}?storeId='
                '${Uri.encodeComponent(store.id)}',
              ),
            ),
        ],
      ),
    );
  }
}

/// Shown above loaded data when the latest refresh failed.
class ShoppingDetailStaleDataBanner extends StatelessWidget {
  const ShoppingDetailStaleDataBanner({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        HoomiSpacing.xs,
      ),
      child: Material(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xs,
            HoomiSpacing.xs,
            HoomiSpacing.xs,
          ),
          child: Row(
            children: [
              Icon(
                Icons.cloud_off_outlined,
                color: theme.colorScheme.onErrorContainer,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.shoppingDetailShowingCachedData,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onErrorContainer,
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: theme.colorScheme.onErrorContainer,
                ),
                onPressed: onRetry,
                child: Text(l10n.shoppingRetry),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
