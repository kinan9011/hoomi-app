import 'package:flutter/material.dart';

import '../theme/hoomi_shadows.dart';
import '../theme/hoomi_spacing.dart';

enum HoomiCardStyle { flat, outlined, elevated }

class HoomiCard extends StatelessWidget {
  const HoomiCard({
    super.key,
    required this.child,
    this.style = HoomiCardStyle.elevated,
    this.padding,
    this.onTap,
  });

  final Widget child;
  final HoomiCardStyle style;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(HoomiSpacing.radiusMd);

    final decoration = switch (style) {
      HoomiCardStyle.flat => BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: radius,
      ),
      HoomiCardStyle.outlined => BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: radius,
      ),
      HoomiCardStyle.elevated => BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: radius,
        boxShadow: HoomiShadows.md(theme.brightness),
      ),
    };

    final content = Padding(
      padding: padding ?? const EdgeInsets.all(HoomiSpacing.md),
      child: child,
    );

    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: decoration,
        child: onTap == null
            ? content
            : InkWell(onTap: onTap, borderRadius: radius, child: content),
      ),
    );
  }
}
