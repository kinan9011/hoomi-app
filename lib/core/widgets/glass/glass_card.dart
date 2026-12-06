import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../theme/glass_options.dart';
import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_glass.dart';
import 'pressable.dart';

/// Paints [decoration] with an optional backdrop [blur] clipped to its
/// rounded shape. The drop shadow is drawn only outside the shape, like CSS
/// `box-shadow`, so it never darkens translucent glass from below.
///
/// Blur uses [BackdropFilter.grouped]: every surface under one
/// [BackdropGroup] (see [GlassScreen]) shares a single backdrop pass.
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.decoration,
    required this.child,
    this.blur = 0,
  });

  final BoxDecoration decoration;
  final double blur;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius =
        decoration.borderRadius?.resolve(Directionality.maybeOf(context)) ??
        BorderRadius.zero;
    Widget body = DecoratedBox(
      decoration: decoration.copyWith(boxShadow: const []),
      child: GlassInk(child: child),
    );
    if (blur > 0) {
      body = ClipRRect(
        borderRadius: radius,
        child: BackdropFilter.grouped(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: body,
        ),
      );
    }
    final shadows = decoration.boxShadow;
    if (shadows == null || shadows.isEmpty) return body;
    return CustomPaint(
      painter: _OuterShadowPainter(shadows, radius),
      child: body,
    );
  }
}

/// Transparent [Material] between a coloured glass fill and its content, so
/// ListTile / InkWell ink paints above the fill instead of hidden beneath it
/// (Flutter 3.47 asserts when a coloured DecoratedBox sits in between).
/// Passes the inherited text style through: a bare Material would reset it
/// to `bodyMedium`.
class GlassInk extends StatelessWidget {
  const GlassInk({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    textStyle: DefaultTextStyle.of(context).style,
    child: child,
  );
}

class _OuterShadowPainter extends CustomPainter {
  _OuterShadowPainter(this.shadows, this.radius);

  final List<BoxShadow> shadows;
  final BorderRadius radius;

  @override
  void paint(Canvas canvas, Size size) {
    final shape = radius.toRRect(Offset.zero & size);
    canvas
      ..save()
      ..clipPath(
        Path.combine(
          PathOperation.difference,
          Path()..addRect((Offset.zero & size).inflate(80)),
          Path()..addRRect(shape),
        ),
      );
    for (final s in shadows) {
      canvas.drawRRect(
        shape.shift(s.offset).inflate(s.spreadRadius),
        s.toPaint(),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_OuterShadowPainter old) =>
      old.radius != radius || !identical(old.shadows, shadows);
}

/// Most glass cards one scrollable may hold before they stop blurring.
// ponytail: heuristic, swap for measured frame-time degrade if users report jank
const int kGlassBlurBudget = 24;

/// Blur budget of a scrollable of [itemCount] glass cards: list / grid
/// builders wrap their scrollable (or sliver) in it, and over
/// [kGlassBlurBudget] cards [GlassCard] (and [blurOf] users) drop the
/// per-card `BackdropFilter` and keep only the tinted fill and rim. Works with
/// lazy builders: the count is the list's, not the built children's.
class GlassBlurBudget extends InheritedWidget {
  const GlassBlurBudget({
    super.key,
    required this.itemCount,
    required super.child,
  });

  final int itemCount;

  bool get _over => itemCount > kGlassBlurBudget;

  /// [blur], or 0 inside a [GlassBlurBudget] that is over budget.
  static double blurOf(BuildContext context, double blur) {
    final b = context.dependOnInheritedWidgetOfExactType<GlassBlurBudget>();
    return b != null && b._over ? 0 : blur;
  }

  @override
  bool updateShouldNotify(GlassBlurBudget old) => old._over != _over;
}

/// The design's `Glass` card (`hoomi-core.jsx:173`) in the user's card style.
/// Only `glass` cards blur; blur 0 or solid / outline skip the filter, and so
/// do cards in an over-budget [GlassBlurBudget].
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius,
    this.onTap,
    this.onLongPress,
    this.tintHue,
    this.flat = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double? radius;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Hue of the gradient wash on room / widget cards
  /// (`hoomi-home.jsx:108`); glass style only.
  final double? tintHue;

  /// No drop shadow (design `boxShadow: 'none'`).
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final r = radius ?? g.radius;
    var deco = g.card(radius: r);
    if (flat) deco = deco.copyWith(boxShadow: const []);
    if (tintHue != null && g.cardStyle == HoomiCardStyle.glass) {
      deco = deco.copyWith(
        gradient: LinearGradient(
          begin: const Alignment(-0.34, -0.94),
          end: const Alignment(0.34, 0.94),
          colors: [
            HoomiColors.oklch(g.dark ? 0.42 : 0.92, 0.09, tintHue!, g.opacity),
            deco.color!,
          ],
        ),
      );
    }
    Widget body = GlassSurface(
      decoration: deco,
      blur: GlassBlurBudget.blurOf(context, g.cardBlur),
      child: Padding(padding: padding, child: child),
    );
    if (onTap != null || onLongPress != null) {
      body = Pressable(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(r),
        child: body,
      );
    }
    return body;
  }
}

/// A glass card of rows with hair dividers between them (design
/// `<Glass pad={0} style={{ padding: '2px 14px' }}>` + `Row divider`).
class GlassList extends StatelessWidget {
  const GlassList({
    super.key,
    required this.children,
    this.padding = const EdgeInsetsDirectional.fromSTEB(14, 2, 14, 2),
  });

