import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';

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

  /// Design text size [size] scaled by the user's Hoomi text-size setting
  /// (the theme's text styles already carry it; explicit sizes must too).
  static double _sized(BuildContext context, double size) {
    final scale = Theme.of(context).extension<HoomiGlass>()?.textScale ?? 1;
    return (size * scale * 10).round() / 10;
  }

  /// Screen title, `BigTitle` look (`hoomi-core.jsx:273`).
  static TextStyle? expandedTitle(BuildContext context) {
    return Theme.of(context).textTheme.displaySmall?.copyWith(
      fontSize: _sized(context, 30),
      fontWeight: FontWeight.w800,
      height: 1.1,
      letterSpacing: -0.6,
    );
  }

  /// Section / card title, `SecTitle` look (`hoomi-core.jsx:263`).
  static TextStyle? title(BuildContext context) {
    return Theme.of(context).textTheme.titleLarge?.copyWith(
      fontSize: _sized(context, 18),
      fontWeight: FontWeight.w800,
      height: 1.25,
      letterSpacing: -0.2,
    );
  }

  /// Row title, `Row` look (`hoomi-core.jsx` list rows).
  static TextStyle? mainList(BuildContext context) {
    return Theme.of(context).textTheme.titleMedium?.copyWith(
      fontSize: _sized(context, 16),
      fontWeight: FontWeight.w700,
      height: 1.3,
    );
  }

  static TextStyle? body(BuildContext context) {
    return Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontSize: _sized(context, 15),
      fontWeight: FontWeight.w500,
      height: 1.45,
    );
  }

  static TextStyle? subheader(BuildContext context) {
    return Theme.of(context).textTheme.titleSmall?.copyWith(
      fontSize: _sized(context, 14),
      fontWeight: FontWeight.w700,
      height: 1.3,
    );
  }

  static TextStyle? subList(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      fontSize: _sized(context, 14),
      fontWeight: FontWeight.w500,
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
/// A glass card at the user's card radius.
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
    return Semantics(
      container: true,
      button: onTap != null,
      label: semanticLabel,
      child: Builder(
        builder: (context) => GlassCard(
          radius: context.glass.radius,
          padding: padding,
          onTap: onTap,
          child: child,
        ),
      ),
    );
  }
}

/// Medium-density grouped control surface for the Interaction Area.
/// A glass card a step tighter than the focus block.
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
    return Builder(
      builder: (context) => GlassCard(
        radius: math.max(0, context.glass.radius - 6),
        padding: padding,
        child: child,
      ),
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
    return Builder(
      builder: (context) {
        final g = context.glass;
        return Semantics(
          selected: selected,
          child: ListTile(
            contentPadding: const EdgeInsetsDirectional.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
            ),
            leading: CircleAvatar(
              backgroundColor: selected ? g.accentSoft : g.field,
              foregroundColor: selected ? g.accentText : g.inkSoft,
              child: Icon(icon),
            ),
            title: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: HoomiOneUi.mainList(context)?.copyWith(color: g.ink),
            ),
            subtitle: subtitle == null
                ? null
                : Text(
                    subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: HoomiOneUi.subList(
                      context,
                    )?.copyWith(color: g.inkSoft),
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
                      color: g.accent,
                    )
                  : const SizedBox.shrink(key: ValueKey(false)),
            ),
            selected: selected,
            selectedColor: g.accentText,
            onTap: onTap,
          ),
        );
      },
    );
  }
}

/// First-depth viewing area in the `BigTitle` look (`hoomi-core.jsx:273`).
/// On compact portrait windows it reserves vertical space and anchors the
/// title near the bottom for comfortable reach.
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
    final inkSoft = Theme.of(context).extension<HoomiGlass>()?.inkSoft;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeight),
      child: Align(
        alignment: AlignmentDirectional.bottomStart,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 24, 4, 18),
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
                      // 30px is already large text. Scaling it 2x gives 60px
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
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: HoomiOneUi.body(context)?.copyWith(
                        color:
                            inkSoft ??
                            Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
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

/// Glass bottom bar (`hoomi-core.jsx` bar surface) with a hair top edge.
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
    return Builder(
      builder: (context) {
        final g = context.glass;
        return Material(
          type: MaterialType.transparency,
          child: GlassSurface(
            decoration: g.bar.copyWith(
              border: Border(top: BorderSide(color: g.hair)),
              boxShadow: const [],
            ),
            blur: g.barBlur,
            child: SafeArea(
              top: false,
              child: HoomiOneUiResponsiveContent(
                maxWidth: maxWidth,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shrinkWrapHeight: true,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A consistently styled form section for create and edit flows: a
/// `SecTitle` heading over a glass card holding [child].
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
    return Builder(
      builder: (context) {
        final g = context.glass;
        return Padding(
          padding: const EdgeInsets.only(bottom: HoomiOneUi.internalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SecTitle(title: title),
              if (description.isNotEmpty)
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 12),
                  child: Text(
                    description,
                    style: hText(context, 14, color: g.inkSoft),
                  ),
                ),
              GlassCard(
                radius: g.radius,
                padding: EdgeInsets.all(
                  focus
                      ? HoomiOneUi.sectionSpacing
                      : HoomiOneUi.internalPadding,
                ),
                child: child,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Standard cancel/submit action bar for create and edit flows: a glass
/// Cancel and a primary Submit pill.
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
    // Never accept a second submit while one is in flight, even if the caller
    // forgot to null out [onSubmit].
    final effectiveOnSubmit = isSubmitting ? null : onSubmit;

    return HoomiOneUiBottomActionBar(
      maxWidth: HoomiOneUi.formMaxContentWidth,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final g = context.glass;
          final isWide = constraints.maxWidth >= 720;
          final cancelButton = HButton.glass(
            full: true,
            label: cancelLabel,
            onPressed: onCancel,
          );
          final submitButton = AnimatedSwitcher(
            duration: HoomiOneUi.motionDuration(
              context,
              const Duration(milliseconds: 180),
            ),
            child: isSubmitting
                ? Semantics(
                    key: const ValueKey('progress'),
                    container: true,
                    button: true,
                    enabled: false,
                    label: submitLabel,
                    child: ExcludeSemantics(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const HButton(full: true),
                          SizedBox.square(
                            dimension: 20,
                            // The pill is faded while disabled, so draw in
                            // ink — accentInk would vanish on it.
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: g.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : HButton(
                    key: const ValueKey('label'),
                    full: true,
                    label: submitLabel,
                    onPressed: effectiveOnSubmit,
                  ),
          );

          if (isWide) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(width: 160, child: cancelButton),
                const SizedBox(width: HoomiOneUi.internalPadding),
                SizedBox(width: 240, child: submitButton),
              ],
            );
          }

          // The cancel slot is a third of the row. Below ~100dp per text
          // scale step "Cancel"/"Abbrechen" was cut off (320dp phones, or
          // large text), so stack the buttons instead.
          final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
          final cancelSlot =
              (constraints.maxWidth - HoomiOneUi.internalPadding) / 3;
          if (cancelSlot < 100 * textScale) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                submitButton,
                const SizedBox(height: 10),
                cancelButton,
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: cancelButton),
              const SizedBox(width: HoomiOneUi.internalPadding),
              Expanded(flex: 2, child: submitButton),
            ],
          );
        },
      ),
    );
  }
}
