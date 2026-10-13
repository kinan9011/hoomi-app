import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import 'subscription_list_enums.dart';

/// Pops `(key, asc)`. Tapping the current key flips the direction.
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
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: HoomiSpacing.lg,
              ),
              child: Semantics(
                header: true,
                child: Text(
                  l10n.subTrackerSortBy,
                  style: HoomiOneUi.title(context),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            for (final key in SubscriptionSortKey.values)
              ListTile(
                selected: currentKey == key,
                selectedColor: colors.accent,
                contentPadding: const EdgeInsetsDirectional.symmetric(
                  horizontal: HoomiSpacing.lg,
                ),
                title: Text(subscriptionSortLabel(l10n, key)),
                trailing: currentKey == key
                    ? Icon(
                        currentAsc ? Icons.arrow_upward : Icons.arrow_downward,
                        size: 20,
                      )
                    : null,
                onTap: () {
                  final newAsc = currentKey == key ? !currentAsc : true;
                  Navigator.pop(context, (key: key, asc: newAsc));
                },
              ),
          ],
        ),
      ),
    );
  }
}
