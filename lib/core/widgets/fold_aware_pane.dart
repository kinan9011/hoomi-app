import 'package:flutter/material.dart';

/// Keeps content in the largest usable pane around fold and hinge features.
///
/// This is feature-neutral so any responsive screen can share the same
/// foldable behavior.
class HoomiFoldAwarePane extends StatelessWidget {
  const HoomiFoldAwarePane({super.key, required this.child});

  final Widget child;

  static double effectiveWidth(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return _largestAvailablePane(mediaQuery).width;
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final pane = _largestAvailablePane(mediaQuery);
    final fullRect = Offset.zero & mediaQuery.size;

    if (pane == fullRect) return child;

    return Stack(
      fit: StackFit.expand,
      children: [Positioned.fromRect(rect: pane, child: child)],
    );
  }
}

Rect _largestAvailablePane(MediaQueryData mediaQuery) {
  final size = mediaQuery.size;
  final fullRect = Offset.zero & size;
  Rect? selectedPane;
  var selectedArea = -1.0;

  for (final feature in mediaQuery.displayFeatures) {
    final bounds = feature.bounds;
    final candidates = <Rect>[];

    if (bounds.width > 0 &&
        bounds.height > bounds.width &&
        bounds.height >= size.height * 0.5) {
      candidates.addAll([
        Rect.fromLTWH(0, 0, bounds.left, size.height),
        Rect.fromLTWH(bounds.right, 0, size.width - bounds.right, size.height),
      ]);
    } else if (bounds.height > 0 &&
        bounds.width > bounds.height &&
        bounds.width >= size.width * 0.5) {
      candidates.addAll([
        Rect.fromLTWH(0, 0, size.width, bounds.top),
        Rect.fromLTWH(
          0,
          bounds.bottom,
          size.width,
          size.height - bounds.bottom,
        ),
      ]);
    }

    for (final candidate in candidates) {
      final area = candidate.width * candidate.height;
      if (candidate.width > 0 && candidate.height > 0 && area > selectedArea) {
        selectedPane = candidate;
        selectedArea = area;
      }
    }
  }

  return selectedPane ?? fullRect;
}
