import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/subscription_tiers_controller.dart';
import '../../models/admin_models.dart';

class TierListTile extends ConsumerWidget {
  const TierListTile({super.key, required this.tier, required this.onEdit});

  final AdminSubscriptionTier tier;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;
    final isDeleting = ref.watch(
      subscriptionTiersControllerProvider.select(
        (state) => state.deletingId == tier.id,
      ),
    );
    final price = NumberFormat.currency(
      locale: l10n.localeName,
      symbol: r'$',
      decimalDigits: 2,
    ).format(tier.price);

    return ListTile(
      leading: Icon(Icons.layers_outlined, color: colorScheme.primary),
      title: Text(tier.name, style: theme.textTheme.bodyLarge),
      subtitle: Text(
        l10n.adminTierMonthlyPrice(price),
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      onTap: onEdit,
      trailing: isDeleting
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : PopupMenuButton<String>(
              tooltip: l10n.moreOptions,
              icon: const Icon(Icons.more_vert),
              onSelected: (value) => _onAction(
                context,
                ref,
                l10n,
                hoomiColors,
                colorScheme,
                value,
              ),
              itemBuilder: (_) => _buildItems(l10n, hoomiColors, colorScheme),
            ),
    );
  }

  List<PopupMenuEntry<String>> _buildItems(
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme,
  ) {
    final dangerColor = hoomiColors?.danger ?? colorScheme.error;
    return [
      PopupMenuItem<String>(
        value: 'edit',
        child: Row(
          children: [
            const Icon(Icons.edit_outlined),
            const SizedBox(width: 8),
            Text(l10n.adminEditTier),
          ],
        ),
      ),
      PopupMenuItem<String>(
        value: 'delete',
        child: Row(
          children: [
            Icon(Icons.delete_outline, color: dangerColor),
            const SizedBox(width: 8),
            Text(l10n.adminDeleteTier, style: TextStyle(color: dangerColor)),
          ],
        ),
      ),
    ];
  }

  Future<void> _onAction(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme,
    String value,
  ) async {
    switch (value) {
      case 'edit':
        onEdit();
      case 'delete':
        final confirmed = await _showDeleteConfirm(
          context,
          l10n,
          hoomiColors,
          colorScheme,
        );
        if (confirmed == true && context.mounted) {
          await ref
              .read(subscriptionTiersControllerProvider.notifier)
              .deleteTier(tier.id);
        }
    }
  }

  Future<bool?> _showDeleteConfirm(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme,
  ) {
    final dangerColor = hoomiColors?.danger ?? colorScheme.error;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminDeleteTier),
        content: Text(l10n.adminDeleteTierConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: dangerColor),
            child: Text(l10n.adminDelete),
          ),
        ],
      ),
    );
  }
}
