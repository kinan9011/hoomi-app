import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/language_selector_tile.dart';
import 'widgets/theme_selector_tile.dart';

/// Appearance settings screen.
/// Provides live-preview controls for theme mode, accent palette,
/// card style, density, and language.
class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    Widget sectionHeader(String label) => Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: SectionHeader(label: label),
    );

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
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
              ...HoomiAccentPalette.values.map(
                (palette) => _AccentSwatchTile(palette: palette),
              ),
              _CustomAccentTile(state: ref.watch(appearanceNotifierProvider)),
            ],
          ),

          // ── Card Style ───────────────────────────────────────────────
          sectionHeader(l10n.appearanceCardStyle),
          SettingsCard(
            children: [
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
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
            ],
          ),

          // ── Density ──────────────────────────────────────────────────
          sectionHeader(l10n.appearanceDensity),
          SettingsCard(
            children: [
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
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
            ],
          ),

          // ── Bottom Bar Style ──────────────────────────────────────
          sectionHeader(l10n.appearanceBottomBarStyle),
          SettingsCard(
            children: [
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<HoomiBottomBarStyle>(
                    segments: [
                      ButtonSegment(
                        value: HoomiBottomBarStyle.notched,
                        label: Text(l10n.appearanceBottomBarNotched),
                      ),
                      ButtonSegment(
                        value: HoomiBottomBarStyle.flat,
                        label: Text(l10n.appearanceBottomBarFlat),
                      ),
                      ButtonSegment(
                        value: HoomiBottomBarStyle.liquidGlass,
                        label: Text(l10n.appearanceBottomBarLiquidGlass),
                      ),
                    ],
                    selected: {
                      ref.watch(appearanceNotifierProvider).bottomBarStyle,
                    },
                    onSelectionChanged: (s) => ref
                        .read(appearanceNotifierProvider.notifier)
                        .setBottomBarStyle(s.first),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xl),
        ],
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
      title: Text(displayName, style: TextStyle(color: hoomiColors.ink)),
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
          enableOpacity: true,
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
