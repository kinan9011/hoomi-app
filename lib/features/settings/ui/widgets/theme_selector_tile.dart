import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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
          options: [
            (ThemeMode.light, l10n.themeLight),
            (ThemeMode.dark, l10n.themeDark),
            (ThemeMode.system, l10n.themeSystem),
          ],
          selected: currentThemeMode,
          onSelected: (mode) =>
              ref.read(appearanceNotifierProvider.notifier).setThemeMode(mode),
        ),
      ),
    );
  }
}
