import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class ShoppingSSEIndicator extends StatelessWidget {
  const ShoppingSSEIndicator({
    super.key,
    required this.isSseConnected,
    this.connectedUsers = 1,
  });

  final bool isSseConnected;
  final int connectedUsers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final showOnlineCount = isSseConnected && connectedUsers > 1;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showOnlineCount)
          Padding(
            padding: const EdgeInsets.only(right: HoomiSpacing.xs),
            child: Semantics(
              label: l10n.shoppingSseOnline(connectedUsers),
              child: Chip(
                avatar: Icon(
                  Icons.group_outlined,
                  size: 14,
                  color: colors.accent,
                ),
                label: Text(
                  l10n.shoppingSseOnline(connectedUsers),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                backgroundColor: colors.surfaceAlt,
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.xs,
                ),
                visualDensity: VisualDensity.compact,
              ),
            ),
          ),
        Semantics(
          label: isSseConnected ? 'SSE status: live' : 'SSE status: connecting',
          child: Chip(
            avatar: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: isSseConnected ? Colors.green : Colors.grey,
                shape: BoxShape.circle,
              ),
            ),
            label: Text(
              isSseConnected
                  ? l10n.shoppingSseLive
                  : l10n.shoppingSseConnecting,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            backgroundColor: colors.surfaceAlt,
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xs),
          ),
        ),
      ],
    );
  }
}
