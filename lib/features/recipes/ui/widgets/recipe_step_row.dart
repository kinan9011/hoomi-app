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
  final ext = p.extension(step.imagePath);
  final filename = 'step_${step.position}${ext.isEmpty ? '.jpg' : ext}';
  final controller = ref.read(
    recipeDetailControllerProvider(recipeId).notifier,
  );
  final croppedBytes = await result.croppedFile.readAsBytes();
  final ok = await controller.replaceStepPhoto(
    step.id,
    bytes: croppedBytes,
    filename: filename,
  );
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        ok ? l10n.imageViewerEditSynced : l10n.imageViewerEditSyncFailed,
      ),
    ),
  );
  return ok;
}

class RecipeStepRow extends ConsumerWidget {
  const RecipeStepRow({
    super.key,
    required this.recipeId,
    required this.step,
  });

  final String recipeId;
  final RecipeStepOut step;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: colors.accentSoft,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${step.position}',
                style: textTheme.titleMedium?.copyWith(
                  color: colors.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (step.title.isNotEmpty)
                  Text(step.title, style: textTheme.titleLarge),
                if (step.body.isNotEmpty)
                  Text(step.body, style: textTheme.bodyLarge),
                if (step.subSteps.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(
                      left: HoomiSpacing.lg,
                      top: HoomiSpacing.xs,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final sub in step.subSteps)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: HoomiSpacing.xs,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '• ',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colors.inkSoft,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    sub.text,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colors.inkSoft,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                if (step.durationMinutes > 0)
                  Text(
                    '${step.durationMinutes} min',
                    style: textTheme.bodyMedium
                        ?.copyWith(color: colors.inkSoft),
                  ),
              ],
            ),
          ),
          if (step.imagePath.isNotEmpty)
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(HoomiSpacing.radiusMd),
              child: HoomiNetworkImage(
                url: step.imagePath,
                width: 48,
                height: 48,
                thumbWidth: 96,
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
        ],
      ),
    );
  }
}
