import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/glass_options.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/language_selector_tile.dart';
import 'widgets/settings_choice_chips.dart';
import 'widgets/theme_selector_tile.dart';

/// Appearance settings screen.
/// Provides live-preview controls for theme mode, accent hue, card style,
/// text size, density, bottom bar style and language. (Full "Look & feel"
/// redesign with the remaining glass axes lands in Wave 11.)
class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final appearance = ref.watch(appearanceNotifierProvider);
    final notifier = ref.read(appearanceNotifierProvider.notifier);

    Widget sectionHeader(String label) => Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.xs,
        HoomiSpacing.lg,
        HoomiSpacing.xs,
        HoomiSpacing.sm,
      ),
      child: SectionHeader(label: label),
    );

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.appearance)),
      body: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          // ── General Appearance ───────────────────────────────────────
          sectionHeader(l10n.appearanceGeneralSection),
          const SettingsCard(
            children: [ThemeSelectorTile(), LanguageSelectorTile()],
          ),

          // ── Accent Color ─────────────────────────────────────────────
          sectionHeader(l10n.appearanceAccentPalette),
          SettingsCard(
            children: [
              for (final (hue, name) in _hues(l10n))
                _HueSwatchTile(hue: hue, name: name),
              _CustomAccentTile(state: appearance),
            ],
          ),

          // ── Card Style ───────────────────────────────────────────────
          sectionHeader(l10n.appearanceCardStyle),
          _ChoiceCard<HoomiCardStyle>(
            options: [
              (HoomiCardStyle.glass, l10n.appearanceCardGlass),
              (HoomiCardStyle.solid, l10n.appearanceCardSolid),
              (HoomiCardStyle.outline, l10n.appearanceCardOutline),
            ],
            selected: appearance.cardStyle,
            onSelected: notifier.setCardStyle,
          ),

          // ── Text Size ────────────────────────────────────────────────
          sectionHeader(l10n.appearanceTextSize),
          _ChoiceCard<HoomiTextSize>(
            options: [
              (HoomiTextSize.standard, l10n.appearanceTextSizeStandard),
              (HoomiTextSize.large, l10n.appearanceTextSizeLarge),
              (HoomiTextSize.xl, l10n.appearanceTextSizeLargest),
            ],
            selected: appearance.textSize,
            onSelected: notifier.setTextSize,
          ),

          // ── Density ──────────────────────────────────────────────────
          sectionHeader(l10n.appearanceDensity),
          _ChoiceCard<HoomiDensity>(
            options: [
              (HoomiDensity.compact, l10n.appearanceDensityCompact),
              (HoomiDensity.comfortable, l10n.appearanceDensityComfortable),
              (HoomiDensity.cozy, l10n.appearanceDensityCozy),
            ],
            selected: appearance.density,
            onSelected: notifier.setDensity,
          ),

          // ── Bottom Bar Style ──────────────────────────────────────
          sectionHeader(l10n.appearanceBottomBarStyle),
          _ChoiceCard<HoomiBarStyle>(
            options: [
              (HoomiBarStyle.floating, l10n.appearanceBarFloating),
              (HoomiBarStyle.docked, l10n.appearanceBarDocked),
            ],
            selected: appearance.barStyle,
            onSelected: notifier.setBarStyle,
          ),
          const SizedBox(height: HoomiSpacing.xl),
        ],
      ),
    );
  }
}

class _ChoiceCard<T> extends StatelessWidget {
  const _ChoiceCard({
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return SettingsCard(
      children: [
        Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: SettingsChoiceChips<T>(
            options: options,
            selected: selected,
            onSelected: onSelected,
          ),
        ),
      ],
    );
  }
}

/// The design's seven accent swatches (`HHUES`, `hoomi-screens2.jsx:231`).
List<(double, String)> _hues(AppLocalizations l10n) => [
  (340, l10n.appearanceHuePink),
  (25, l10n.appearanceHueCoral),
  (60, l10n.appearanceHueAmber),
  (150, l10n.appearanceHueGreen),
  (185, l10n.appearanceHueTeal),
  (250, l10n.appearanceHueBlue),
  (290, l10n.appearanceHueViolet),
];

class _HueSwatchTile extends ConsumerWidget {
  const _HueSwatchTile({required this.hue, required this.name});

  final double hue;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appearance = ref.watch(appearanceNotifierProvider);
    // A custom accent overrides the hue, so no swatch is "current".
    final selected =
        !appearance.hasCustomAccent && (appearance.accentHue - hue).abs() < 0.5;
    final hoomiColors = Theme.of(context).extension<HoomiColors>()!;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: HoomiColors.oklchToColor(0.64, 0.17, hue),
        radius: 16,
      ),
      title: Text(name, style: TextStyle(color: hoomiColors.ink)),
      trailing: selected ? Icon(Icons.check, color: hoomiColors.accent) : null,
      selected: selected,
      onTap: () =>
          ref.read(appearanceNotifierProvider.notifier).setAccentHue(hue),
    );
  }
}

/// Custom accent hex override. Selecting a value via the shared picker
/// persists the hex and lets [AppTheme] seed Material 3 colors from it.
class _CustomAccentTile extends ConsumerWidget {
  const _CustomAccentTile({required this.state});
  final AppearanceState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hoomiColors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isActive = state.hasCustomAccent;
    final selected = isActive
        ? Color(
            int.parse(state.customAccentHex!.substring(1), radix: 16) |
                0xFF000000,
          )
        : hoomiColors.accent;

    return ListTile(
      leading: CircleAvatar(backgroundColor: selected, radius: 16),
      title: Text(
        l10n.appearanceCustomAccentTitle,
        style: TextStyle(color: hoomiColors.ink),
      ),
      subtitle: Text(
        isActive ? state.customAccentHex! : l10n.appearanceCustomAccentDefault,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: hoomiColors.inkMuted),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            IconButton(
              icon: Icon(Icons.clear, color: hoomiColors.inkMuted),
              tooltip: l10n.appearanceCustomAccentReset,
              onPressed: () => ref
                  .read(appearanceNotifierProvider.notifier)
                  .setCustomAccentHex(null),
            ),
          if (isActive) Icon(Icons.check, color: hoomiColors.accent),
        ],
      ),
      onTap: () async {
        final initial = state.customAccentHex ?? hoomiColorToHex(selected);
        final picked = await showColorPickerDialog(
          context,
          selected,
          // The theme stores opaque #RRGGBB only.
          enableOpacity: false,
          pickersEnabled: const <ColorPickerType, bool>{
            ColorPickerType.both: false,
            ColorPickerType.primary: true,
            ColorPickerType.accent: true,
            ColorPickerType.bw: false,
            ColorPickerType.custom: true,
            ColorPickerType.wheel: true,
          },
        );
        final hex = hoomiColorToHex(picked);
        if (hex == initial) return;
        await ref
            .read(appearanceNotifierProvider.notifier)
            .setCustomAccentHex(hex);
      },
    );
  }
}
