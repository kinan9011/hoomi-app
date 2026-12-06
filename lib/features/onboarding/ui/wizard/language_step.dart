import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/env.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/currencies/currencies_controller.dart';
import '../../../settings/data/locale_notifier.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_parts.dart';

/// Shortlist used before the currency list has ever been loaded (onboarding
/// runs before sign-in, so `/currencies` may not have been fetched yet).
const _fallbackCurrencies = <(String, String)>[
  ('USD', 'USD — US Dollar'),
  ('EUR', 'EUR — Euro'),
  ('GBP', 'GBP — British Pound'),
  ('AED', 'AED — UAE Dirham'),
  ('SAR', 'SAR — Saudi Riyal'),
  ('EGP', 'EGP — Egyptian Pound'),
  ('TRY', 'TRY — Turkish Lira'),
  ('INR', 'INR — Indian Rupee'),
  ('CNY', 'CNY — Chinese Yuan'),
  ('JPY', 'JPY — Japanese Yen'),
  ('CAD', 'CAD — Canadian Dollar'),
  ('AUD', 'AUD — Australian Dollar'),
];

/// Offered languages with their own names (design order EN / DE / AR).
const _languages = <(String, String)>[
  ('en', 'English'),
  ('de', 'Deutsch'),
  ('ar', 'العربية'),
];

/// "Language & currency": language tiles switch the app language right away
/// (the wizard keeps its state; Arabic re-lays out right-to-left), and the
/// currency comes from the full list Settings uses once it has been loaded
/// on this device, else from [_fallbackCurrencies]. A part whose `Env` step
/// flag is off is hidden.
class LanguageStep extends ConsumerWidget {
  const LanguageStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);
    final loaded = ref.watch(currenciesControllerProvider);
    final currencies = loaded.isEmpty
        ? _fallbackCurrencies
        : [
            for (final c in loaded)
              (c.code.toUpperCase(), '${c.code.toUpperCase()} — ${c.name}'),
          ];
    final code = flow.inProgress.currency.toUpperCase();
    final current = currencies.where((c) => c.$1 == code).firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StepHeading(
          title: l.onboardingLangCurrencyTitle,
          subtitle: l.onboardingLangCurrencySubtitle,
        ),
        if (Env.enableOnboardingLanguageStep) ...[
          StepLabel(l.onboardingLanguage, top: 0),
          for (final (lang, name) in _languages)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ChoiceTile(
                key: ValueKey('language.tile.$lang'),
                selected: flow.inProgress.locale == lang,
                label: name,
                onTap: () {
                  flowCtl.setLocale(lang);
                  ref.read(localeNotifierProvider.notifier).setLocale(lang);
                },
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: hText(context, 16, weight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ChoiceCheck(on: flow.inProgress.locale == lang),
                  ],
                ),
              ),
            ),
        ],
        if (Env.enableOnboardingCurrencyStep) ...[
          StepLabel(l.onboardingCurrency, top: 10),
          GlassList(
            children: [
              HRow(
                key: const ValueKey('wizard.currency.picker'),
                leading: Icon(
                  Icons.payments_rounded,
                  color: context.glass.accentText,
                ),
                title: Text(current?.$2 ?? code),
                trailing: Icon(
                  Icons.unfold_more_rounded,
                  color: context.glass.inkMuted,
                ),
                onTap: () async {
                  final picked = await showGlassSheet<String>(
                    context,
                    title: l.onboardingStepCurrencyTitle,
                    builder: (_) =>
                        _CurrencySheet(options: currencies, selected: code),
                  );
                  if (picked != null) flowCtl.setCurrency(picked);
                },
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Searchable currency list inside a glass sheet; pops the picked code.
class _CurrencySheet extends StatefulWidget {
  const _CurrencySheet({required this.options, required this.selected});

  final List<(String, String)> options;
  final String selected;

  @override
  State<_CurrencySheet> createState() => _CurrencySheetState();
}

class _CurrencySheetState extends State<_CurrencySheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final g = context.glass;
    final q = _query.trim().toLowerCase();
    final shown = [
      for (final o in widget.options)
        if (q.isEmpty || o.$2.toLowerCase().contains(q)) o,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HField(
          icon: Icons.search_rounded,
          hint: l.actionSearch,
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: 12),
        if (shown.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l.globalSearchNoResults,
              textAlign: TextAlign.center,
              style: hText(context, 15, color: g.inkSoft),
            ),
          )
        else
          GlassList(
            children: [
              for (final (code, label) in shown)
                HRow(
                  key: ValueKey('wizard.currency.$code'),
                  title: Text(label),
                  trailing: code == widget.selected
                      ? Icon(Icons.check_rounded, color: g.accent)
                      : null,
                  onTap: () => Navigator.of(context).pop(code),
                ),
            ],
          ),
      ],
    );
  }
}