  final List<Widget> children;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final hair = context.glass.hair;
    return GlassCard(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) Divider(height: 1, thickness: 1, color: hair),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// Scrolling screen body (`Screen`, `hoomi-core.jsx:342`): phone padding
/// 0/16/40 (the shell keeps the bottom bar out of the body); desktop (≥ 900) 0/32/56 with
/// content centred at max 1120. All glass on the screen shares one
/// [BackdropGroup]. Not a [Scaffold]; put it in one with a transparent
/// background.
class GlassScreen extends StatelessWidget {
  const GlassScreen({
    super.key,
    this.top,
    required this.children,
    this.bottomBar = true,
    this.controller,
    this.onRefresh,
  });

  /// Fixed header (top bar); the list scrolls under its translucent glass.
  final PreferredSizeWidget? top;
  final List<Widget> children;

  /// Whether the bottom bar sits over this screen. The shell's bar overlays
  /// the body (`extendBody`) and adds its height to the bottom padding, so
  /// the list pads 40 past it either way.
  final bool bottomBar;
  final ScrollController? controller;
  final Future<void> Function()? onRefresh;

  static const double maxContentWidth = 1120;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final desk = mq.size.width >= 900;
    Widget list = LayoutBuilder(
      builder: (context, c) {
        final side = desk
            ? math.max(32.0, (c.maxWidth - maxContentWidth) / 2)
            : 16.0;
        return ListView(
          controller: controller,
          physics: onRefresh == null
              ? null
              : const AlwaysScrollableScrollPhysics(),
          // Under a top bar the inner Scaffold sets padding.top to its
          // height (`extendBodyBehindAppBar`).
          padding: EdgeInsetsDirectional.fromSTEB(
            side,
            MediaQuery.paddingOf(context).top,
            side,
            (desk ? 56 : 40) + mq.padding.bottom,
          ),
          children: children,
        );
      },
    );
    if (onRefresh != null) {
      final scroll = list;
      list = Builder(
        builder: (context) => RefreshIndicator(
          edgeOffset: MediaQuery.paddingOf(context).top,
          onRefresh: onRefresh!,
          child: scroll,
        ),
      );
    }
    if (top != null) {
      // ponytail: a nested Scaffold sizes the bar and pads the list by its
      // real height. Drawer lookups walk past it and only the root Scaffold
      // shows snack bars, so it is invisible otherwise.
      list = Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: top,
        body: list,
      );
    }
    return BackdropGroup(child: list);
  }
}
