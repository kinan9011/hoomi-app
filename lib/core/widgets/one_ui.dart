import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Official One UI layout values used across Hoomi features.
///
/// These values come from the project design contract and are shared so
/// feature UIs cannot drift into parallel design systems.
abstract final class HoomiOneUi {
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
class HoomiOneUiResponsiveContent extends StatelessWidget {
  const HoomiOneUiResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth = HoomiOneUi.defaultMaxContentWidth,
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
              start: HoomiOneUi.minimumSideMargin,
              end: HoomiOneUi.minimumSideMargin,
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

/// Responsive wrapper for sliver children whose legacy padding may include
/// horizontal values. One UI owns the horizontal safe margin; callers keep
/// only their vertical rhythm.
class HoomiOneUiSliverContent extends StatelessWidget {
  const HoomiOneUiSliverContent({
    super.key,
    required this.child,
    required this.maxWidth,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final resolved = padding.resolve(Directionality.of(context));
    return HoomiOneUiResponsiveContent(
      maxWidth: maxWidth,
      padding: EdgeInsets.only(top: resolved.top, bottom: resolved.bottom),
      child: child,
    );
  }
}

/// Large emphasis surface. Use sparingly for overview or primary context.
class HoomiOneUiFocusBlock extends StatelessWidget {
  const HoomiOneUiFocusBlock({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(HoomiOneUi.sectionSpacing),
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
          borderRadius: BorderRadius.circular(HoomiOneUi.focusBlockRadius),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: onTap == null ? content : InkWell(onTap: onTap, child: content),
      ),
    );
  }
}

/// Medium-density grouped control surface for the Interaction Area.
class HoomiOneUiInteractionBlock extends StatelessWidget {
  const HoomiOneUiInteractionBlock({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(HoomiOneUi.internalPadding),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(padding: padding, child: child),
    );
  }
}

/// A reusable selection row for category, location, and similar pickers.
class HoomiOneUiSelectionOption extends StatelessWidget {
  const HoomiOneUiSelectionOption({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.icon = Icons.category_outlined,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      selected: selected,
      child: ListTile(
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: HoomiOneUi.minimumSideMargin,
        ),
        leading: CircleAvatar(
          backgroundColor: selected
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainerHighest,
          foregroundColor: selected
              ? colorScheme.onPrimaryContainer
              : colorScheme.onSurfaceVariant,
          child: Icon(icon),
        ),
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: HoomiOneUi.mainList(context),
        ),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: HoomiOneUi.subList(context),
              ),
        trailing: AnimatedSwitcher(
          duration: HoomiOneUi.motionDuration(
            context,
            const Duration(milliseconds: 160),
          ),
          child: selected
              ? Icon(
                  Icons.check_circle,
                  key: const ValueKey(true),
                  color: colorScheme.primary,
                )
              : const SizedBox.shrink(key: ValueKey(false)),
        ),
        selected: selected,
        onTap: onTap,
      ),
    );
  }
}

/// First-depth viewing area. On compact portrait windows it reserves generous
/// vertical space and anchors the title near the bottom for comfortable reach.
class HoomiOneUiViewingHeader extends StatelessWidget {
  const HoomiOneUiViewingHeader({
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
    final largeText = HoomiOneUi.isLargeText(context);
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
            top: HoomiOneUi.sectionSpacing,
            bottom: HoomiOneUi.sectionSpacing,
          ),
          child: Builder(
            builder: (context) {
              final heading = Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: HoomiOneUi.expandedTitle(context),
                      // 40px is already large text. Scaling it 2x gives 80px
                      // glyphs that break single words letter by letter on
                      // phones, so cap it like platform large titles do.
                      textScaler: MediaQuery.textScalerOf(
                        context,
                      ).clamp(maxScaleFactor: 1.3),
                    ),
                  ),
                  // The tagline is decoration. At large text on a phone it
                  // filled the first screen (8 lines at 2x on 320dp), so the
                  // content started below the fold; the title stays.
                  if (!(largeText && compactPortrait)) ...[
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      style: HoomiOneUi.body(
                        context,
                      )?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ],
              );
              if (action == null) return heading;
              // At large text sizes or phone widths there is no room beside
              // the title (it wraps a letter or two per line), so the action
              // moves below it instead.
              if (largeText || size.width < 480) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heading,
                    const SizedBox(height: HoomiOneUi.internalPadding),
                    action!,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(child: heading),
                  const SizedBox(width: HoomiOneUi.sectionSpacing),
                  action!,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class HoomiOneUiBottomActionBar extends StatelessWidget {
  const HoomiOneUiBottomActionBar({
    super.key,
    required this.child,
    this.maxWidth = HoomiOneUi.formMaxContentWidth,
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
        child: HoomiOneUiResponsiveContent(
          maxWidth: maxWidth,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shrinkWrapHeight: true,
          child: child,
        ),
      ),
    );
  }
}

