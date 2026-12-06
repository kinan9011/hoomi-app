import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/locale_notifier.dart';
import 'settings_choice_chips.dart';

/// Settings row for the app language.
///
/// "System" clears the override so the app follows the device language;
/// the others pin English, German or Arabic. Applies without a restart (D-08).
class LanguageSelectorTile extends ConsumerWidget {
  const LanguageSelectorTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.watch(localeNotifierProvider)?.languageCode ?? _system;

    return ListTile(
      leading: const Icon(Icons.translate),
      title: Text(l10n.languageLabel),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: HoomiSpacing.sm),
        child: SettingsChoiceChips<String>(
          options: _languageOptions(l10n),
          selected: current,
          onSelected: (code) => _apply(ref, code),
        ),
      ),
    );
  }
}

const _system = 'system';

/// `(code, label)` for System and every supported language, display order.
List<(String, String)> _languageOptions(AppLocalizations l10n) => [
  (_system, l10n.themeSystem),
  ('en', l10n.languageEnglish),
  ('de', l10n.languageGerman),
  ('ar', l10n.languageArabic),
];

void _apply(WidgetRef ref, String code) {
  final notifier = ref.read(localeNotifierProvider.notifier);
  if (code == _system) {
    notifier.clearLocale();
  } else {
    notifier.setLocale(code);
  }
}

/// Label of the language the app is set to ("System" when it follows the
/// device), for a row that shows the current value inline.
String currentLanguageLabel(AppLocalizations l10n, Locale? locale) {
  final code = locale?.languageCode ?? _system;
  for (final (value, label) in _languageOptions(l10n)) {
    if (value == code) return label;
  }
  return code;
}

/// Opens the language picker in a glass sheet; picking a row applies it and
/// closes the sheet.
Future<void> showLanguageSheet(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: l10n.languageLabel,
    builder: (_) => const _LanguageSheetBody(),
  );
}

class _LanguageSheetBody extends ConsumerWidget {
  const _LanguageSheetBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.watch(localeNotifierProvider)?.languageCode ?? _system;
    return GlassList(
      children: [
        for (final (code, label) in _languageOptions(l10n))
          Semantics(
            selected: code == current,
            child: HRow(
              title: Text(label),
              trailing: code == current
                  ? Icon(Icons.check_rounded, color: context.glass.accentText)
                  : null,
              onTap: () {
                _apply(ref, code);
                Navigator.of(context).pop();
              },
            ),
          ),
      ],
    );
  }
}
