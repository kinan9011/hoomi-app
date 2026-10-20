import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_glass.dart';
import 'glass_card.dart';
import 'glass_text.dart';
import 'pressable.dart';

enum HButtonKind { primary, tonal, glass, ghost, danger }

/// Pill button (`Btn`, `hoomi-core.jsx:178`): 50 high, 40 when [small];
/// [full] stretches to the available width. Disabled when [onPressed] is
/// null.
class HButton extends StatelessWidget {
  const HButton({
    super.key,
    this.kind = HButtonKind.primary,
    this.icon,
    this.label,
    this.onPressed,
    this.small = false,
    this.full = false,
    this.loading = false,
    this.tooltip,
  });

  const HButton.tonal({
    super.key,
    this.icon,
    this.label,
    this.onPressed,
    this.small = false,
    this.full = false,
    this.loading = false,
    this.tooltip,
  }) : kind = HButtonKind.tonal;

  const HButton.glass({
    super.key,
    this.icon,
    this.label,
    this.onPressed,
    this.small = false,
    this.full = false,
    this.loading = false,
    this.tooltip,
  }) : kind = HButtonKind.glass;

  const HButton.ghost({
    super.key,
    this.icon,
    this.label,
    this.onPressed,
    this.small = false,
    this.full = false,
    this.loading = false,
    this.tooltip,
  }) : kind = HButtonKind.ghost;

  const HButton.danger({
    super.key,
    this.icon,
    this.label,
    this.onPressed,
    this.small = false,
    this.full = false,
    this.loading = false,
    this.tooltip,
  }) : kind = HButtonKind.danger;

  final HButtonKind kind;
  final IconData? icon;
  final String? label;
  final VoidCallback? onPressed;
  final bool small;
  final bool full;

  /// An action is in flight: taps are ignored, the button keeps its normal
  /// (not dimmed) look and a spinner replaces the icon, or sits in the leading
  /// padding when there is no icon, so the size does not change.
  final bool loading;

