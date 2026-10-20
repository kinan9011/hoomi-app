// Shared titled glass card for item detail sections (attributes,
// purchase, location, photos, timeline, wear, care, lending, resale,
// duplicates), the label/value row list most of those sections render, and
// the design's colour-swatch clothing tile.

import 'package:flutter/material.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../_shared/module_definitions.dart';
import '../wardrobe_item_format.dart';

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
    final g = context.glass;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: g.inkSoft),
                const SizedBox(width: HoomiSpacing.xs),
              ],
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: hText(context, 17, weight: FontWeight.w800),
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

/// Design `ClothTile` (`hoomi-details2.jsx:8`): a rounded gradient swatch in
/// the item's [color] (the free-text primary colour), or the wardrobe tone
/// with [icon] when the colour isn't known. [child] (a photo) is drawn on
/// top, clipped to the tile.
class WardrobeClothSwatch extends StatelessWidget {
  const WardrobeClothSwatch({
    super.key,
    required this.height,
    this.color,
    this.icon = Icons.checkroom_rounded,
    this.child,
    this.radius,
  });

  final double height;
  final String? color;
  final IconData icon;
  final Widget? child;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final lch = wardrobeColorLch(color);
    final tone = g.modTone(HoomiModule.wardrobe.hue);
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          radius ?? (g.radius - 8).clamp(6, 40).toDouble(),
        ),
        border: Border.all(color: g.hair),
        color: lch == null ? tone.bg : null,
        gradient: lch == null
            ? null
            : LinearGradient(
                begin: const Alignment(-0.34, -0.94),
                end: const Alignment(0.34, 0.94),
                colors: [
                  HoomiColors.oklch(lch.$1, lch.$2, lch.$3),
                  HoomiColors.oklch(
                    (lch.$1 - 0.12).clamp(0.15, 1).toDouble(),
                    lch.$2,
                    lch.$3,
                  ),
                ],
              ),
      ),
      clipBehavior: Clip.antiAlias,
      child:
          child ??
          (lch == null
              ? Center(
                  child: Icon(
                    icon,
                    size: (height * 0.4).clamp(16, 96).toDouble(),
                    color: tone.fg,
                  ),
                )
              : null),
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
    final g = context.glass;
    final labelStyle = hText(
      context,
      13,
      weight: FontWeight.w700,
      color: g.inkSoft,
    );
    final valueStyle = hText(context, 15);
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
