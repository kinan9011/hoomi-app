import 'package:flutter/material.dart';

import '../theme/hoomi_colors.dart';
import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';

/// Shortcut tile: a glass card with a [ModIcon] in the caller [color]'s hue
/// over a two-line label.
class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    // Greys have no hue; use the accent hue instead of red (hue 0).
    final hue = HSLColor.fromColor(color).saturation < 0.12
        ? g.hue
        : HoomiColors.hueOf(color);
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ExcludeSemantics(
            child: ModIcon(hue: hue, icon: icon, size: 44),
          ),
          const SizedBox(height: 8),
          Flexible(
            child: Text(
              label,
              style: hText(context, 13, weight: FontWeight.w700),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
