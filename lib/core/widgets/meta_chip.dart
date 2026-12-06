import 'package:flutter/material.dart';

import '../theme/hoomi_colors.dart';
import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';

/// Glass tone for a caller colour: the theme's semantic colours map to the
/// matching [HTone], accent / primary to the accent pair, any other hue to
/// that hue's module tone. Greys (and `null`) return `null` = neutral pill.
HoomiTone? _toneFor(BuildContext context, Color? color) {
  if (color == null) return null;
  final theme = Theme.of(context);
  final g = context.glass;
  final c = theme.extension<HoomiColors>();
  final cs = theme.colorScheme;
  if (color == c?.danger || color == cs.error) return g.tone(HTone.danger);
  if (color == c?.warning) return g.tone(HTone.warn);
  if (color == c?.success) return g.tone(HTone.ok);
  if (color == c?.info) return g.tone(HTone.info);
  if (color == c?.accent || color == cs.primary || color == g.accent) {
    return HoomiTone(g.accentText, g.accentSoft);
  }
  if (HSLColor.fromColor(color).saturation < 0.12) return null;
  return g.modTone(HoomiColors.hueOf(color));
}

/// Pill body shared by [HoomiMetaChip] and [HoomiStatusPill] (`Pill`,
/// `hoomi-core.jsx:213`).
class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.icon,
    required this.fg,
    required this.bg,
    required this.border,
    required this.weight,
  });

  final String label;
  final IconData? icon;
  final Color fg;
  final Color bg;
  final Color? border;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(icon == null ? 10 : 8, 4, 10, 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: border == null ? null : Border.all(color: border!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: fg),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 12.5, weight: weight, color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact icon-and-label metadata used by cards, rows, and detail headers.
class HoomiMetaChip extends StatelessWidget {
  const HoomiMetaChip({
    super.key,
    required this.icon,
    required this.label,
    this.color,
    this.muted = false,
    this.maxWidth = 280,
  });

  final IconData icon;
  final String label;
  final Color? color;
  final bool muted;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final tone = _toneFor(context, color);
    final fg = tone?.fg ?? g.inkSoft;
    final pill = _Pill(
      label: label,
      icon: icon,
      fg: muted ? fg.withValues(alpha: 0.7) : fg,
      bg: tone?.bg ?? g.field,
      border: tone == null ? g.hair : null,
      weight: FontWeight.w600,
    );
    if (maxWidth == null) return pill;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth!),
      child: pill,
    );
  }
}

/// Compact semantic status label with an optional leading icon.
///
/// [color] picks the glass tone; explicit [foreground] / [background] win
/// over it.
class HoomiStatusPill extends StatelessWidget {
  const HoomiStatusPill({
    super.key,
    required this.label,
    this.icon,
    this.color,
    this.foreground,
    this.background,
  });

  final String label;
  final IconData? icon;
  final Color? color;
  final Color? foreground;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final tone = _toneFor(context, color);
    final neutral = tone == null && background == null;
    return _Pill(
      label: label,
      icon: icon,
      fg: foreground ?? tone?.fg ?? g.inkSoft,
      bg: background ?? tone?.bg ?? g.field,
      border: neutral ? g.hair : null,
      weight: FontWeight.w700,
    );
  }
}
