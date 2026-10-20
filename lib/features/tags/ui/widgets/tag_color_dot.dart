import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../models/tag_models.dart';

/// Parses a tag's `#RRGGBB` color; null when unset or malformed.
Color? parseTagColor(String hex) {
  if (!isValidTagHexColor(hex)) return null;
  return Color(int.parse(hex.trim().substring(1), radix: 16) | 0xFF000000);
}

/// The tag's identity square (`TagsScreen`, `hoomi-screens3.jsx:278`): a
/// rounded tile toned from the tag colour's hue with a filled `sell` glyph;
/// accent soft when the tag has no colour.
class TagToneIcon extends StatelessWidget {
  const TagToneIcon({super.key, required this.color, this.size = 44});

  final String color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final parsed = parseTagColor(color);
    final tone = parsed == null ? null : g.modTone(HoomiColors.hueOf(parsed));
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: tone?.bg ?? g.accentSoft,
          borderRadius: BorderRadius.circular(size * 14 / 44),
        ),
        child: Icon(
          Icons.sell_rounded,
          size: size * 0.5,
          color: tone?.fg ?? g.accentText,
        ),
      ),
    );
  }
}
