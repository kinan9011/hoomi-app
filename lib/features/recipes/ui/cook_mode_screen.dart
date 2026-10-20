import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/recipe_detail_controller.dart';
import '../models/recipe_models.dart';
import 'widgets/recipe_cook_session.dart';
import 'widgets/recipe_step_row.dart' show formatStepTimer;

// The brief's pattern, case-insensitive ("10 Min."), and the unit must not
// run on into a word ("10 mint leaves", "5 minced cloves"). Arabic
// diacritics (tashkeel, U+064B–U+065F) may follow the unit ("دقيقةً"), so
// they are left out of the "more letters" class.
final _durationPattern = RegExp(
  r'(\d+)\s*(min|minute|minutes|Minute|Minuten|دقيقة|دقائق)'
  r'(?![A-Za-zÀ-ÿ\u0600-\u064A\u0660-\u06FF])',
  caseSensitive: false,
);

/// Minutes named in a step's text ("Cook for 10 minutes", "20 Minuten",
/// "١٠ دقائق"), or null. Arabic-Indic digits are read as ASCII digits.
int? cookStepMinutes(String text) {
  final normalized = text.replaceAllMapped(RegExp('[٠-٩۰-۹]'), (m) {
    final unit = m[0]!.codeUnitAt(0);
    final base = unit >= 0x06F0 ? 0x06F0 : 0x0660;
    return '${unit - base}';
  });
  final minutes = int.tryParse(
    _durationPattern.firstMatch(normalized)?.group(1) ?? '',
  );
  return minutes != null && minutes > 0 ? minutes : null;
}

/// The step cook mode is on, per recipe, for the app's lifetime: leaving
/// and returning resumes where the cook left off.
final cookStepIndexProvider = StateProvider.family<int, String>(
  (ref, recipeId) => 0,
);

/// Cook mode (`hoomi-details1.jsx:248-273`): one step at a time in large
/// text with a segmented progress bar, an optional step timer and Back /
/// Next. The screen stays awake while open.
class CookModeScreen extends ConsumerStatefulWidget {
  const CookModeScreen({super.key, required this.recipeId});

  final String recipeId;

  @override
  ConsumerState<CookModeScreen> createState() => _CookModeScreenState();
}

class _CookModeScreenState extends ConsumerState<CookModeScreen> {
  final RecipeCookSession _timers = RecipeCookSession();

  @override
  void initState() {
    super.initState();
    _timers
      ..addListener(_rebuild)
      ..onTimerFinished = _onTimerFinished;
    RecipeWakelock.acquire();
  }

  @override
  void dispose() {
    _timers
      ..removeListener(_rebuild)
      ..dispose();
    RecipeWakelock.release();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  /// No show-now local notification API exists, so a finished timer
  /// alerts in-app: haptic, the system alert sound and a toast.
  void _onTimerFinished(String stepId) {
    if (!mounted) return;
    final steps = ref.read(_detail).detail?.steps ?? const <RecipeStepOut>[];
    final step = steps.where((s) => s.id == stepId).firstOrNull;
    HapticFeedback.heavyImpact();
    SystemSound.play(SystemSoundType.alert);
    if (step == null) return;
    showHToast(
      context,
      AppLocalizations.of(context)!.recipeDetailTimerDone(step.position),
      icon: Icons.timer_rounded,
    );
  }

  AutoDisposeStateNotifierProvider<RecipeDetailController, RecipeDetailState>
  get _detail => recipeDetailControllerProvider(widget.recipeId);

  StateController<int> get _index =>
      ref.read(cookStepIndexProvider(widget.recipeId).notifier);

  void _leave() {
    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    } else {
      GoRouter.maybeOf(context)?.go(Routes.recipesDetail_(id: widget.recipeId));
    }
  }

