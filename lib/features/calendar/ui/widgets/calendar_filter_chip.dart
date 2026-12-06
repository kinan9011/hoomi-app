import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';

/// Legend + filter chip: [HChip]'s look with the source's hue dot in front,
/// so the chips explain the month-grid dots. 44 high for the tap target
/// ([HChip] is 40).
class CalendarFilterChip extends StatelessWidget {
  const CalendarFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.dotColor,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? dotColor;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final pill = BorderRadius.circular(999);
    final fg = selected ? g.accentInk : g.ink;
    return Semantics(
      button: true,
      selected: selected,
      child: Pressable(
        onTap: onTap,
        borderRadius: pill,
        child: GlassSurface(
          decoration: selected
              ? BoxDecoration(color: g.accent, borderRadius: pill)
              : g.card(radius: 999).copyWith(boxShadow: const []),
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (dotColor case final dot?) ...[
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: dot,
                      shape: BoxShape.circle,
                      // Keeps the dot visible on the accent fill.
                      border: selected
                          ? Border.all(color: g.accentInk, width: 1.5)
                          : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(
                      context,
                      14,
                      weight: FontWeight.w600,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
