import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../controllers/user_subscriptions_controller.dart';
import '../../models/admin_models.dart';

class UserTierListTile extends ConsumerWidget {
  const UserTierListTile({
    super.key,
    required this.userSub,
    required this.tiers,
  });

  final UserSubscription userSub;
  final List<AdminSubscriptionTier> tiers;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(userSubscriptionsControllerProvider);

    // Guard: only set value when tierId exists in tiers list (T-27-06-03)
    final tierValueInList = tiers.any((t) => t.id == userSub.tierId);
    final dropdownValue = tierValueInList ? userSub.tierId : null;

    return CheckboxListTile(
      value: state.selectedUserIds.contains(userSub.userId),
      onChanged: (_) => ref
          .read(userSubscriptionsControllerProvider.notifier)
          .toggleSelect(userSub.userId),
      title: Text(
        userSub.userEmail,
        style: theme.textTheme.bodyLarge,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
      subtitle: Text(
        userSub.tierName,
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      secondary: tiers.isEmpty
          ? null
          : DropdownButton<String>(
              value: dropdownValue,
              hint: Text(l10n.adminAssignTier),
              items: tiers
                  .map(
                    (t) => DropdownMenuItem<String>(
                      value: t.id,
                      child: Text(t.name),
                    ),
                  )
                  .toList(),
              onChanged: (tierId) {
                if (tierId != null) {
                  ref
                      .read(userSubscriptionsControllerProvider.notifier)
                      .assignTier(userSub.userId, tierId);
                }
              },
            ),
    );
  }
}
