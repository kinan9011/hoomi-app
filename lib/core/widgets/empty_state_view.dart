import 'package:flutter/material.dart';

import '../theme/hoomi_spacing.dart';

/// Reusable empty-state component for no-data, search-empty, and first-use screens.
///
/// The original required API is preserved: [icon], [title], [subtitle], and [action]
/// still work exactly the same from the caller side. Extra parameters are optional
/// UI/accessibility controls and do not require backend changes.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
    this.padding = const EdgeInsets.all(HoomiSpacing.lg),
    this.iconSize = 48,
    this.iconColor,
    this.showIconBackground = true,
    this.titleStyle,
    this.subtitleStyle,
    this.maxWidth = 420,
  }) : assert(iconSize > 0, 'iconSize must be greater than 0'),
       assert(maxWidth > 0, 'maxWidth must be greater than 0');

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;

  /// Outer spacing around the component.
  final EdgeInsetsGeometry padding;

  /// Icon size before optional circular background padding is applied.
  final double iconSize;

  /// Optional override for the icon/accent color.
  /// Defaults to the active theme primary color.
  final Color? iconColor;

  /// Adds a subtle circular background behind the icon for better visual hierarchy.
  final bool showIconBackground;

  /// Optional override for the title text style.
  final TextStyle? titleStyle;

  /// Optional override for the subtitle text style.
  final TextStyle? subtitleStyle;

  /// Prevents the empty-state copy from becoming too wide on tablets/web.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final effectiveIconColor = iconColor ?? colorScheme.primary;
    final trimmedSubtitle = subtitle?.trim();
    final hasSubtitle = trimmedSubtitle != null && trimmedSubtitle.isNotEmpty;

    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Padding(
        padding: padding,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _EmptyStateIcon(
                  icon: icon,
                  size: iconSize,
                  color: effectiveIconColor,
                  showBackground: showIconBackground,
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Text(
                  title.trim(),
                  style:
                      titleStyle ??
                      theme.textTheme.titleLarge?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                  textAlign: TextAlign.center,
                ),
                if (hasSubtitle) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    trimmedSubtitle,
                    style:
                        subtitleStyle ??
                        theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.35,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
                if (action != null) ...[
                  const SizedBox(height: HoomiSpacing.lg),
                  action!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyStateIcon extends StatelessWidget {
  const _EmptyStateIcon({
    required this.icon,
    required this.size,
    required this.color,
    required this.showBackground,
  });

  final IconData icon;
  final double size;
  final Color color;
  final bool showBackground;

  @override
  Widget build(BuildContext context) {
    final iconWidget = ExcludeSemantics(
      child: Icon(icon, size: size, color: color),
    );

    if (!showBackground) return iconWidget;

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        shape: BoxShape.circle,
      ),
      child: iconWidget,
    );
  }
}
