import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/core/widgets/image_viewer/image_actions.dart';
import 'package:hoomi_app/core/widgets/image_viewer/image_viewer_entry.dart';
import 'package:hoomi_app/core/widgets/image_viewer/viewer_image.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../data/recipe_detail_controller.dart';

Future<bool> _pushStepEdit(
  BuildContext context, {
  required WidgetRef ref,
  required String recipeId,
  required RecipeStepOut step,
  required ImageEditResult result,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final extension = p.extension(step.imagePath);
  final filename =
      'step_${step.position}${extension.isEmpty ? '.jpg' : extension}';
  final controller = ref.read(
    recipeDetailControllerProvider(recipeId).notifier,
  );
  final croppedBytes = await result.croppedFile.readAsBytes();
  if (!context.mounted) return false;
  final ok = await controller.replaceStepPhoto(
    step.id,
    bytes: croppedBytes,
    filename: filename,
  );
  if (!context.mounted) return false;
  messenger
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text(
          ok ? l10n.imageViewerEditSynced : l10n.imageViewerEditSyncFailed,
        ),
      ),
    );
  return ok;
}

/// "09:42" countdown label.
String formatStepTimer(Duration remaining) {
  // Round up so a fresh 5-minute timer reads 05:00, not 04:59.
  final totalSeconds = (remaining.inMilliseconds + 999) ~/ 1000;
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;
  final mm = minutes.toString().padLeft(2, '0');
  final ss = seconds.toString().padLeft(2, '0');
  return hours > 0 ? '$hours:$mm:$ss' : '$mm:$ss';
}

/// One recipe step: number, title, body, sub-steps, duration and photo.
///
/// When [done] is non-null the row is in cooking mode: tapping toggles the
/// step and the duration becomes a timer control.
class RecipeStepRow extends ConsumerWidget {
  const RecipeStepRow({
    super.key,
    required this.recipeId,
    required this.step,
    this.done,
    this.onToggleDone,
    this.timerRemaining,
    this.onStartTimer,
    this.onCancelTimer,
  });

  final String recipeId;
  final RecipeStepOut step;
  final bool? done;
  final VoidCallback? onToggleDone;

  /// Time left on this step's running timer; null when none is running.
  final Duration? timerRemaining;
  final VoidCallback? onStartTimer;
  final VoidCallback? onCancelTimer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final cooking = done != null;
    final isDone = done ?? false;
    final bodyColor = isDone ? colors.inkMuted : colors.inkSoft;

    final badge = DecoratedBox(
      decoration: BoxDecoration(
        color: isDone ? colors.success : colors.accentSoft,
        shape: BoxShape.circle,
      ),
      child: SizedBox.square(
        dimension: 32,
        child: Center(
          child: isDone
              ? Icon(Icons.check_rounded, size: 20, color: colors.surface)
              : Text(
                  '${step.position}',
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.accentDeep,
                    fontWeight: FontWeight.w800,
                  ),
                ),
        ),
      ),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (step.title.isNotEmpty) ...[
          Text(
            step.title,
            style: textTheme.titleMedium?.copyWith(
              color: isDone ? colors.inkMuted : colors.ink,
              fontWeight: FontWeight.w700,
              decoration: isDone ? TextDecoration.lineThrough : null,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
        ],
        if (step.body.isNotEmpty)
          Text(
            step.body,
            style: textTheme.bodyLarge?.copyWith(color: bodyColor, height: 1.5),
          ),
        if (step.subSteps.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          for (final subStep in step.subSteps)
            Padding(
              padding: const EdgeInsetsDirectional.only(
                start: HoomiSpacing.sm,
                bottom: HoomiSpacing.xs,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '•',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      subStep.text,
                      style: textTheme.bodyMedium?.copyWith(
                        color: bodyColor,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );

    final textColumn = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(child: badge),
        const SizedBox(width: HoomiSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tapping the text toggles the step while cooking.
              Semantics(
                container: true,
                checked: cooking ? isDone : null,
                label: l10n.recipeDetailStepNumber(step.position),
                hint: cooking ? l10n.recipeDetailCookToggleStepHint : null,
                onTap: cooking ? onToggleDone : null,
                child: cooking
                    ? InkWell(
                        onTap: onToggleDone,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                        child: details,
                      )
                    : details,
              ),
              if (step.durationMinutes > 0) ...[
                const SizedBox(height: HoomiSpacing.sm),
                _DurationControl(
                  minutes: step.durationMinutes,
                  cooking: cooking && !isDone,
                  remaining: timerRemaining,
                  onStart: onStartTimer,
                  onCancel: onCancelTimer,
                ),
              ],
            ],
          ),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (step.imagePath.isEmpty) return textColumn;

          final image = _StepImage(recipeId: recipeId, step: step, ref: ref);
          if (constraints.maxWidth < 420) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                textColumn,
                const SizedBox(height: HoomiSpacing.md),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 48),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 280),
                      child: AspectRatio(aspectRatio: 4 / 3, child: image),
                    ),
                  ),
                ),
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: textColumn),
              const SizedBox(width: HoomiSpacing.md),
              SizedBox(width: 112, height: 112, child: image),
            ],
          );
        },
      ),
    );
  }
}

class _DurationControl extends StatelessWidget {
  const _DurationControl({
    required this.minutes,
    required this.cooking,
    required this.remaining,
    required this.onStart,
    required this.onCancel,
  });

  final int minutes;
  final bool cooking;
  final Duration? remaining;
  final VoidCallback? onStart;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final label = l10n.recipeMinutesShort(minutes);
    final left = remaining;

    if (left != null) {
      return InputChip(
        avatar: Icon(Icons.timer_outlined, size: 18, color: colors.accentDeep),
        label: Text(
          formatStepTimer(left),
          style: textTheme.labelLarge?.copyWith(
            color: colors.accentDeep,
            fontWeight: FontWeight.w700,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        backgroundColor: colors.accentSoft,
        side: BorderSide.none,
        onDeleted: onCancel,
        deleteIcon: const Icon(Icons.close_rounded, size: 18),
        deleteButtonTooltipMessage: l10n.recipeDetailTimerCancel,
        onPressed: onCancel,
        tooltip: l10n.recipeDetailTimerCancel,
      );
    }

    if (cooking && onStart != null) {
      return ActionChip(
        avatar: Icon(Icons.play_arrow_rounded, size: 18, color: colors.ink),
        label: Text(label),
        tooltip: l10n.recipeDetailTimerStart(minutes),
        onPressed: onStart,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.schedule_outlined, size: 16, color: colors.inkMuted),
        const SizedBox(width: HoomiSpacing.xs),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: colors.inkMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _StepImage extends StatelessWidget {
  const _StepImage({
    required this.recipeId,
    required this.step,
    required this.ref,
  });

  final String recipeId;
  final RecipeStepOut step;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      button: true,
      label: l10n.recipeDetailOpenStepPhoto(step.position),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: HoomiNetworkImage(
          url: step.imagePath,
          width: double.infinity,
          height: double.infinity,
          thumbWidth: 320,
          heroTag: 'recipe-step-${step.id}',
          onTap: () => ImageViewer.openOne(
            context,
            image: ViewerImage.url(
              step.imagePath,
              heroTag: 'recipe-step-${step.id}',
              accessToken: ref.read(activeAuthTokenProvider),
            ),
            onEdit: (result) => _pushStepEdit(
              context,
              ref: ref,
              recipeId: recipeId,
              step: step,
              result: result,
            ),
          ),
        ),
      ),
    );
  }
}
