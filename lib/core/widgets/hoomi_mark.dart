import 'package:flutter/material.dart';

import '../theme/hoomi_colors.dart';

/// HoomiMark — the Hoomi brand logo widget.
///
/// Renders a rounded container in [accentSoft] with a [home_rounded] icon
/// tinted in [accent] color. Size defaults to 48×48 logical pixels.
///
/// Usage:
/// ```dart
/// const HoomiMark(size: 48)
/// ```
class HoomiMark extends StatelessWidget {
  const HoomiMark({super.key, this.size = 48.0});

  /// The width and height of the container in logical pixels.
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Center(
        child: Icon(
          Icons.home_rounded,
          color: colors.accent,
          size: size * 0.56,
        ),
      ),
    );
  }
}
