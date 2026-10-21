import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Tap target that shrinks to 0.96 while pressed (`.hm-press`,
/// `Hoomi Redesign.html:15`). No ripple; keyboard, focus and semantics come
/// from [InkWell]. The scale is skipped under reduce-motion.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.borderRadius,
    this.customBorder,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Shape of the focus / hover highlight.
  final BorderRadius? borderRadius;
  final ShapeBorder? customBorder;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        onHighlightChanged: still ? null : (v) => setState(() => _down = v),
        borderRadius: widget.borderRadius,
        customBorder: widget.customBorder,
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        child: AnimatedScale(
          scale: _down && !still ? 0.96 : 1,
          duration: const Duration(milliseconds: 150),
          curve: Curves.ease,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Minimum tap target (HIG / WCAG): 44 × 44 logical px.
const double kHoomiMinTapTarget = 44;

/// Grows [child]'s layout box to at least [minSize] without resizing the
/// visual (like Material's `MaterialTapTargetSize.padded`): [child] keeps
/// its own size and sits at [alignment]; taps in the transparent margin are
/// forwarded to [child]'s centre. A no-op when [child] is already big
/// enough.
class HTapTarget extends SingleChildRenderObjectWidget {
  const HTapTarget({
    super.key,
    this.minSize = const Size.square(kHoomiMinTapTarget),
    this.alignment = Alignment.center,
    required Widget super.child,
  });

  final Size minSize;
  final AlignmentGeometry alignment;

  @override
  RenderObject createRenderObject(BuildContext context) => RenderHTapTarget(
    minSize,
    alignment.resolve(Directionality.maybeOf(context)),
  );

  @override
  void updateRenderObject(BuildContext context, RenderHTapTarget renderObject) {
    renderObject
      ..minSize = minSize
      ..alignment = alignment.resolve(Directionality.maybeOf(context));
  }
}

/// Render object of [HTapTarget].
class RenderHTapTarget extends RenderShiftedBox {
  RenderHTapTarget(this._minSize, this._alignment) : super(null);

  Size _minSize;
  set minSize(Size v) {
    if (v == _minSize) return;
    _minSize = v;
    markNeedsLayout();
  }

  Alignment _alignment;
  set alignment(Alignment v) {
    if (v == _alignment) return;
    _alignment = v;
    markNeedsLayout();
  }

  @override
  double computeMinIntrinsicWidth(double height) =>
      math.max(child?.getMinIntrinsicWidth(height) ?? 0, _minSize.width);

  @override
  double computeMinIntrinsicHeight(double width) =>
      math.max(child?.getMinIntrinsicHeight(width) ?? 0, _minSize.height);

  @override
  double computeMaxIntrinsicWidth(double height) =>
      math.max(child?.getMaxIntrinsicWidth(height) ?? 0, _minSize.width);

  @override
  double computeMaxIntrinsicHeight(double width) =>
      math.max(child?.getMaxIntrinsicHeight(width) ?? 0, _minSize.height);

  Size _grow(Size c, BoxConstraints constraints) => constraints.constrain(
    Size(
      math.max(c.width, _minSize.width),
      math.max(c.height, _minSize.height),
    ),
  );

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final c = child;
    if (c == null) return constraints.constrain(_minSize);
    return _grow(c.getDryLayout(constraints), constraints);
  }

  @override
  void performLayout() {
    final c = child;
    if (c == null) {
      size = constraints.constrain(_minSize);
      return;
    }
    c.layout(constraints, parentUsesSize: true);
    size = _grow(c.size, constraints);
    (c.parentData! as BoxParentData).offset = _alignment.alongOffset(
      size - c.size as Offset,
    );
  }

  // Own semantics node (like Material's `Semantics(container: true)` around
  // its padded buttons), so the child's button / tap merge into a node of
  // the padded size and screen readers + tap-target checks see 44 × 44.
  @override
  void describeSemanticsConfiguration(SemanticsConfiguration config) {
    super.describeSemanticsConfiguration(config);
    config.isSemanticBoundary = true;
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (super.hitTest(result, position: position)) return true;
    final c = child;
    if (c == null || !size.contains(position)) return false;
    // In the margin: hit the child's centre instead.
    final center = c.size.center(Offset.zero);
    return result.addWithRawTransform(
      transform: MatrixUtils.forceToPoint(center),
      position: center,
      hitTest: (result, position) => c.hitTest(result, position: center),
    );
  }
}
