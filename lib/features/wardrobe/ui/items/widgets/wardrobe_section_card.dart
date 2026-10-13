// Shared titled card wrapper for item detail sections (attributes,
// purchase, location, photos, timeline, wear, care, lending, resale,
// duplicates) plus the label/value row list most of those sections render.

import 'package:flutter/material.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/hoomi_card.dart';

class WardrobeSectionCard extends StatelessWidget {
  const WardrobeSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.icon,
    this.trailing,
  });

  final String title;
  final Widget child;

  /// Optional leading icon next to the title.
  final IconData? icon;

  /// Optional header action (e.g. a settings IconButton or a status chip).
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
                const SizedBox(width: HoomiSpacing.xs),
              ],
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: HoomiSpacing.xs),
                trailing!,
              ],
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
    );
  }
}

/// A label/value list. Side by side (label column up to 40% of the width)
/// when there is room; the label stacks above the value on narrow widths
/// or large text scales so neither column is squeezed into one letter per
/// line.
class WardrobeDetailRows extends StatelessWidget {
  const WardrobeDetailRows({super.key, required this.rows});

  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final labelStyle = theme.textTheme.bodySmall?.copyWith(
      color: colors.inkSoft,
    );
    final valueStyle = theme.textTheme.bodyMedium;
    final textScale = MediaQuery.textScalerOf(context).scale(1);

    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked = constraints.maxWidth < 360 || textScale > 1.4;
        final labelWidth = (constraints.maxWidth * 0.4).clamp(96.0, 160.0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final row in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: stacked
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(row.$1, style: labelStyle),
                          Text(row.$2, style: valueStyle),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: labelWidth,
                            child: Text(row.$1, style: labelStyle),
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                          Expanded(child: Text(row.$2, style: valueStyle)),
                        ],
                      ),
              ),
          ],
        );
      },
    );
  }
}
