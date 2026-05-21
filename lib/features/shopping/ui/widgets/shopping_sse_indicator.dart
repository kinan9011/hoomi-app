import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';

class ShoppingSSEIndicator extends StatelessWidget {
  const ShoppingSSEIndicator({
    super.key,
    required this.isSseConnected,
  });

  final bool isSseConnected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Semantics(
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
          isSseConnected ? 'Live' : 'Connecting',
          style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
        ),
        backgroundColor: colors.surfaceAlt,
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xs),
      ),
    );
  }
}
