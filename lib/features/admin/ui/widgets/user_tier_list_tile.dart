import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/user_subscriptions_controller.dart';
import '../../models/admin_models.dart';

class UserTierListTile extends ConsumerStatefulWidget {
  const UserTierListTile({
    super.key,
    required this.userSub,
    required this.tiers,
  });

  final UserSubscription userSub;
  final List<AdminSubscriptionTier> tiers;

  @override
  ConsumerState<UserTierListTile> createState() => _UserTierListTileState();
}

class _UserTierListTileState extends ConsumerState<UserTierListTile> {
  bool _isAssigning = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final selected = ref.watch(
      userSubscriptionsControllerProvider.select(
        (state) => state.selectedUserIds.contains(widget.userSub.userId),
      ),
    );
    final tierExists = widget.tiers.any(
      (tier) => tier.id == widget.userSub.tierId,
    );

    return CheckboxListTile(
      value: selected,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      onChanged: _isAssigning
          ? null
          : (_) => ref
                .read(userSubscriptionsControllerProvider.notifier)
                .toggleSelect(widget.userSub.userId),
      title: Text(
        widget.userSub.userEmail,
        style: HoomiOneUi.mainList(context),
      ),
      subtitle: Padding(
        padding: const EdgeInsetsDirectional.only(top: 8, bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.userSub.tierName,
              style: HoomiOneUi.subList(
                context,
              )?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            if (widget.tiers.isNotEmpty) ...[
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: tierExists ? widget.userSub.tierId : null,
                decoration: InputDecoration(
                  labelText: l10n.adminAssignTier,
                  suffixIcon: _isAssigning
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : null,
                ),
                items: widget.tiers
                    .map(
                      (tier) => DropdownMenuItem(
                        value: tier.id,
                        child: Text(tier.name),
                      ),
                    )
                    .toList(),
                onChanged: _isAssigning ? null : _assignTier,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _assignTier(String? tierId) async {
    if (tierId == null || _isAssigning) return;
    setState(() => _isAssigning = true);
    try {
      await ref
          .read(userSubscriptionsControllerProvider.notifier)
          .assignTier(widget.userSub.userId, tierId);
    } finally {
      if (mounted) setState(() => _isAssigning = false);
    }
  }
}
