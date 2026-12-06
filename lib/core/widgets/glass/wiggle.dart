import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Edit-mode jiggle (`.hm-wiggle`, `Hoomi Redesign.html:25-26`): rocks
/// [child] between −1.4° and 1.4° every 280 ms while [active]. [index]
/// staggers the start so neighbours don't move in lockstep. Static under
/// reduce-motion; no ticker runs while inactive.
class Wiggle extends StatefulWidget {
  const Wiggle({
    super.key,
    required this.active,
    required this.child,
    this.index = 0,
  });

  final bool active;
  final Widget child;
  final int index;

  @override
  State<Wiggle> createState() => _WiggleState();
}

class _WiggleState extends State<Wiggle> with SingleTickerProviderStateMixin {
  static const _maxDegrees = 1.4;

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
  );
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    _sync();
  }

  @override
  void didUpdateWidget(Wiggle old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final run = widget.active && !_still;
    if (run && !_c.isAnimating) {
      _c.value = (widget.index * 0.37) % 1;
      _c.repeat();
    } else if (!run && _c.isAnimating) {
      _c
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Always the same tree, so toggling edit mode keeps the child's state.
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        if (!_c.isAnimating) return Transform.rotate(angle: 0, child: child);
        // Keyframes −1.4° → 1.4° → −1.4°, ease-in-out each way.
        final t = _c.value;
        final half = Curves.easeInOut.transform(t < .5 ? t * 2 : 2 - t * 2);
        final degrees = -_maxDegrees + 2 * _maxDegrees * half;
        return Transform.rotate(angle: degrees * math.pi / 180, child: child);
      },
    );
  }
}
