import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/locale_notifier.dart';

/// A settings tile that allows the user to select the app locale.
/// Uses a [SegmentedButton] for English and Arabic options.
/// Selection immediately updates [LocaleNotifier] without restart (D-08).
/// Only 'en' and 'ar' are passed to setLocale() — asserted by LocaleNotifier.
class LanguageSelectorTile extends ConsumerWidget {
  const LanguageSelectorTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.watch(localeNotifierProvider);
    // null locale means device default — treat as 'en' for display purposes
    final currentCode = currentLocale?.languageCode ?? 'en';

    return ListTile(
      title: Text(l10n.languageLabel),
      subtitle: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: SegmentedButton<String>(
          segments: [
            ButtonSegment(value: 'en', label: Text(l10n.languageEnglish)),
            ButtonSegment(value: 'de', label: Text(l10n.languageGerman)),
            ButtonSegment(value: 'ar', label: Text(l10n.languageArabic)),
          ],
          selected: {currentCode},
          multiSelectionEnabled: false,
          onSelectionChanged: (selection) {
            ref
                .read(localeNotifierProvider.notifier)
                .setLocale(selection.first);
          },
        ),
      ),
    );
  }
}
