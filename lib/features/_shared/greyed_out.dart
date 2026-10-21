import 'package:flutter/widgets.dart';

/// A switched-off module's icon: CSS `filter: grayscale(g); opacity: o`
/// (`hoomi-home.jsx:225`). Shared by Your apps (`modules_screen`) and the
/// All apps sheet so both dim off modules with the same matrix.
class GreyedOut extends StatelessWidget {
  const GreyedOut({
    super.key,
    required this.child,
    this.grayscale = 0.6,
    this.opacity = 0.8,
  });

  final Widget child;

  /// CSS `grayscale()` amount: 0 = full colour, 1 = grey.
  final double grayscale;
  final double opacity;

  /// CSS `grayscale(amount)` as a colour matrix (Rec. 709 luma).
  static ColorFilter filter(double amount) {
    final s = 1 - amount; // saturation kept
    final r = 0.2126 * amount;
    final g = 0.7152 * amount;
    final b = 0.0722 * amount;
    return ColorFilter.matrix(<double>[
      r + s, g, b, 0, 0, //
      r, g + s, b, 0, 0, //
      r, g, b + s, 0, 0, //
      0, 0, 0, 1, 0, //
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: ColorFiltered(colorFilter: filter(grayscale), child: child),
    );
  }
}
