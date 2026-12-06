import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/glass_options.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// "Start from a style" (`PresetCards`, `hoomi-screens2.jsx:233`): Frost,
/// Aurora and Daylight previews drawn from [AppearanceState.presets].
///
/// Reads no providers: the caller applies the pick (Look & feel and
/// onboarding call `AppearanceNotifier.applyPreset`) and passes the current
/// match, usually [presetOf] of the appearance state.
class PresetCards extends StatelessWidget {
  const PresetCards({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  /// Card drawn with the 2.5 px accent border, or none.
  final HoomiPreset? selected;
  final ValueChanged<HoomiPreset> onSelected;

  /// The preset [s] looks like. The design compares hue, light/dark and
  /// corner radius; "System" theme mode matches either, a custom colour
  /// matches none.
  static HoomiPreset? presetOf(AppearanceState s) {
    if (s.hasCustomAccent) return null;
    for (final MapEntry(key: id, value: p) in AppearanceState.presets.entries) {
      final mode =
          s.themeMode == ThemeMode.system || s.themeMode == p.themeMode;
      if (mode &&
          (s.accentHue - p.accentHue).abs() < 0.5 &&
          (s.radius - p.radius).abs() < 0.5) {
        return id;
      }
    }
    return null;
  }

  /// Localized preset name.
  static String label(HoomiPreset p, AppLocalizations l10n) => switch (p) {
    HoomiPreset.frost => l10n.appearancePresetFrost,
    HoomiPreset.aurora => l10n.appearancePresetAurora,
    HoomiPreset.daylight => l10n.appearancePresetDaylight,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return OptionCardGrid(
      children: [
        for (final p in HoomiPreset.values)
          _PresetCard(
            preset: p,
            name: label(p, l10n),
            on: p == selected,
            onTap: () => onSelected(p),
          ),
      ],
    );
  }
}

class _PresetCard extends StatelessWidget {
  const _PresetCard({
    required this.preset,
    required this.name,
    required this.on,
    required this.onTap,
  });

  final HoomiPreset preset;
  final String name;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final p = AppearanceState.presets[preset]!;
    final d = p.themeMode == ThemeMode.dark;
    final h = p.accentHue;
    final radius = BorderRadius.circular(g.radius);
    RadialGradient blob(Alignment at, double l, double c, double hue) =>
        RadialGradient(
          center: at,
          radius: 0.7,
          colors: [
            HoomiColors.oklch(l, c, hue),
            HoomiColors.oklch(l, c, hue, 0),
          ],
        );

    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          foregroundDecoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: on ? g.accent : g.hair,
              width: on ? 2.5 : 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // hoomi-screens2.jsx:243 — two blobs over the preset's bg
                // and a mini glass card in its radius and cover.
                Container(
                  height: 78,
                  color: HoomiColors.oklch(d ? 0.18 : 0.96, 0.03, h),
                  foregroundDecoration: BoxDecoration(
                    gradient: blob(
                      const Alignment(0.7, 0.4),
                      d ? 0.45 : 0.85,
                      0.14,
                      h + 60,
                    ),
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: blob(
                        const Alignment(-0.6, -0.5),
                        d ? 0.5 : 0.83,
                        0.16,
                        h,
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 44,
                        height: 28,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            math.min(p.radius / 2, 12),
                          ),
                          color: HoomiColors.oklch(
                            d ? 0.3 : 0.99,
                            0.02,
                            h,
                            math.min(p.opacity + 0.15, 1),
                          ),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ColoredBox(
                    color: g.card().color ?? Colors.transparent,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 4,
                      ),
                      child: Center(
                        // Plain Text: the grid measures intrinsic heights.
                        child: Text(
                          name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: hText(context, 13.5, weight: FontWeight.w800),
                        ),
                      ),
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
