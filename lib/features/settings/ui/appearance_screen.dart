import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/language_selector_tile.dart';
import 'widgets/theme_selector_tile.dart';

/// Appearance settings screen (SCR-07).
/// Provides live-preview controls for theme mode, accent palette,
/// card style, density, and language.
class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final hoomiColors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appearance)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            // Section A: Theme mode
            const ThemeSelectorTile(),
            const Divider(height: 1),

            // Section B: Accent Color
            _sectionHeader(l10n.appearanceAccentPalette, hoomiColors),
            ...HoomiAccentPalette.values.map(
              (palette) => _AccentSwatchTile(palette: palette),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _CustomAccentTile(state: ref.watch(appearanceNotifierProvider)),
            const Divider(height: 1),

            // Section C: Card Style
            _sectionHeader(l10n.appearanceCardStyle, hoomiColors),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<HoomiCardStyle>(
                  segments: [
                    ButtonSegment(
                      value: HoomiCardStyle.flat,
                      label: Text(l10n.appearanceCardFlat),
                    ),
                    ButtonSegment(
                      value: HoomiCardStyle.outlined,
                      label: Text(l10n.appearanceCardOutlined),
                    ),
                    ButtonSegment(
                      value: HoomiCardStyle.elevated,
                      label: Text(l10n.appearanceCardElevated),
                    ),
                  ],
                  selected: {ref.watch(appearanceNotifierProvider).cardStyle},
                  onSelectionChanged: (s) => ref
                      .read(appearanceNotifierProvider.notifier)
                      .setCardStyle(s.first),
                ),
              ),
            ),
            const Divider(height: 1),

            // Section D: Density
            _sectionHeader(l10n.appearanceDensity, hoomiColors),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<HoomiDensity>(
                  segments: [
                    ButtonSegment(
                      value: HoomiDensity.compact,
                      label: Text(l10n.appearanceDensityCompact),
                    ),
                    ButtonSegment(
                      value: HoomiDensity.comfortable,
                      label: Text(l10n.appearanceDensityComfortable),
                    ),
                    ButtonSegment(
                      value: HoomiDensity.cozy,
                      label: Text(l10n.appearanceDensityCozy),
                    ),
                  ],
                  selected: {ref.watch(appearanceNotifierProvider).density},
                  onSelectionChanged: (s) => ref
                      .read(appearanceNotifierProvider.notifier)
                      .setDensity(s.first),
                ),
              ),
            ),
            const Divider(height: 1),

            // Section E: Language
            const LanguageSelectorTile(),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, HoomiColors hoomiColors) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: hoomiColors.inkMuted,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

class _AccentSwatchTile extends ConsumerWidget {
  const _AccentSwatchTile({required this.palette});

  final HoomiAccentPalette palette;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected =
        ref.watch(appearanceNotifierProvider).accentPalette == palette;
    final brightness = Theme.of(context).brightness;
    final accentColor = HoomiColors.forAccent(palette, brightness).accent;
    final hoomiColors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    final displayName = switch (palette) {
      HoomiAccentPalette.terracotta => l10n.appearancePaletteTerracotta,
      HoomiAccentPalette.forest => l10n.appearancePaletteForest,
      HoomiAccentPalette.indigo => l10n.appearancePaletteIndigo,
      HoomiAccentPalette.graphite => l10n.appearancePaletteGraphite,
      HoomiAccentPalette.tan => l10n.appearancePaletteTan,
    };

    return ListTile(
      leading: CircleAvatar(backgroundColor: accentColor, radius: 16),
      title: Text(displayName),
      trailing: selected ? Icon(Icons.check, color: hoomiColors.accent) : null,
      onTap: () => ref
          .read(appearanceNotifierProvider.notifier)
          .setAccentPalette(palette),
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
    final isActive = state.hasCustomAccent;
    final selected = isActive
        ? Color(
            int.parse(state.customAccentHex!.substring(1), radix: 16) |
                0xFF000000,
          )
        : hoomiColors.accent;
    return ListTile(
      leading: CircleAvatar(backgroundColor: selected, radius: 16),
      title: const Text('Custom accent color'),
      subtitle: Text(
        isActive ? state.customAccentHex! : 'Default palette',
        style: Theme.of(context).textTheme.bodySmall,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            IconButton(
              icon: const Icon(Icons.clear),
              tooltip: 'Reset',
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
          enableOpacity: false,
          pickersEnabled: const <ColorPickerType, bool>{
            ColorPickerType.both: false,
            ColorPickerType.primary: true,
            ColorPickerType.accent: true,
            ColorPickerType.bw: false,
            ColorPickerType.custom: false,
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
