import 'package:flutter/material.dart';

import '../../theme/glass_options.dart';
import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_glass.dart';

/// App background behind every screen (`HBg`, `hoomi-core.jsx:156`): plain
/// tint, diagonal gradient, or four drifting colour blobs (desktop layout at
/// width ≥ 900). Painted once in `MaterialApp.builder`; scaffolds are
/// transparent. The 18 s drift (`hmDrift`) stops under reduce-motion.
class GlassBackground extends StatefulWidget {
  const GlassBackground({super.key, required this.child});

  final Widget child;

  @override
  State<GlassBackground> createState() => _GlassBackgroundState();
}

class _GlassBackgroundState extends State<GlassBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 18),
  );

  void _sync(bool animate) {
    if (animate && !_drift.isAnimating) {
      _drift.repeat();
    } else if (!animate && _drift.isAnimating) {
      _drift.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync(
      context.glass.bgStyle == HoomiBgStyle.blobs &&
          !MediaQuery.disableAnimationsOf(context),
    );
  }

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final h = g.hue;
    final d = g.dark;
    final base = d
        ? HoomiColors.oklch(0.17, 0.03, h)
        : HoomiColors.oklch(0.965, 0.014, h);

    final Widget layer = switch (g.bgStyle) {
      HoomiBgStyle.plain => ColoredBox(color: base),
      HoomiBgStyle.gradient => DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            // CSS 170deg.
            begin: const Alignment(-0.17, -0.98),
            end: const Alignment(0.17, 0.98),
            stops: const [0, 0.48, 1],
            colors: [
              d
                  ? HoomiColors.oklch(0.27, 0.08, h)
                  : HoomiColors.oklch(0.9, 0.06, h),
              base,
              d
                  ? HoomiColors.oklch(0.24, 0.07, h + 70)
                  : HoomiColors.oklch(0.92, 0.05, h + 70),
            ],
          ),
        ),
      ),
      HoomiBgStyle.blobs => _Blobs(drift: _drift, base: base, dark: d, hue: h),
    };

    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(child: layer),
        widget.child,
      ],
    );
  }
}

class _Blobs extends StatelessWidget {
  const _Blobs({
    required this.drift,
    required this.base,
    required this.dark,
    required this.hue,
  });

  final Animation<double> drift;
  final Color base;
  final bool dark;
  final double hue;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth, ht = c.maxHeight;
        // [left, top, size, hue]; desktop uses % of the viewport.
        final spec = w >= 900
            ? [
                (-0.08 * w, -0.20 * ht, 760.0, hue),
                (0.58 * w, -0.05 * ht, 640.0, hue + 55),
                (0.18 * w, 0.48 * ht, 720.0, hue - 65),
                (0.72 * w, 0.55 * ht, 620.0, hue + 140),
              ]
            : [
                (-110.0, -70.0, 380.0, hue),
                (190.0, 150.0, 320.0, hue + 55),
                (-90.0, 470.0, 360.0, hue - 65),
                (170.0, 640.0, 320.0, hue + 140),
              ];
        return ClipRect(
          child: ColoredBox(
            color: base,
            child: Stack(
              children: [
                for (var i = 0; i < spec.length; i++)
                  Positioned(
                    // Physical layout, like the prototype (no RTL mirror).
                    left: spec[i].$1,
                    top: spec[i].$2,
                    width: spec[i].$3,
                    height: spec[i].$3,
                    child: AnimatedBuilder(
                      animation: drift,
                      builder: (context, child) => Transform(
                        alignment: Alignment.center,
                        transform: _driftAt(drift.value, i),
                        child: child,
                      ),
                      child: DecoratedBox(
                        key: ValueKey('glassBlob$i'),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            stops: const [0, 0.68],
                            colors: [
                              dark
                                  ? HoomiColors.oklch(
                                      0.5,
                                      0.2,
                                      spec[i].$4,
                                      0.75,
                                    )
                                  : HoomiColors.oklch(
                                      0.83,
                                      0.13,
                                      spec[i].$4,
                                      0.9,
                                    ),
                              (dark
                                      ? HoomiColors.oklch(0.5, 0.2, spec[i].$4)
                                      : HoomiColors.oklch(
                                          0.83,
                                          0.13,
                                          spec[i].$4,
                                        ))
                                  .withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// `hmDrift` keyframes (0/33/66/100 %) with ease-in-out between them;
  /// blob [i] starts `i * 4 s` into the 18 s loop.
  static Matrix4 _driftAt(double t, int i) {
    const keys = [
      (0.0, 0.0, 0.0, 1.0),
      (0.33, 30.0, -20.0, 1.08),
      (0.66, -20.0, 25.0, 0.95),
      (1.0, 0.0, 0.0, 1.0),
    ];
    final p = (t + i * 4 / 18) % 1.0;
    var k = 0;
    while (k < keys.length - 2 && p > keys[k + 1].$1) {
      k++;
    }
    final a = keys[k], b = keys[k + 1];
    final f = Curves.easeInOut.transform(
      ((p - a.$1) / (b.$1 - a.$1)).clamp(0.0, 1.0),
    );
    double lerp(double x, double y) => x + (y - x) * f;
    final s = lerp(a.$4, b.$4);
    return Matrix4.translationValues(lerp(a.$2, b.$2), lerp(a.$3, b.$3), 0)
      ..multiply(Matrix4.diagonal3Values(s, s, 1));
  }
}
