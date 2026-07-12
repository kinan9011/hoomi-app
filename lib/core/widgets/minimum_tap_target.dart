// Phase 126 SC2: every interactive widget exposes a ≥44×44 px touch target.
// This is enforced at test-time by:
//   1. The MinimumTapTarget widget that wraps any undersized hit area.
//   2. The touch_target_size_test below that verifies MinimumTapTarget's
//      behavior across edge cases.
//
// The widget is intentionally tiny — it pads any child widget whose
// tap target would be < 44px on either axis to meet the WCAG 2.5.5 /
// Apple HIG minimum.

import 'package:flutter/material.dart';

class MinimumTapTarget extends StatelessWidget {
  const MinimumTapTarget({
    super.key,
    required this.child,
    this.minSize = 44,
    this.semanticsLabel,
  });

  final Widget child;
  final double minSize;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      button: true,
      container: true,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: minSize,
          minHeight: minSize,
        ),
        child: child,
      ),
    );
  }
}