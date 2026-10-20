import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_glass.dart';
import 'glass_text.dart';

/// Progress bar (`Bar`, `hoomi-core.jsx:313`). [value] over 1 paints the
/// danger colour; [hue] tints the fill, otherwise accent.
class HBar extends StatelessWidget {
  const HBar({
    super.key,
    required this.value,
    this.hue,
    this.height = 10,
    this.semanticLabel,
  });

  final double value;

  /// What the bar measures, read before the percentage.
  final String? semanticLabel;
  final double? hue;
  final double height;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final over = value > 1;
    final fill = over
        ? g.danger.fg
        : hue != null
        ? HoomiColors.oklch(0.65, 0.16, hue!)
        : g.accent;
    final pill = BorderRadius.circular(99);
    return Semantics(
      label: semanticLabel,
      value: '${(value * 100).round()}%',
      child: Container(
        height: height,
        decoration: BoxDecoration(color: _track(g), borderRadius: pill),
        clipBehavior: Clip.antiAlias,
        child: AnimatedFractionallySizedBox(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 400),
          alignment: AlignmentDirectional.centerStart,
          widthFactor: value.clamp(0.0, 1.0),
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(color: fill, borderRadius: pill),
          ),
        ),
      ),
    );
  }
}

Color _track(HoomiGlass g) => g.dark
    ? HoomiColors.oklch(1, 0, 0, 0.12)
    : HoomiColors.oklch(0.3, 0.02, g.hue, 0.1);

/// Progress ring with centred content (`Ring`, `hoomi-details2.jsx:1`).
class HRing extends StatelessWidget {
  const HRing({
    super.key,
    required this.value,
    this.size = 170,
    this.color,
    required this.child,
  });

  final double value;
  final double size;
  final Color? color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          value.clamp(0.0, 1.0),
          color ?? g.accent,
          _track(g),
        ),
        child: Center(
          child: Container(
            width: size - 28,
            height: size - 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: g.dark
                  ? HoomiColors.oklch(0.22, 0.02, g.hue)
                  : HoomiColors.oklch(0.99, 0.004, g.hue),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, this.color, this.track);

  final double value;
  final Color color, track;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawOval(rect, Paint()..color = track);
    if (value > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        value * 2 * math.pi,
        true,
        Paint()..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.color != color || old.track != track;
}

/// Small bar chart, last bar highlighted (`hoomi-screens3.jsx:172`).
class MiniBars extends StatelessWidget {
  const MiniBars({
    super.key,
    required this.values,
    required this.labels,
    required this.hue,
    this.height = 80,
    this.showValues = false,
  });

  final List<double> values;
  final List<String> labels;
  final double hue;
  final double height;
  final bool showValues;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final max = values.fold<double>(0, math.max);
    final rest = g.dark
        ? HoomiColors.oklch(1, 0, 0, 0.16)
        : HoomiColors.oklch(0.5, 0.05, hue, 0.18);
    // Fixed 11 px like the prototype (not text-size scaled).
    final small = hText(
      context,
      11,
      weight: FontWeight.w700,
      color: g.inkMuted,
    ).copyWith(fontSize: 11);
    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < values.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: Column(
                children: [
                  if (showValues)
                    Text(
                      _plain(values[i]),
                      style: small,
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                    ),
                  // Bars share whatever height the text lines leave.
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        widthFactor: 1,
                        heightFactor: max <= 0
                            ? 0
                            : (values[i] / max).clamp(0.0, 1.0),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: i == values.length - 1
                                ? HoomiColors.oklch(0.66, 0.16, hue)
                                : rest,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    i < labels.length ? labels[i] : '',
                    style: small,
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _plain(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}
