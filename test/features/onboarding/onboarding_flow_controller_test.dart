import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_flow_controller.dart';

void main() {
  test('initial state has stepIndex 0 and core modules pre-enabled', () {
    final c = OnboardingFlowController();
    expect(c.state.stepIndex, 0);
    expect(
      c.state.inProgress.enabledModules,
      containsAll([HoomiModule.inventory.id, HoomiModule.scanner.id]),
    );
  });

  test('setLocale / setCurrency / setEnabledModules update state', () {
    final c = OnboardingFlowController();
    c.setLocale('ar');
    c.setCurrency('AED');
    c.setEnabledModules(['utilities', 'expenses']);
    expect(c.state.inProgress.locale, 'ar');
    expect(c.state.inProgress.currency, 'AED');
    expect(c.state.inProgress.enabledModules, ['utilities', 'expenses']);
  });

  test('only user choices count as picked (not the seeded defaults)', () {
    final c = OnboardingFlowController(initialLocale: 'de');
    expect(c.pickedFields, isEmpty);
    // Following the app language as it loads is a seed, not a pick.
    c.setLocale('ar', picked: false);
    expect(c.pickedFields, isEmpty);
    c.setCurrency('AED');
    expect(c.pickedFields, {kDraftPickedCurrency});
    c.setLocale('en');
    expect(c.pickedFields, {kDraftPickedCurrency, kDraftPickedLocale});
    // A later seed doesn't undo the pick.
    c.setLocale('de', picked: false);
    expect(c.pickedFields, contains(kDraftPickedLocale));
  });

  test('next / back increments and decrements stepIndex', () {
    final c = OnboardingFlowController();
    c.next();
    c.next();
    expect(c.state.stepIndex, 2);
    c.back();
    expect(c.state.stepIndex, 1);
  });

  test('finish returns a populated snapshot', () {
    final c = OnboardingFlowController();
    c.next();
    c.next();
    c.next();
    c.next();
    final finished = c.finishSnapshot();
    expect(finished.locale, isNotEmpty);
    expect(finished.currency, isNotEmpty);
    expect(finished.enabledModules, isNotEmpty);
  });
}
