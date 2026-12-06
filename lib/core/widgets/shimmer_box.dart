import 'package:flutter/material.dart';

/// A lightweight shimmer-style loading placeholder that animates between
/// [baseColor] and [highlightColor] using a repeating fade, with no external
/// dependency on the `shimmer` package.
///
/// Drop-in for the common `Shimmer.fromColors(child: ...)` pattern:
///
/// ```dart
/// ShimmerBox(
///   baseColor: colorScheme.outlineVariant,
///   highlightColor: colorScheme.surface,
///   child: Container(...),
/// )
/// ```
class ShimmerBox extends StatefulWidget {
  const ShimmerBox({
    super.key,
    required this.baseColor,
    required this.highlightColor,
    required this.child,
  });

  final Color baseColor;
  final Color highlightColor;
  final Widget child;

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _t;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _t = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respect the OS "remove animations" setting: hold the base color.
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduceMotion) {
      _controller.stop();
      _controller.value = 0;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Colors are read from the widget on every frame (not baked into a
    // tween in initState) so a light/dark switch recolors live shimmers.
    return AnimatedBuilder(
      animation: _t,
      builder: (context, child) {
        return ColorFiltered(
          colorFilter: ColorFilter.mode(
            Color.lerp(widget.baseColor, widget.highlightColor, _t.value) ??
                widget.baseColor,
            BlendMode.srcATop,
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
