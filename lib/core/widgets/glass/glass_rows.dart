import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_glass.dart';
import '../../../features/_shared/module_definitions.dart';
import 'glass_text.dart';

/// List row (`Row`, `hoomi-core.jsx:286`): min 56 high, 14 gap, title 16/700
/// (2 lines max, ellipsis), subtitle 14 inkSoft. [divider] draws a hair line
/// on top.
class HRow extends StatelessWidget {
  const HRow({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.divider = false,
  });

  final Widget? leading;
  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    Widget row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 14)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultTextStyle.merge(
                    style: hText(context, 16, weight: FontWeight.w700),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    child: title,
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: DefaultTextStyle.merge(
                        style: hText(context, 14, color: g.inkSoft),
                        child: subtitle!,
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 14), trailing!],
          ],
        ),
      ),
    );
    if (onTap != null) {
      row = Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          hoverColor: HoomiColors.oklch(0.5, 0.02, 0, 0.06),
          child: row,
        ),
      );
    }
    if (!divider) return row;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: g.hair)),
      ),
      child: row,
    );
  }
}

/// Gradient app tile (`ModIcon`, `hoomi-core.jsx:219`).
class ModIcon extends StatelessWidget {
  const ModIcon({
    super.key,
    required this.hue,
    required this.icon,
    this.size = 52,
  });

  /// Tile in [module]'s design hue and glyph.
  ModIcon.module(HoomiModule module, {super.key, this.size = 52})
    : hue = module.hue,
      icon = module.glyph;

  final double hue;
  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final r = math.min(size * 0.34, context.glass.radius * size / 52);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(r),
        gradient: LinearGradient(
          // CSS 150deg.
          begin: const Alignment(-0.5, -0.87),
          end: const Alignment(0.5, 0.87),
          colors: [
            HoomiColors.oklch(0.8, 0.13, hue),
            HoomiColors.oklch(0.6, 0.17, hue),
          ],
        ),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 12,
            color: HoomiColors.oklch(0.5, 0.15, hue, 0.28),
          ),
        ],
      ),
      child: Icon(
        icon,
        size: (size * 0.5).roundToDouble(),
        color: Colors.white,
      ),
    );
  }
}

/// Tinted square thumbnail (`Thumb`, `hoomi-core.jsx:300`).
class HThumb extends StatelessWidget {
  const HThumb({
    super.key,
    required this.icon,
    required this.hue,
    this.size = 52,
  });

  final IconData icon;
  final double hue;
  final double size;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final t = g.modTone(hue);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: t.bg,
        borderRadius: BorderRadius.circular(
          math.min(size * 0.3, g.radius * 0.7),
        ),
      ),
      child: Icon(icon, size: size * 0.48, color: t.fg),
    );
  }
}

/// Striped image placeholder (`Placeholder`, `hoomi-core.jsx:306`).
class HPlaceholder extends StatelessWidget {
  const HPlaceholder({
    super.key,
    required this.label,
    this.height = 200,
    this.radius,
  });

  final String label;
  final double height;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final a = g.dark
        ? HoomiColors.oklch(1, 0, 0, 0.06)
        : HoomiColors.oklch(0.5, 0.05, g.hue, 0.08);
    final b = g.dark
        ? HoomiColors.oklch(1, 0, 0, 0.02)
        : HoomiColors.oklch(0.5, 0.05, g.hue, 0.03);
    final r = BorderRadius.circular(radius ?? g.radius);
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: r,
        border: Border.all(color: g.hair),
      ),
      child: ClipRRect(
        borderRadius: r,
        child: CustomPaint(
          painter: _StripePainter(a, b),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: g.inkMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 135° stripes, 10 px each (`repeating-linear-gradient`).
class _StripePainter extends CustomPainter {
  _StripePainter(this.a, this.b);

  final Color a, b;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = b);
    final p = Paint()
      ..color = a
      ..strokeWidth = 10;
    // 20 px period measured perpendicular to the stripes.
    const step = 20 * math.sqrt2;
    for (var x = 0.0; x < size.width + size.height + step; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x - size.height, size.height), p);
    }
  }

  @override
  bool shouldRepaint(_StripePainter old) => old.a != a || old.b != b;
}
