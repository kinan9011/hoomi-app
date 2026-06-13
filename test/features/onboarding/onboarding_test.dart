import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_notifier.dart';

void main() {
  group('OnboardingState', () {
    test('initial state has isLoading true', () {
      const state = OnboardingState(isLoading: true, isFirstRun: true);
      expect(state.isLoading, isTrue);
    });

    test('initial state has isFirstRun true', () {
      const state = OnboardingState(isLoading: true, isFirstRun: true);
      expect(state.isFirstRun, isTrue);
    });

    test('completed state has isFirstRun false', () {
      const state = OnboardingState(isLoading: false, isFirstRun: false);
      expect(state.isFirstRun, isFalse);
    });

    test('completed state has isLoading false', () {
      const state = OnboardingState(isLoading: false, isFirstRun: false);
      expect(state.isLoading, isFalse);
    });
  });

  group('OnboardingNotifier', () {
    test('initial state has isLoading true and isFirstRun true', () {
      final notifier = OnboardingNotifier();
      expect(notifier.state.isLoading, isTrue);
      expect(notifier.state.isFirstRun, isTrue);
      notifier.dispose();
    });

    test('load handles SharedPreferences failure gracefully', () async {
      final notifier = OnboardingNotifier();
      // load() will fail in test env (no SharedPreferences platform impl)
      // but the notifier catches the error and sets isLoading = false
      await notifier.load();
      expect(notifier.state.isLoading, isFalse);
      notifier.dispose();
    });
  });
}
