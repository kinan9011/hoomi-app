import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/enabled_modules_store.dart';
import '../../shell/data/shell_layout_controller.dart';
import '../../shell/models/shell_layout.dart';
import '../data/onboarding_config.dart';
import '../data/onboarding_draft_store.dart';
import '../data/onboarding_flow_controller.dart';
import '../data/onboarding_flush_service.dart';
import '../data/onboarding_notifier.dart';
import 'wizard/intro_step.dart';
import 'wizard/language_step.dart';
import 'wizard/look_step.dart';
import 'wizard/module_step.dart';
import 'wizard/wizard_scaffold.dart';

/// First-run onboarding wizard (`hoomi-screens2.jsx:358-411`), shown before
/// sign-in: welcome → language & currency → apps → look.
///
/// Step composition and order come from config in `Env`
/// (`resolveOnboardingSteps()`), held on [OnboardingFlowController]'s state.
/// Finish saves the draft (flushed after sign-in by `OnboardingFlushService`,
/// which also sets up the apps and layout) and clears `firstRunProvider`,
/// after which the GoRouter redirect sends the user to /login.
///
/// [replay] (`/onboarding?replay=1`, "Show welcome again" in More, signed
/// in): only apps and look, starting from the current modules (captured once
/// they have loaded, so later module changes never restart it); finish
/// applies the picks and layout right away and returns to More. A
/// customised layout is only replaced after a confirm. Null reads
/// the `replay` query parameter of the current route.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key, this.replay});

  final bool? replay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isReplay =
        replay ??
        (GoRouter.maybeOf(context) != null &&
            GoRouterState.of(context).uri.queryParameters['replay'] == '1');
    if (!isReplay) return const _Wizard(replay: false);
    return const _ReplayWizard();
  }
}

/// A wizard of its own, so replaying never touches a first-run draft. Waits
/// for the enabled modules to load (a cold-start deep link would otherwise
/// seed core only and turn the user's apps off on Done), then seeds the
/// wizard once; picks live in it until Done.
class _ReplayWizard extends ConsumerStatefulWidget {
  const _ReplayWizard();

  @override
  ConsumerState<_ReplayWizard> createState() => _ReplayWizardState();
}

class _ReplayWizardState extends ConsumerState<_ReplayWizard> {
  List<Override>? _overrides;

  @override
  Widget build(BuildContext context) {
    final modules = ref.watch(enabledModulesControllerProvider);
    if (_overrides == null) {
      if (!ref.read(enabledModulesControllerProvider.notifier).loaded) {
        return const Scaffold(body: LoadingView());
      }
      _overrides = [
        onboardingFlowProvider.overrideWith(
          (_) => OnboardingFlowController.replay(modules),
        ),
      ];
    }
    return ProviderScope(
      overrides: _overrides!,
      child: const _Wizard(replay: true),
    );
  }
}

class _Wizard extends ConsumerStatefulWidget {
  const _Wizard({required this.replay});

  final bool replay;

  @override
  ConsumerState<_Wizard> createState() => _WizardState();
}

class _WizardState extends ConsumerState<_Wizard> {
  bool _busy = false;

  Future<void> _finish() async {
    if (_busy) return;
    if (widget.replay) {
      // A customised Home, bar or sidebar is only replaced after a confirm;
      // Cancel keeps everything (modules and layout) and stays here. Busy
      // without a rebuild: no spinner behind the sheet, no second sheet.
      _busy = true;
      final ok = await _confirmReplaceLayout();
      _busy = false;
      if (!ok || !mounted) return;
    }
    setState(() => _busy = true);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);
    final snapshot = flowCtl.finishSnapshot();
    final modules = ref.read(enabledModulesControllerProvider.notifier);
    if (widget.replay) {
      final layout = ref.read(shellLayoutControllerProvider.notifier);
      // Back to More right away; the picks apply behind it.
      context.go(Routes.more_);
      try {
        await applyOnboardingModules(modules, layout, snapshot.enabledModules);
      } catch (e, st) {
        printError(e, st, '[Onboarding] replay finish');
      }
      return;
    }
    final l = AppLocalizations.of(context)!;
    final draftStore = ref.read(onboardingDraftStoreProvider);
    final firstRun = ref.read(firstRunProvider.notifier);
    try {
      // Not signed in yet: keep the choices locally; OnboardingFlushService
      // PATCHes them and sets up the layout after sign-in.
      await draftStore.save(snapshot, picked: flowCtl.pickedFields);
      // The enabled-modules controller loaded (core only) before onboarding
      // ran and caches that load; push the picks in so the drawer updates
      // without an app restart.
      await modules.setAll(snapshot.enabledModules);
      await firstRun.complete();
    } catch (e, st) {
      printError(e, st, '[Onboarding] finish');
      if (mounted) {
        showHToast(context, l.onboardingFinishError, icon: Icons.error_rounded);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// True when the replay may apply its layout: the current layout is the
  /// default one (nothing to lose; `updatedAt` ignored), or the user
  /// confirmed replacing their customised Home, bar and sidebar.
  Future<bool> _confirmReplaceLayout() async {
    // A cold-start deep link may get here before the layout has loaded.
    await ref.read(shellLayoutControllerProvider.notifier).load();
    final current = ref.read(shellLayoutControllerProvider);
    if (current.copyWith(updatedAt: 0, importPromptSeen: false) ==
        defaultShellLayout()) {
      return true;
    }
    if (!mounted) return false;
    final l = AppLocalizations.of(context)!;
    return ConfirmDeleteSheet.show(
      context,
      icon: Icons.dashboard_customize_rounded,
      title: l.onboardingReplayReplaceTitle,
      description: l.onboardingReplayReplaceBody,
      destructiveLabel: l.onboardingReplayReplaceConfirm,
      keepLabel: l.cancel,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final ctl = ref.read(onboardingFlowProvider.notifier);
    final index = flow.stepIndex.clamp(0, flow.steps.length - 1);
    final step = flow.steps[index];
    final last = index == flow.steps.length - 1;
    final intro = step.kind == OnboardingStepKind.intro;

    final (String name, Widget body) = switch (step.kind) {
      OnboardingStepKind.intro => (
        step.introKey ?? 'welcome',
        IntroStep(introKey: step.introKey ?? 'welcome'),
      ),
      OnboardingStepKind.language => ('language', const LanguageStep()),
      OnboardingStepKind.modules => ('modules', const ModuleStep()),
      OnboardingStepKind.look => ('look', const LookStep()),
    };

    return WizardScaffold(
      bodyKey: ValueKey('wizard.$name'),
      body: body,
      centerBody: intro,
      stepIndex: index,
      totalSteps: flow.steps.length,
      busy: _busy,
      onBack: index > 0
          ? ctl.back
          : (widget.replay ? () => context.go(Routes.more_) : null),
      onSkip: intro || last ? null : ctl.skip,
      primaryLabel: last
          ? (widget.replay ? l.onboardingDone : l.onboardingContinueToSignIn)
          : intro
          ? IntroStep.contentFor(l, step.introKey ?? 'welcome').cta
          : l.onboardingContinue,
      primaryIcon: last ? Icons.check_rounded : null,
      onPrimary: last ? _finish : ctl.next,
    );
  }
}
