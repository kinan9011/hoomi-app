import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/appearance_notifier.dart';

/// A settings tile that allows the user to select a theme mode.
/// Uses a [SegmentedButton] with three segments: Light, Dark, System.
/// Selection immediately updates [ThemeModeNotifier] (D-07).
class ThemeSelectorTile extends ConsumerWidget {
  const ThemeSelectorTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentThemeMode = ref.watch(themeModeNotifierProvider);

    return ListTile(
      title: Text(l10n.themeLabel),
      subtitle: SegmentedButton<ThemeMode>(
        segments: [
          ButtonSegment(
            value: ThemeMode.light,
            label: Text(l10n.themeLight),
          ),
          ButtonSegment(
            value: ThemeMode.dark,
            label: Text(l10n.themeDark),
          ),
          ButtonSegment(
            value: ThemeMode.system,
            label: Text(l10n.themeSystem),
          ),
        ],
        selected: {currentThemeMode},
        multiSelectionEnabled: false,
        onSelectionChanged: (selection) {
          ref
              .read(appearanceNotifierProvider.notifier)
              .setThemeMode(selection.first);
        },
      ),
    );
  }
}
