import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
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
    final g = context.glass;
    // Shown in a [showGlassSheet] frame (title + close come from it).
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final key in SubscriptionSortKey.values)
          Semantics(
            selected: currentKey == key,
            child: HRow(
              title: Text(
                subscriptionSortLabel(l10n, key),
                style: currentKey == key
                    ? hText(
                        context,
                        15.5,
                        weight: FontWeight.w700,
                        color: g.accentText,
                      )
                    : null,
              ),
              trailing: currentKey == key
                  ? Icon(
                      currentAsc
                          ? Icons.arrow_upward_rounded
                          : Icons.arrow_downward_rounded,
                      size: 20,
                      color: g.accentText,
                    )
                  : null,
              onTap: () {
                final newAsc = currentKey == key ? !currentAsc : true;
                Navigator.pop(context, (key: key, asc: newAsc));
              },
            ),
          ),
      ],
    );
  }
}
