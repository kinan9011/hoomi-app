import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../theme/hoomi_colors.dart';
import '../theme/hoomi_shadows.dart';
import '../theme/glass_options.dart';
import '../theme/hoomi_spacing.dart';
import '../theme/appearance_notifier.dart';

export '../theme/glass_options.dart' show HoomiCardStyle;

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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final brightness = Theme.of(context).brightness;
    final appearance = ref.watch(appearanceNotifierProvider);
    final defaultPadding = EdgeInsets.all(appearance.density.cardPad);

    final radius = BorderRadius.circular(HoomiSpacing.radiusMd);

    final decoration = switch (style) {
      HoomiCardStyle.solid => BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: radius,
      ),
      HoomiCardStyle.outline => BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.hairline, width: 1),
        borderRadius: radius,
      ),
      HoomiCardStyle.glass => BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.hairlineSoft, width: 1),
        borderRadius: radius,
        boxShadow: HoomiShadows.md(brightness),
      ),
    };

    final content = Padding(padding: padding ?? defaultPadding, child: child);

    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: decoration,
        child: (onTap == null && onLongPress == null)
            ? content
            : InkWell(
                onTap: onTap,
                onLongPress: onLongPress,
                borderRadius: radius,
                child: content,
              ),
      ),
    );
  }
}
