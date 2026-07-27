import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Official One UI layout values used by the supplies feature.
///
/// These values come from the project design contract. They are kept local to
/// the feature until the project theme exposes equivalent semantic tokens.
abstract final class SuppliesOneUi {
  static const double minimumSideMargin = 24;
  static const double internalPadding = 16;
  static const double sectionSpacing = 24;
  static const double largeSectionSpacing = 32;

  static const double compactThumbnailRadius = 12;
  static const double mediumGridRadius = 20;
  static const double focusBlockRadius = 26;

  static const double minimumTouchTarget = 48;
  static const double defaultMaxContentWidth = 1320;
  static const double formMaxContentWidth = 1120;
  static const double detailMaxContentWidth = 1180;

  static double horizontalInset(
    BuildContext context, {
    double maxWidth = defaultMaxContentWidth,
  }) {
    final size = MediaQuery.sizeOf(context);
    if (size.width < 600) return minimumSideMargin;
    final portrait = size.height >= size.width;
    final officialRatio = portrait ? 0.90 : 0.75;
    final targetWidth = math.min(maxWidth, size.width * officialRatio);
    return math.max(minimumSideMargin, (size.width - targetWidth) / 2);
  }

  static bool isLargeText(BuildContext context) {
    return MediaQuery.textScalerOf(context).scale(16) >= 24;
  }

  static bool reduceMotion(BuildContext context) {
    return MediaQuery.maybeOf(context)?.disableAnimations ?? false;
  }

  static Duration motionDuration(BuildContext context, Duration normal) {
    return reduceMotion(context) ? Duration.zero : normal;
  }

  static TextStyle? expandedTitle(BuildContext context) {
    return Theme.of(context).textTheme.displaySmall?.copyWith(
      fontFamily: 'Roboto',
      fontSize: 40,
      fontWeight: FontWeight.w300,
      height: 1.12,
      letterSpacing: -0.4,
    );
  }

  static TextStyle? title(BuildContext context) {
    return Theme.of(context).textTheme.titleLarge?.copyWith(
      fontFamily: 'Roboto',
      fontSize: 19,
      fontWeight: FontWeight.w400,
      height: 1.25,
    );
  }

  static TextStyle? mainList(BuildContext context) {
    return Theme.of(context).textTheme.titleMedium?.copyWith(
      fontFamily: 'Roboto',
      fontSize: 18,
      fontWeight: FontWeight.w400,
      height: 1.3,
    );
  }

  static TextStyle? body(BuildContext context) {
    return Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontFamily: 'Roboto',
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.45,
    );
  }

  static TextStyle? subheader(BuildContext context) {
    return Theme.of(context).textTheme.titleSmall?.copyWith(
      fontFamily: 'Roboto',
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 1.3,
    );
  }

  static TextStyle? subList(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      fontFamily: 'Roboto',
      fontSize: 13,
      fontWeight: FontWeight.w400,
      height: 1.35,
    );
  }
}

/// Centers content using the official tablet list proportions while preserving
/// the 24 dp minimum touch-safe margin on compact windows.
class SuppliesOneUiResponsiveContent extends StatelessWidget {
  const SuppliesOneUiResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth = SuppliesOneUi.defaultMaxContentWidth,
    this.padding = EdgeInsets.zero,
    this.shrinkWrapHeight = false,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;
  final bool shrinkWrapHeight;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final size = MediaQuery.sizeOf(context);
        final compact = availableWidth < 600;
        final portrait = size.height >= size.width;

        if (compact) {
          return Padding(
            padding: EdgeInsetsDirectional.only(
              start: SuppliesOneUi.minimumSideMargin,
              end: SuppliesOneUi.minimumSideMargin,
            ).add(padding),
            child: child,
          );
        }

        final officialRatio = portrait ? 0.90 : 0.75;
        final targetWidth = math.min(maxWidth, availableWidth * officialRatio);

        return Center(
          heightFactor: shrinkWrapHeight ? 1 : null,
          child: SizedBox(
            width: targetWidth,
            child: Padding(padding: padding, child: child),
          ),
        );
      },
    );
  }
}

/// Large emphasis surface. Use sparingly for overview or primary context.
class SuppliesOneUiFocusBlock extends StatelessWidget {
  const SuppliesOneUiFocusBlock({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(SuppliesOneUi.sectionSpacing),
    this.onTap,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final content = Padding(padding: padding, child: child);

    return Semantics(
      container: true,
      button: onTap != null,
      label: semanticLabel,
      child: Material(
        color: colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SuppliesOneUi.focusBlockRadius),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: onTap == null ? content : InkWell(onTap: onTap, child: content),
      ),
    );
  }
}

/// Medium-density grouped control surface for the Interaction Area.
class SuppliesOneUiInteractionBlock extends StatelessWidget {
  const SuppliesOneUiInteractionBlock({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(SuppliesOneUi.internalPadding),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(SuppliesOneUi.mediumGridRadius),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(padding: padding, child: child),
    );
  }
}

/// First-depth viewing area. On compact portrait windows it reserves generous
/// vertical space and anchors the title near the bottom for comfortable reach.
class SuppliesOneUiViewingHeader extends StatelessWidget {
  const SuppliesOneUiViewingHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.action,
  });

  final String title;
  final String subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final compactPortrait = size.width < 600 && size.height > size.width;
    final largeText = SuppliesOneUi.isLargeText(context);
    final minHeight = compactPortrait && !largeText
        ? (size.height * 0.26).clamp(176.0, 280.0)
        : 136.0;
    final colorScheme = Theme.of(context).colorScheme;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeight),
      child: Align(
        alignment: AlignmentDirectional.bottomStart,
        child: Padding(
          padding: const EdgeInsets.only(
            top: SuppliesOneUi.sectionSpacing,
            bottom: SuppliesOneUi.sectionSpacing,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: SuppliesOneUi.expandedTitle(context)),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      style: SuppliesOneUi.body(
                        context,
                      )?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              if (action != null && !largeText) ...[
                const SizedBox(width: SuppliesOneUi.sectionSpacing),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class SuppliesOneUiBottomActionBar extends StatelessWidget {
  const SuppliesOneUiBottomActionBar({
    super.key,
    required this.child,
    this.maxWidth = SuppliesOneUi.formMaxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surface,
      elevation: 1,
      child: SafeArea(
        top: false,
        child: SuppliesOneUiResponsiveContent(
          maxWidth: maxWidth,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shrinkWrapHeight: true,
          child: child,
        ),
      ),
    );
  }
}
