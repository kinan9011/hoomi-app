import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/theme/appearance_notifier.dart';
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
      body: ListView(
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
      trailing:
          selected ? Icon(Icons.check, color: hoomiColors.accent) : null,
      onTap: () => ref
          .read(appearanceNotifierProvider.notifier)
          .setAccentPalette(palette),
    );
  }
}
