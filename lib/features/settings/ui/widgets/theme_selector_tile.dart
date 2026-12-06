import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'settings_choice_chips.dart';

/// Settings row for the theme mode (Light / Dark / System).
/// Selection immediately updates the appearance notifier (D-07).
class ThemeSelectorTile extends ConsumerWidget {
  const ThemeSelectorTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentThemeMode = ref.watch(themeModeNotifierProvider);

    return ListTile(
      leading: const Icon(Icons.brightness_6_outlined),
      title: Text(l10n.themeLabel),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: HoomiSpacing.sm),
        child: SettingsChoiceChips<ThemeMode>(
          options: _themeOptions(l10n),
          selected: currentThemeMode,
          onSelected: (mode) =>
              ref.read(appearanceNotifierProvider.notifier).setThemeMode(mode),
        ),
      ),
    );
  }
}

/// `(mode, label)` for Light, Dark and System, display order.
List<(ThemeMode, String)> _themeOptions(AppLocalizations l10n) => [
  (ThemeMode.light, l10n.themeLight),
  (ThemeMode.dark, l10n.themeDark),
  (ThemeMode.system, l10n.themeSystem),
];

/// Label of [mode] (Light / Dark / System), for a row that shows the current
/// value inline.
String themeModeLabel(AppLocalizations l10n, ThemeMode mode) =>
    _themeOptions(l10n).firstWhere((o) => o.$1 == mode).$2;

/// Opens the Light / Dark / System picker in a glass sheet; picking a row
/// applies it through the appearance notifier and closes the sheet.
Future<void> showThemeSheet(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: l10n.themeLabel,
    builder: (_) => const _ThemeSheetBody(),
  );
}

class _ThemeSheetBody extends ConsumerWidget {
  const _ThemeSheetBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.watch(themeModeNotifierProvider);
    return GlassList(
      children: [
        for (final (mode, label) in _themeOptions(l10n))
          Semantics(
            selected: mode == current,
            child: HRow(
              title: Text(label),
              trailing: mode == current
                  ? Icon(Icons.check_rounded, color: context.glass.accentText)
                  : null,
              onTap: () {
                ref
                    .read(appearanceNotifierProvider.notifier)
                    .setThemeMode(mode);
                Navigator.of(context).pop();
              },
            ),
          ),
      ],
    );
  }
}
