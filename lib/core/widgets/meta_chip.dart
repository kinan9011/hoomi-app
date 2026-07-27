import 'package:flutter/material.dart';

import 'one_ui.dart';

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
    final colorScheme = Theme.of(context).colorScheme;
    final baseColor = color ?? colorScheme.onSurfaceVariant;
    final foreground = muted
        ? Color.lerp(baseColor, colorScheme.surface, 0.35)!
        : baseColor;
    final background = color == null
        ? colorScheme.surfaceContainerLow
        : color!.withValues(alpha: 0.1);
    final borderColor = color == null
        ? colorScheme.outlineVariant
        : color!.withValues(alpha: 0.28);

    return Container(
      constraints: maxWidth == null
          ? null
          : BoxConstraints(maxWidth: maxWidth!),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(HoomiOneUi.minimumTouchTarget),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: foreground),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: HoomiOneUi.subList(
                context,
              )?.copyWith(color: foreground, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact semantic status label with an optional leading icon.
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
    final colorScheme = Theme.of(context).colorScheme;
    final effectiveForeground =
        foreground ?? color ?? colorScheme.onSurfaceVariant;
    final effectiveBackground =
        background ??
        color?.withValues(alpha: 0.12) ??
        colorScheme.surfaceContainerLow;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: effectiveBackground,
        borderRadius: BorderRadius.circular(HoomiOneUi.minimumTouchTarget),
        border: color == null
            ? null
            : Border.all(color: color!.withValues(alpha: 0.26)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: effectiveForeground),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: HoomiOneUi.subList(context)?.copyWith(
                color: effectiveForeground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
