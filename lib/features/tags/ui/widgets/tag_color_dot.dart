import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../models/tag_models.dart';

/// Parses a tag's `#RRGGBB` color; null when unset or malformed.
Color? parseTagColor(String hex) {
  if (!isValidTagHexColor(hex)) return null;
  return Color(int.parse(hex.trim().substring(1), radix: 16) | 0xFF000000);
}

/// Decorative swatch for a tag. A tag without a color gets an outlined dot
/// so it never renders invisible against the surface.
class TagColorDot extends StatelessWidget {
  const TagColorDot({super.key, required this.color, this.size = 16});

  final String color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final parsed = parseTagColor(color);
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: parsed ?? colors.surfaceAlt,
          shape: BoxShape.circle,
          border: Border.all(color: colors.hairline),
        ),
      ),
    );
  }
}
