import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../_shared/module_definitions.dart';
import '../../preferences/models/user_preferences.dart';
import '../../settings/data/locale_notifier.dart';
import 'onboarding_config.dart';
import 'onboarding_draft_store.dart';

class OnboardingFlowState {
  const OnboardingFlowState({
    required this.stepIndex,
    required this.inProgress,
    required this.steps,
    this.picked = const <String>{},
  });

  final int stepIndex;
  final UserPreferences inProgress;
  final List<OnboardingStep> steps;

  /// Draft fields the user chose in the wizard ([kDraftPickedLocale],
  /// [kDraftPickedCurrency]) rather than left at their seeded defaults.
  final Set<String> picked;

  int get totalSteps => steps.length;

  OnboardingFlowState copyWith({
    int? stepIndex,
    UserPreferences? inProgress,
    List<OnboardingStep>? steps,
    Set<String>? picked,
  }) => OnboardingFlowState(
    stepIndex: stepIndex ?? this.stepIndex,
    inProgress: inProgress ?? this.inProgress,
    steps: steps ?? this.steps,
    picked: picked ?? this.picked,
  );
}

class OnboardingFlowController extends StateNotifier<OnboardingFlowState> {
  /// [initialLocale] is the language the app shows now, so Skip (past the
  /// language step) saves that one and its tile starts selected.
  OnboardingFlowController({String initialLocale = 'en'})
    : super(_initial(resolveOnboardingSteps(), locale: initialLocale));

  /// "Show welcome again": apps and look only, starting from the modules the
  /// signed-in user has on now.
  OnboardingFlowController.replay(Iterable<String> enabledModules)
    : super(
        _initial(
          replayOnboardingSteps(),
          enabledModules: {
            for (final m in coreModules) m.id,
            ...enabledModules,
          }.toList(),
        ),
      );

  static OnboardingFlowState _initial(
    List<OnboardingStep> steps, {
    List<String>? enabledModules,
    String locale = 'en',
  }) => OnboardingFlowState(
    stepIndex: 0,
    steps: steps,
    inProgress: UserPreferences(
      locale: locale,
      currency: 'EUR',
      enabledModules: enabledModules ?? [for (final m in coreModules) m.id],
    ),
  );

  /// [picked] false: following the app language as it loads (a seed, not
  /// the user's choice), so an existing account's saved locale is kept.
  void setLocale(String locale, {bool picked = true}) => state = state.copyWith(
    inProgress: state.inProgress.copyWith(locale: locale),
    picked: picked ? {...state.picked, kDraftPickedLocale} : null,
  );

  void setCurrency(String currency) => state = state.copyWith(
    inProgress: state.inProgress.copyWith(currency: currency),
    picked: {...state.picked, kDraftPickedCurrency},
  );

  void setEnabledModules(List<String> ids) => state = state.copyWith(
    inProgress: state.inProgress.copyWith(enabledModules: ids),
  );

  void next() => state = state.copyWith(
    stepIndex: (state.stepIndex + 1).clamp(0, state.steps.length - 1),
  );

  void back() => state = state.copyWith(
    stepIndex: (state.stepIndex - 1).clamp(0, state.steps.length - 1),
  );

  /// "Skip": straight to the last step.
  void skip() => state = state.copyWith(stepIndex: state.steps.length - 1);

  UserPreferences finishSnapshot() => state.inProgress;

  /// Draft fields the user chose (saved with the draft; see
  /// [OnboardingDraftStore.readPicked]).
  Set<String> get pickedFields => state.picked;
}

/// Languages the wizard offers; anything else starts on English.
const _wizardLocales = {'en', 'de', 'ar'};

String? _wizardLocale(Locale? locale) =>
    _wizardLocales.contains(locale?.languageCode) ? locale!.languageCode : null;

/// Starts on the language the app shows (the saved app language, else the
/// device's) and follows it when the saved one finishes loading later.
final onboardingFlowProvider =
    StateNotifierProvider<OnboardingFlowController, OnboardingFlowState>((ref) {
      final c = OnboardingFlowController(
        initialLocale:
            _wizardLocale(
              ref.read(localeNotifierProvider) ??
                  WidgetsBinding.instance.platformDispatcher.locale,
            ) ??
            'en',
      );
      ref.listen(localeNotifierProvider, (_, next) {
        final code = _wizardLocale(next);
        if (code != null) c.setLocale(code, picked: false);
      });
      return c;
    });
