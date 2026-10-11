import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'subscription_list_enums.dart';

class SubscriptionSortSheet extends StatelessWidget {
  const SubscriptionSortSheet({
    super.key,
    required this.currentKey,
    required this.currentAsc,
  });

  final SubscriptionSortKey currentKey;
  final bool currentAsc;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
              child: Text(
                l10n.subTrackerSortBy,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            for (final key in SubscriptionSortKey.values)
              ListTile(
                title: Text(
                  subscriptionSortLabel(l10n, key),
                  style: TextStyle(
                    fontWeight: currentKey == key ? FontWeight.w600 : null,
                  ),
                ),
                trailing: currentKey == key
                    ? Icon(
                        currentAsc ? Icons.arrow_upward : Icons.arrow_downward,
                        color: colors.accent,
                        size: 20,
                      )
                    : null,
                onTap: () {
                  final newAsc = currentKey == key ? !currentAsc : true;
                  Navigator.pop(context, (key: key, asc: newAsc));
                },
              ),
            const SizedBox(height: HoomiSpacing.md),
          ],
        ),
      ),
    );
  }
}
