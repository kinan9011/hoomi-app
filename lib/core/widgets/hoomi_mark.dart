import 'package:flutter/material.dart';

import '../theme/hoomi_colors.dart';

/// HoomiMark — the Hoomi brand logo widget.
///
/// The logo image on a white (light) / translucent white (dark) rounded
/// square (`hoomi-core.jsx:431`: 44 px, radius 14, padding 4 — scaled to
/// [size]). Size defaults to 48×48 logical pixels.
///
/// Usage:
/// ```dart
/// const HoomiMark(size: 48)
/// ```
class HoomiMark extends StatelessWidget {
  const HoomiMark({super.key, this.size = 48.0});

  /// The width and height of the container in logical pixels.
  final double size;

  static const String asset = 'assets/branding/hoomi_logo.png';

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final dpr = MediaQuery.maybeDevicePixelRatioOf(context) ?? 1;
    final inner = size * 40 / 44;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 4 / 44),
      decoration: BoxDecoration(
        color: dark ? HoomiColors.oklch(1, 0, 0, 0.08) : Colors.white,
        borderRadius: BorderRadius.circular(size * 14 / 44),
      ),
      child: Image.asset(
        asset,
        fit: BoxFit.contain,
        excludeFromSemantics: true,
        filterQuality: FilterQuality.medium,
        cacheWidth: (inner * dpr).ceil(),
        errorBuilder: (context, _, _) => Icon(
          Icons.home_rounded,
          size: size * 0.56,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
