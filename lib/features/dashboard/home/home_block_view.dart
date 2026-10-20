// The pieces of a Home block (`HomeScreen`, `hoomi-home.jsx:88-121`): the
// 1×1 app tile, the widget card frame around a registry body, and the
// edit-mode remove badge. Placement, drag and wiggle are the screen's.

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../_shared/module_definitions.dart' show kTodayBlockId;
import '../../shell/models/shell_layout.dart' show HomeBlockSize;
import 'home_widget_registry.dart';

/// How far the remove badge's 44 px hit box reaches above / before the
/// block it sits on (26 px circle at −6, centred in 44).
const double kHomeBadgeOutset = 15;

/// App tile: a 64 px [icon] over a one-line label, 12.5/700 capped at 14 px.
class HomeIconTile extends StatelessWidget {
  const HomeIconTile({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.muted = false,
  });

  final Widget icon;
  final String label;
  final VoidCallback? onTap;

  /// inkSoft label (the All apps tile).
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Pressable(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(height: 7),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: hText(
              context,
              12.5,
              weight: FontWeight.w700,
              color: muted ? g.inkSoft : g.ink,
              height: 1.2,
            ).copyWith(fontSize: math.min(12.5 * g.textScale, 14)),
            // The cell is 96 px tall; OS text size may add only a little.
            textScaler: MediaQuery.textScalerOf(
              context,
            ).clamp(maxScaleFactor: 1.15),
          ),
        ],
      ),
    );
  }
}

/// The All apps tile's 64 px icon: a flat card square with `apps`.
class HomeAllAppsIcon extends StatelessWidget {
  const HomeAllAppsIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final r = math.min(64 * 0.34, g.radius * 64 / 52);
    return SizedBox.square(
      dimension: 64,
      child: GlassSurface(
        decoration: g.card(radius: r).copyWith(boxShadow: const []),
        child: Icon(Icons.apps_rounded, size: 30, color: g.inkSoft),
      ),
    );
  }
}

/// Widget block: a glass card (pad 15, module-hue wash in glass style) with
/// the header row — ModIcon 30, title 14.5/800, `arrow_outward` — over the
/// registry body, clipped to the cell.
class HomeWidgetCard extends StatelessWidget {
  const HomeWidgetCard({
    super.key,
    required this.spec,
    required this.title,
    required this.size,
    this.editing = false,
    this.onTap,
  });

  final HomeWidgetSpec spec;
  final String title;
  final HomeBlockSize size;

  /// Edit mode: the body's own controls (rows, links) are inert, so a tap
  /// reaches [onTap] (the block sheet) instead.
  final bool editing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      padding: const EdgeInsets.all(15),
      tintHue: spec.hue,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ModIcon(hue: spec.hue, icon: spec.icon, size: 30),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 14.5, weight: FontWeight.w800),
                ),
              ),
              if (spec.id != kTodayBlockId)
                // Points up-and-forward: mirrored in RTL.
                Transform.flip(
                  flipX: Directionality.of(context) == TextDirection.rtl,
                  child: Icon(
                    Icons.arrow_outward_rounded,
                    size: 18,
                    color: g.inkMuted,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ClipRect(
              child: IgnorePointer(
                ignoring: editing,
                child: spec.body(context, size),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Remove badge (`EditBadge`, `hoomi-home.jsx:25`): a 26 px dark (light in
/// dark mode) circle with `remove`, centred in a 44 px hit box.
class HomeEditBadge extends StatelessWidget {
  const HomeEditBadge({
    super.key,
    required this.label,
    required this.onPressed,
  });

  /// Tooltip + screen-reader label ("Remove from Home").
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final dark = context.glass.dark;
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        onTap: onPressed,
        child: Pressable(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dark
                      ? const Color(0xFFEEEEEE)
                      : const Color(0xFF333333),
                ),
                child: Icon(
                  Icons.remove_rounded,
                  size: 18,
                  color: dark ? const Color(0xFF111111) : Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
