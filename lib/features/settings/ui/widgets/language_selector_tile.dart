import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/locale_notifier.dart';
import 'settings_choice_chips.dart';

/// Settings row for the app language.
///
/// "System" clears the override so the app follows the device language;
/// the others pin English, German or Arabic. Applies without a restart (D-08).
class LanguageSelectorTile extends ConsumerWidget {
  const LanguageSelectorTile({super.key});

  static const _system = 'system';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.watch(localeNotifierProvider)?.languageCode ?? _system;
    final notifier = ref.read(localeNotifierProvider.notifier);

    return ListTile(
      leading: const Icon(Icons.translate),
      title: Text(l10n.languageLabel),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: HoomiSpacing.sm),
        child: SettingsChoiceChips<String>(
          options: [
            (_system, l10n.themeSystem),
            ('en', l10n.languageEnglish),
            ('de', l10n.languageGerman),
            ('ar', l10n.languageArabic),
          ],
          selected: current,
          onSelected: (code) => code == _system
              ? notifier.clearLocale()
              : notifier.setLocale(code),
        ),
      ),
    );
  }
}
