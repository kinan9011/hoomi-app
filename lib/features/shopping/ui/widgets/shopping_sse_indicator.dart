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
    final statusLabel = isSseConnected
        ? l10n.shoppingSseLive
        : l10n.shoppingSseConnecting;
    final semanticsLabel = isSseConnected
        ? l10n.shoppingSseStatusLive
        : l10n.shoppingSseStatusConnecting;

    return Semantics(
      container: true,
      label: semanticsLabel,
      child: ExcludeSemantics(
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: [
            if (isSseConnected && connectedUsers > 1)
              Tooltip(
                message: l10n.shoppingSseOnline(connectedUsers),
                child: Chip(
                  avatar: Icon(
                    Icons.group_outlined,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  label: Text(l10n.shoppingSseOnline(connectedUsers)),
                  backgroundColor: theme.colorScheme.primaryContainer,
                  labelStyle: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            Tooltip(
              message: semanticsLabel,
              child: Chip(
                avatar: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: isSseConnected ? colors.success : colors.inkMuted,
                    shape: BoxShape.circle,
                  ),
                ),
                label: Text(statusLabel),
                backgroundColor: theme.colorScheme.surfaceContainerHigh,
                labelStyle: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
                visualDensity: VisualDensity.compact,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