  /// Tooltip + screen-reader label; required in practice for icon-only
  /// buttons.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final pill = BorderRadius.circular(999);
    final (Color? bg, Color fg) = switch (kind) {
      HButtonKind.primary => (g.accent, g.accentInk),
      HButtonKind.tonal => (g.accentSoft, g.accentText),
      HButtonKind.glass => (null, g.ink),
      HButtonKind.ghost => (Colors.transparent, g.accentText),
      HButtonKind.danger => (g.danger.bg, g.danger.fg),
    };
    final deco = kind == HButtonKind.glass
        ? g.card(radius: 999)
        : BoxDecoration(color: bg, borderRadius: pill);
    final hasLabel = label != null && label!.isNotEmpty;
    final iconSize = small ? 18.0 : 20.0;
    final spinner = SizedBox.square(
      dimension: iconSize,
      child: CircularProgressIndicator(strokeWidth: 2, color: fg),
    );
    Widget content = ConstrainedBox(
      constraints: BoxConstraints(minHeight: small ? 40 : 50, minWidth: 44),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: small ? 14 : 20),
        child: Row(
          mainAxisSize: full ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null)
              loading ? spinner : Icon(icon, size: iconSize, color: fg),
            if (icon != null && hasLabel) const SizedBox(width: 8),
            if (hasLabel)
              Flexible(
                child: Text(
                  label!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(
                    context,
                    small ? 14 : 15.5,
                    weight: FontWeight.w700,
                    color: fg,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    if (loading && icon == null) {
      // No icon to swap: keep the label laid out (hidden, still announced) so
      // the size and position do not change, and centre the spinner on it.
      // `passthrough` keeps the parent's tight constraints (Expanded, full).
      content = Stack(
        fit: StackFit.passthrough,
        children: [
          Opacity(opacity: 0, alwaysIncludeSemantics: true, child: content),
          Positioned.fill(
            child: Center(
              child: SizedBox.square(
                dimension: iconSize,
                child: CircularProgressIndicator(strokeWidth: 2, color: fg),
              ),
            ),
          ),
        ],
      );
    }
    final enabled = onPressed != null;
    final Widget button = Semantics(
      button: true,
      enabled: enabled,
      label: hasLabel ? null : tooltip,
      value: loading ? AppLocalizations.of(context)?.commonLoading : null,
      child: Opacity(
        opacity: enabled ? 1 : 0.45,
        child: Pressable(
          onTap: loading ? null : onPressed,
          borderRadius: pill,
          child: GlassSurface(decoration: deco, child: content),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}

/// Round icon button (`IconBtn`, `hoomi-core.jsx:194`) with tooltip +
/// semantics [label], optional red [badge] dot or [badgeCount] bubble, and
/// the [accent] filled variant.
class HIconButton extends StatelessWidget {
  const HIconButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.badge = false,
    this.badgeCount,
    this.accent = false,
    this.size = 44,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool badge;
  final int? badgeCount;
  final bool accent;
  final double size;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final circle = BorderRadius.circular(999);
    final deco = accent
        ? BoxDecoration(
            color: g.accent,
            borderRadius: circle,
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 6),
                blurRadius: 18,
                color: HoomiColors.oklch(0.55, 0.18, g.hue, 0.35),
              ),
            ],
          )
        : g.bar.copyWith(borderRadius: circle);
    final count = badgeCount ?? 0;
    final ring = g.dark ? const Color(0xFF222222) : Colors.white;
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        enabled: onPressed != null,
        label: label,
        // excludeSemantics drops the InkWell's tap action; re-export it.
        onTap: onPressed,
        excludeSemantics: true,
        child: Pressable(
          onTap: onPressed,
          borderRadius: circle,
          child: SizedBox(
            width: size,
            height: size,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  // No Opacity layer when disabled: it would cut the
                  // backdrop blur off; fade the icon instead.
                  child: GlassSurface(
                    decoration: deco,
                    blur: accent ? 0 : g.barBlur,
                    child: Center(
                      child: Icon(
                        icon,
                        size: 22,
                        color: (accent ? g.accentInk : g.ink).withValues(
                          alpha: onPressed == null ? 0.38 : 1,
                        ),
                      ),
                    ),
                  ),
                ),
                if (count > 0)
                  PositionedDirectional(
                    top: 2,
                    end: 0,
                    child: Container(
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: g.danger.fg,
                        borderRadius: circle,
                        border: Border.all(color: ring, width: 2),
                      ),
                      child: Text(
                        count > 99 ? '99+' : '$count',
                        style: TextStyle(
                          fontSize: 10,
                          height: 1,
                          fontWeight: FontWeight.w800,
                          color: HoomiColors.readableOn(g.danger.fg),
                        ),
                      ),
                    ),
                  )
                else if (badge)
                  PositionedDirectional(
                    top: 6,
                    end: 7,
                    child: Container(
                      key: const ValueKey('hIconButtonBadge'),
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: g.danger.fg,
                        shape: BoxShape.circle,
                        border: Border.all(color: ring, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Floating add button (`Fab`, `hoomi-screens1.jsx:8`): a 54 high primary
/// pill with an accent shadow. Use as `Scaffold.floatingActionButton`. On
/// phones the shell's bottom bar takes its own space, so Scaffold's 16 px
/// margin above it gives the design's ~104 px; on desktop it sits 32 from
/// the bottom, 40 from the edge.
class HFab extends StatelessWidget {
  const HFab({
    super.key,
    this.icon = Icons.add_rounded,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  /// Pill width besides the label: 20 + 20 padding, 20 icon, 8 gap.
  static const double _chrome = 68;

  @override
  Widget build(BuildContext context) {
    final desk = MediaQuery.sizeOf(context).width >= 900;
    // Scaffold already keeps kFloatingActionButtonMargin (16) to the edges.
    const m = kFloatingActionButtonMargin;
    return Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: desk ? 32 - m : 0,
        end: desk ? 40 - m : 0,
      ),
      // Scaffold hands the FAB its own (body) width, so a nav rail beside
      // the screen is already taken off.
      child: LayoutBuilder(
        builder: (context, c) {
          // The Padding above already took the desktop end inset off.
          final room = c.maxWidth - 2 * m;
          return _fits(context, room)
              ? _pill(context)
              : HIconButton(
                  icon: icon,
                  label: label,
                  accent: true,
                  size: 54,
                  onPressed: onPressed,
                );
        },
      ),
    );
  }

  /// Whether the labelled pill fits [room] at the ambient text size; long
  /// translations at 320 px / 2x text fall back to a round icon button.
  bool _fits(BuildContext context, double room) {
    if (!room.isFinite) return true;
    final painter = TextPainter(
      text: TextSpan(
        text: label,
        style: hText(context, 15.5, weight: FontWeight.w700),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final fits = painter.width + _chrome <= room;
    painter.dispose();
    return fits;
  }

  Widget _pill(BuildContext context) {
    final g = context.glass;
    return Semantics(
      button: true,
      child: Pressable(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          constraints: const BoxConstraints(minHeight: 54),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: g.accent,
            borderRadius: BorderRadius.circular(999),
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 10),
                blurRadius: 26,
                color: HoomiColors.oklch(0.5, 0.18, g.hue, 0.4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: g.accentInk),
              const SizedBox(width: 8),
              Text(
                label,
                style: hText(
                  context,
                  15.5,
                  weight: FontWeight.w700,
                  color: g.accentInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
