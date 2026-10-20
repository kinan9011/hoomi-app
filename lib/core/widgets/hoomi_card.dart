import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../theme/appearance_notifier.dart';
import '../theme/glass_options.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_glass.dart';
import '../theme/hoomi_spacing.dart';
import 'glass/glass.dart';

export '../theme/glass_options.dart' show HoomiCardStyle;

/// Content card on the glass design (`Glass`, `hoomi-core.jsx:173`).
///
/// The default [style] ([HoomiCardStyle.glass]) follows the user's card
/// style from Look & feel; [HoomiCardStyle.solid] / [HoomiCardStyle.outline]
/// force that surface regardless of the setting. Padding defaults to the
/// density's card padding.
class HoomiCard extends ConsumerWidget {
  const HoomiCard({
    super.key,
    required this.child,
    this.style = HoomiCardStyle.glass,
    this.padding,
    this.onTap,
    this.onLongPress,
  });

  final Widget child;
  final HoomiCardStyle style;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appearance = ref.watch(appearanceNotifierProvider);
    final pad = padding ?? EdgeInsets.all(appearance.density.cardPad);
    // Child ink (ListTiles, buttons) must paint above the card fill.
    final body = Material(type: MaterialType.transparency, child: child);

    final g = context.glass;
    if (style == HoomiCardStyle.glass || style == g.cardStyle) {
      return GlassCard(
        padding: pad,
        onTap: onTap,
        onLongPress: onLongPress,
        child: body,
      );
    }
    Widget card = GlassSurface(
      decoration: _forcedDecoration(g, style),
      child: Padding(padding: pad, child: body),
    );
    if (onTap != null || onLongPress != null) {
      card = Pressable(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(g.radius),
        child: card,
      );
    }
    return card;
  }
}

/// The solid / outline surfaces of `HoomiGlass.card`, for a card that
/// overrides the user's style (same formulas as `hoomi-core.jsx:145-149`).
BoxDecoration _forcedDecoration(HoomiGlass g, HoomiCardStyle style) {
  final r = BorderRadius.circular(g.radius);
  final h = g.hue;
  if (style == HoomiCardStyle.outline) {
    return BoxDecoration(
      color: g.glassBase.withValues(alpha: 0.14),
      border: Border.all(
        width: 1.5,
        color: g.dark
            ? HoomiColors.oklch(1, 0, 0, 0.3)
            : HoomiColors.oklch(0.3, 0.03, h, 0.24),
      ),
      borderRadius: r,
    );
  }
  return BoxDecoration(
    color: g.dark
        ? HoomiColors.oklch(0.23, 0.015, h)
        : HoomiColors.oklch(0.995, 0.003, h),
    border: Border.all(color: g.hair),
    boxShadow: g.dark
        ? null
        : [
            BoxShadow(
              offset: const Offset(0, 2),
              blurRadius: 10,
              color: HoomiColors.oklch(0.35, 0.05, h, 0.07),
            ),
          ],
    borderRadius: r,
  );
}
