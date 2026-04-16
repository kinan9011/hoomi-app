import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/hoomi_spacing.dart';

/// A reusable loading shimmer component.
class LoadingView extends StatelessWidget {
  const LoadingView({
    super.key,
    required this.child,
    this.enabled = true,
  });

  /// The widget that defines the shape of the shimmer.
  final Widget child;

  /// Whether the shimmer effect is active.
  final bool enabled;

  /// Preset for a shimmer that looks like a ListTile.
  factory LoadingView.listTile({Key? key}) {
    return LoadingView(
      key: key,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Container(
                    width: 100,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Preset for a shimmer that looks like a card.
  factory LoadingView.card({Key? key}) {
    return LoadingView(
      key: key,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Container(
          width: double.infinity,
          height: 180,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
        ),
      ),
    );
  }

  /// Preset for a shimmer that looks like a grid item.
  factory LoadingView.grid({Key? key}) {
    return LoadingView(
      key: key,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Container(
              width: 80,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    final colorScheme = Theme.of(context).colorScheme;
    // ignore: deprecated_member_use
    final baseColor = colorScheme.surfaceVariant;
    
    // Determine highlight color based on brightness
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final highlightColor = isDark
        // ignore: deprecated_member_use
        ? colorScheme.surfaceVariant.withAlpha(200) // Slightly different in dark mode
        : colorScheme.surface;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: child,
    );
  }
}