  void _finish() {
    final l10n = AppLocalizations.of(context)!;
    _index.state = 0;
    showHToast(context, l10n.cookEnjoyMeal, icon: Icons.restaurant_rounded);
    _leave();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(_detail);
    final recipe = state.detail;
    final desk = MediaQuery.sizeOf(context).width >= 900;

    final Widget body;
    if (recipe == null) {
      body = Column(
        children: [
          _topRow(context, l10n, name: '', counter: null),
          Expanded(
            child: state.status == RecipeDetailStatus.failure
                ? ErrorView(
                    message: l10n.recipeDetailError,
                    retryLabel: l10n.recipeDetailRetry,
                    onRetry: ref.read(_detail.notifier).retry,
                  )
                : state.status == RecipeDetailStatus.notFound
                ? Center(
                    child: Text(
                      l10n.recipeDetailNotFoundTitle,
                      style: hText(context, 17, weight: FontWeight.w700),
                    ),
                  )
                : LoadingView(
                    message: l10n.recipeDetailLoading,
                    semanticsLabel: l10n.recipeDetailLoading,
                  ),
          ),
        ],
      );
    } else {
      body = _cook(context, l10n, recipe);
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: desk
              ? const EdgeInsets.fromLTRB(80, 28, 80, 40)
              : const EdgeInsets.fromLTRB(20, 10, 20, 24),
          child: body,
        ),
      ),
    );
  }

  Widget _topRow(
    BuildContext context,
    AppLocalizations l10n, {
    required String name,
    required String? counter,
  }) {
    final g = context.glass;
    return Row(
      children: [
        // Flexible: at large text the label ellipsizes instead of pushing
        // the step counter off screen.
        Flexible(
          flex: 2,
          child: SizedBox(
            height: 44,
            child: HButton.glass(
              small: true,
              icon: Icons.close_rounded,
              label: l10n.cookStop,
              onPressed: _leave,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: hText(
              context,
              15,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
        ),
        const SizedBox(width: 10),
        if (counter != null)
          Text(
            counter,
            textDirection: TextDirection.ltr,
            style: hText(context, 15, weight: FontWeight.w800),
          ),
      ],
    );
  }

  Widget _cook(BuildContext context, AppLocalizations l10n, RecipeOut recipe) {
    final g = context.glass;
    final steps = recipe.steps;
    if (steps.isEmpty) {
      return Column(
        children: [
          _topRow(context, l10n, name: recipe.name, counter: null),
          Expanded(
            child: Center(
              child: Text(
                l10n.recipeDetailStepsEmpty,
                style: hText(context, 17, weight: FontWeight.w700),
              ),
            ),
          ),
        ],
      );
    }

    final i = ref
        .watch(cookStepIndexProvider(widget.recipeId))
        .clamp(0, steps.length - 1);
    final step = steps[i];
    final last = i == steps.length - 1;
    final title = step.title.trim();
    final text = step.body.trim().isNotEmpty ? step.body.trim() : title;
    final minutes = step.durationMinutes > 0
        ? step.durationMinutes
        : cookStepMinutes('$title $text');
    final remaining = _timers.timerRemaining(step.id);
    final animate = !MediaQuery.disableAnimationsOf(context);

    final content = Column(
      key: ValueKey(step.id),
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          [
            l10n.recipeDetailStepNumber(i + 1),
            if (title.isNotEmpty && title != text) title,
          ].join(' · '),
          style: hText(
            context,
            15,
            weight: FontWeight.w800,
            color: g.accentText,
          ),
        ),
        const SizedBox(height: 22),
        Text(
          text,
          style: hText(
            context,
            30,
            weight: FontWeight.w800,
            height: 1.3,
            letterSpacing: -0.4,
          ),
        ),
        for (final sub in step.subSteps) ...[
          const SizedBox(height: 10),
          Text(
            '• ${sub.text}',
            style: hText(
              context,
              18,
              weight: FontWeight.w600,
              color: g.inkSoft,
            ),
          ),
        ],
        if (minutes != null) ...[
          const SizedBox(height: 22),
          remaining == null
              ? HButton.tonal(
                  icon: Icons.timer_rounded,
                  label: l10n.cookStartTimer(minutes),
                  onPressed: () =>
                      _timers.startTimer(step.id, Duration(minutes: minutes)),
                )
              : Row(
                  children: [
                    Flexible(
                      child: Semantics(
                        liveRegion: true,
                        child: HButton.tonal(
                          icon: Icons.timer_rounded,
                          label: formatStepTimer(remaining),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    HIconButton(
                      icon: Icons.close_rounded,
                      label: l10n.recipeDetailTimerCancel,
                      size: 50,
                      onPressed: () => _timers.cancelTimer(step.id),
                    ),
                  ],
                ),
        ],
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _topRow(
          context,
          l10n,
          name: recipe.name,
          counter: '${i + 1} / ${steps.length}',
        ),
        const SizedBox(height: 16),
        Semantics(
          label: l10n.cookProgress(i + 1, steps.length),
          child: ExcludeSemantics(
            child: Row(
              children: [
                for (var j = 0; j < steps.length; j++) ...[
                  if (j > 0) const SizedBox(width: 4),
                  Expanded(
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: j <= i ? g.accent : g.hair,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight - 32),
                child: AnimatedSwitcher(
                  duration: animate
                      ? const Duration(milliseconds: 220)
                      : Duration.zero,
                  child: content,
                ),
              ),
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 60,
                child: HButton.glass(
                  icon: Icons.arrow_back_rounded,
                  label: l10n.commonBack,
                  full: true,
                  onPressed: i == 0 ? null : () => _index.state = i - 1,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 60,
                child: HButton(
                  icon: last
                      ? Icons.check_rounded
                      : Icons.arrow_forward_rounded,
                  label: last ? l10n.cookFinished : l10n.cookNextStep,
                  full: true,
                  onPressed: last ? _finish : () => _index.state = i + 1,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
