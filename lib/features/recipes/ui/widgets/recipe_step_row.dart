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
  final filename = 'step_${step.position}${extension.isEmpty ? '.jpg' : extension}';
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

class RecipeStepRow extends ConsumerWidget {
  const RecipeStepRow({super.key, required this.recipeId, required this.step});

  final String recipeId;
  final RecipeStepOut step;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    final textContent = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: l10n.recipeDetailStepNumber(step.position),
          child: ExcludeSemantics(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.accentSoft,
                shape: BoxShape.circle,
              ),
              child: SizedBox.square(
                dimension: 32,
                child: Center(
                  child: Text(
                    '${step.position}',
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.accentDeep,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: HoomiSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (step.title.isNotEmpty) ...[
                Text(
                  step.title,
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
              ],
              if (step.body.isNotEmpty)
                Text(
                  step.body,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colors.inkSoft,
                    height: 1.45,
                  ),
                ),
              if (step.subSteps.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: HoomiSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final subStep in step.subSteps)
                        Padding(
                          padding: const EdgeInsets.only(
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
                              const SizedBox(width: HoomiSpacing.xs),
                              Expanded(
                                child: Text(
                                  subStep.text,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colors.inkSoft,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              if (step.durationMinutes > 0) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.schedule_outlined,
                      size: 16,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      l10n.recipeMinutesShort(step.durationMinutes),
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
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
          final hasImage = step.imagePath.isNotEmpty;
          final stackImage = hasImage && constraints.maxWidth < 420;

          if (!hasImage) return textContent;

          final image = _StepImage(
            recipeId: recipeId,
            step: step,
            ref: ref,
          );

          if (stackImage) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                textContent,
                const SizedBox(height: HoomiSpacing.md),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 280),
                    child: AspectRatio(aspectRatio: 4 / 3, child: image),
                  ),
                ),
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: textContent),
              const SizedBox(width: HoomiSpacing.md),
              SizedBox(width: 96, height: 96, child: image),
            ],
          );
        },
      ),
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