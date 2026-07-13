import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_scaffold.dart';

/// Hardcoded fallback currency list. Backend `/currencies` endpoint is wired
/// but onboarding happens before auth so we ship a curated shortlist that
/// covers the brief's `en/ar/de` defaults (USD, AED, EUR).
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

class CurrencyStep extends ConsumerWidget {
  const CurrencyStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);

    return WizardScaffold(
      key: const ValueKey('wizard.currency'),
      stepIndex: flow.stepIndex,
      totalSteps: flow.totalSteps,
      title: l.onboardingStepCurrencyTitle,
      subtitle: l.onboardingStepCurrencySubtitle,
      body: DropdownButtonFormField<String>(
        key: const ValueKey('wizard.currency.dropdown'),
        initialValue: _fallbackCurrencies
                .map((c) => c.$1)
                .contains(flow.inProgress.currency)
            ? flow.inProgress.currency
            : _fallbackCurrencies.first.$1,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.md,
          ),
        ),
        items: _fallbackCurrencies
            .map(
              (c) => DropdownMenuItem<String>(
                value: c.$1,
                child: Text(c.$2),
              ),
            )
            .toList(),
        onChanged: (v) {
          if (v != null) flowCtl.setCurrency(v);
        },
      ),
      primaryCta: l.onboardingCommonNext,
      onPrimary: flowCtl.next,
      showBack: flow.stepIndex > 0,
      backCta: l.onboardingCommonBack,
      onBack: flowCtl.back,
    );
  }
}