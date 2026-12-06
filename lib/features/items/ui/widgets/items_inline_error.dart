import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';

/// Danger banner in the `HBanner` look with a full-size retry button (the
/// banner's own small action is under the 48 dp tap target).
class ItemsInlineError extends StatelessWidget {
  const ItemsInlineError({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final t = g.danger;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.bg,
        borderRadius: BorderRadius.circular(g.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline_rounded, color: t.fg),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: hText(context, 14.5, weight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: HButton.glass(label: retryLabel, onPressed: onRetry),
          ),
        ],
      ),
    );
  }
}
