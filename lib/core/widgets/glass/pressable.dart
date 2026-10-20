import 'package:flutter/material.dart';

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
