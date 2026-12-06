import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/logging/logs.dart';

const _onboardingCompleteKey = 'onboarding_complete';

/// State class for [OnboardingNotifier].
///
/// [isLoading] is true until the SharedPreferences read completes. This guards
/// against a race condition where the router redirect would see [isFirstRun] ==
/// true before the prefs value has been loaded (Pitfall 1 — RESEARCH.md).
class OnboardingState {
  const OnboardingState({required this.isLoading, required this.isFirstRun});

  final bool isLoading;
  final bool isFirstRun;
}

/// Manages first-run detection backed by SharedPreferences.
///
/// The provider calls [load] immediately on construction. The router redirect
/// must NOT redirect to `/onboarding` until [isLoading] is false — use both
/// conditions together: `!isLoading && isFirstRun`.
final firstRunProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
      return OnboardingNotifier()..load();
    });

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier()
    : super(const OnboardingState(isLoading: true, isFirstRun: true));

  /// Reads the [_onboardingCompleteKey] from SharedPreferences and updates
  /// state. Safe to call multiple times (idempotent after first call).
  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final done = prefs.getBool(_onboardingCompleteKey) ?? false;
      if (mounted) {
        state = OnboardingState(isLoading: false, isFirstRun: !done);
      }
    } catch (e) {
      // SharedPreferences not available (tests / platform edge cases).
      printLog('[OnboardingNotifier] load failed: $e');
      if (mounted) {
        state = const OnboardingState(isLoading: false, isFirstRun: true);
      }
    }
  }

  /// Marks onboarding as complete — persists to SharedPreferences and emits
  /// [isFirstRun] == false, triggering the router redirect.
  Future<void> complete() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_onboardingCompleteKey, true);
      if (mounted) {
        state = const OnboardingState(isLoading: false, isFirstRun: false);
      }
    } catch (e) {
      // Persist failed — still mark in-memory so the redirect fires.
      printLog('[OnboardingNotifier] complete persist failed: $e');
      if (mounted) {
        state = const OnboardingState(isLoading: false, isFirstRun: false);
      }
    }
  }
}
