import 'package:flutter/material.dart';

import '../theme/hoomi_glass.dart';
import '../theme/hoomi_spacing.dart';
import 'glass/glass.dart';

/// Reusable empty-state component for no-data, search-empty, and first-use screens.
///
/// A centred glass card (`GenericModule` / items empty state,
/// `hoomi-screens2.jsx:341`, `hoomi-screens1.jsx:37`): accent icon, 17/800
/// title, soft subtitle and full-width actions.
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
    this.iconSize = 40,
    this.iconColor,
    this.showIconBackground = true,
    this.titleStyle,
    this.subtitleStyle,
    this.maxWidth = 420,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
    this.secondaryActionLabel,
    this.secondaryActionIcon,
    this.onSecondaryAction,
  }) : assert(iconSize > 0, 'iconSize must be greater than 0'),
       assert(maxWidth > 0, 'maxWidth must be greater than 0');

  final IconData icon;
  final String title;
  final String? subtitle;

  /// Caller-built action. Material buttons and [HButton]s are stretched to
  /// the card width like the design's `Btn full`.
  final Widget? action;

  /// Outer spacing around the component.
  final EdgeInsetsGeometry padding;

  /// Icon size before optional circular background padding is applied.
  final double iconSize;

  /// Optional override for the icon/accent color.
  /// Defaults to the glass accent text colour.
  final Color? iconColor;

  /// Adds a subtle circular background behind the icon for better visual hierarchy.
  final bool showIconBackground;

  /// Optional override for the title text style.
  final TextStyle? titleStyle;

  /// Optional override for the subtitle text style.
  final TextStyle? subtitleStyle;

  /// Prevents the empty-state copy from becoming too wide on tablets/web.
  final double maxWidth;

  /// Primary [HButton] (full width) shown when [action] is null.
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  /// Optional ghost [HButton] under the primary action.
  final String? secondaryActionLabel;
  final IconData? secondaryActionIcon;
  final VoidCallback? onSecondaryAction;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final effectiveIconColor = iconColor ?? g.accentText;
    final trimmedSubtitle = subtitle?.trim();
    final hasSubtitle = trimmedSubtitle != null && trimmedSubtitle.isNotEmpty;
    final primary =
        action ??
        (actionLabel == null
            ? null
            : HButton(
                icon: actionIcon,
                label: actionLabel,
                onPressed: onAction,
                full: true,
              ));

    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Padding(
        padding: padding,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: SizedBox(
              width: double.infinity,
              child: GlassCard(
                padding: _cardPadding(context),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _EmptyStateIcon(
                      icon: icon,
                      size: iconSize,
                      color: effectiveIconColor,
                      background: showIconBackground ? g.accentSoft : null,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title.trim(),
                      style:
                          titleStyle ??
                          hText(context, 17, weight: FontWeight.w800),
                      textAlign: TextAlign.center,
                    ),
                    if (hasSubtitle) ...[
                      const SizedBox(height: 4),
                      Text(
                        trimmedSubtitle,
                        style:
                            subtitleStyle ??
                            hText(
                              context,
                              14.5,
                              color: g.inkSoft,
                              height: 1.45,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    if (primary != null) ...[
                      const SizedBox(height: 20),
                      _fullWidth(primary),
                    ],
                    if (secondaryActionLabel != null) ...[
                      SizedBox(height: primary == null ? 20 : 8),
                      HButton.ghost(
                        icon: secondaryActionIcon,
                        label: secondaryActionLabel,
                        onPressed: onSecondaryAction,
                        full: true,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Stretches single buttons to the card width (`Btn full`); composite
  /// actions (a `Wrap` of buttons, …) keep their own layout.
  static Widget _fullWidth(Widget action) {
    if (action is HButton && !action.full) {
      return HButton(
        key: action.key,
        kind: action.kind,
        icon: action.icon,
        label: action.label,
        onPressed: action.onPressed,
        small: action.small,
        full: true,
        tooltip: action.tooltip,
      );
    }
    if (action is ButtonStyleButton) {
      return SizedBox(width: double.infinity, child: action);
    }
    return action;
  }
}

class _EmptyStateIcon extends StatelessWidget {
  const _EmptyStateIcon({
    required this.icon,
    required this.size,
    required this.color,
    required this.background,
  });

  final IconData icon;
  final double size;
  final Color color;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final iconWidget = ExcludeSemantics(
      child: Icon(icon, size: size, color: color),
    );

    if (background == null) return iconWidget;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: iconWidget,
    );
  }
}

/// Design padding 28; narrow phones (< 400) keep 16 at the sides so a
/// full-width action label is not squeezed onto two lines.
EdgeInsets _cardPadding(BuildContext context) => EdgeInsets.symmetric(
  vertical: 28,
  horizontal: MediaQuery.sizeOf(context).width < 400 ? 16 : 28,
);