/// A consistently styled form section for create and edit flows.
class HoomiOneUiFormSection extends StatelessWidget {
  const HoomiOneUiFormSection({
    super.key,
    required this.title,
    required this.description,
    required this.child,
    this.focus = false,
  });

  final String title;
  final String description;
  final Widget child;
  final bool focus;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: HoomiOneUi.title(context)),
        const SizedBox(height: 6),
        Text(
          description,
          style: HoomiOneUi.subList(
            context,
          )?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),
        child,
      ],
    );

    if (focus) {
      return HoomiOneUiFocusBlock(child: content);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiOneUi.internalPadding),
      child: content,
    );
  }
}

/// Standard cancel/submit action bar for create and edit flows.
class HoomiOneUiSubmitBar extends StatelessWidget {
  const HoomiOneUiSubmitBar({
    super.key,
    required this.isSubmitting,
    required this.submitLabel,
    required this.cancelLabel,
    required this.onCancel,
    required this.onSubmit,
  });

  final bool isSubmitting;
  final String submitLabel;
  final String cancelLabel;
  final VoidCallback? onCancel;
  final VoidCallback? onSubmit;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // Never accept a second submit while one is in flight, even if the caller
    // forgot to null out [onSubmit].
    final effectiveOnSubmit = isSubmitting ? null : onSubmit;

    return HoomiOneUiBottomActionBar(
      maxWidth: HoomiOneUi.formMaxContentWidth,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 720;
          final cancelButton = FilledButton.tonal(
            onPressed: onCancel,
            child: Text(
              cancelLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          );
          final submitButton = FilledButton(
            onPressed: effectiveOnSubmit,
            child: AnimatedSwitcher(
              duration: HoomiOneUi.motionDuration(
                context,
                const Duration(milliseconds: 180),
              ),
              child: isSubmitting
                  ? Semantics(
                      key: const ValueKey('progress'),
                      label: submitLabel,
                      child: SizedBox.square(
                        dimension: 20,
                        // The button is disabled while submitting, so draw
                        // in the disabled foreground — onPrimary would be
                        // white-on-light-grey and invisible.
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.onSurface.withValues(alpha: 0.38),
                        ),
                      ),
                    )
                  : Text(
                      submitLabel,
                      key: const ValueKey('label'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
          );

          if (isWide) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(width: 160, child: cancelButton),
                const SizedBox(width: HoomiOneUi.sectionSpacing),
                SizedBox(width: 240, child: submitButton),
              ],
            );
          }

          // The cancel slot is a third of the row. Below ~100dp per text
          // scale step "Cancel"/"Abbrechen" wrapped one letter per line
          // (320dp phones, or large text), so stack the buttons instead.
          final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
          final cancelSlot =
              (constraints.maxWidth - HoomiOneUi.sectionSpacing) / 3;
          if (cancelSlot < 100 * textScale) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [submitButton, const SizedBox(height: 8), cancelButton],
            );
          }

          return Row(
            children: [
              Expanded(child: cancelButton),
              const SizedBox(width: HoomiOneUi.sectionSpacing),
              Expanded(flex: 2, child: submitButton),
            ],
          );
        },
      ),
    );
  }
}
