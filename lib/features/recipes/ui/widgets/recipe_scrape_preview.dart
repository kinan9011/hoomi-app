import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../models/recipe_models.dart';

class RecipeScrapePreview extends StatelessWidget {
  const RecipeScrapePreview({
    super.key,
    required this.scrapeResult,
  });

  final RecipeScrapeResponse scrapeResult;

  Widget _imageFallback(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Icon(
        Icons.image_outlined,
        color: colors.inkSoft,
        size: 32,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final tags = scrapeResult.tags ?? const <String>[];

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: colors.info.withValues(alpha: 0.4),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: HoomiCard(
        padding: EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (scrapeResult.partial)
              Container(
                margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                  vertical: HoomiSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: colors.warning.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  border: Border.all(
                    color: colors.warning.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.warning_amber_rounded,
                        size: 16, color: colors.warning),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      'Partial scrape — review carefully',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (scrapeResult.imageUrl.isNotEmpty)
                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(HoomiSpacing.radiusMd),
                    child: HoomiNetworkImage(
                      url: scrapeResult.imageUrl,
                      width: 80,
                      height: 80,
                      thumbWidth: 160,
                    ),
                  )
                else
                  _imageFallback(context, Object(), null),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        scrapeResult.recipe.name,
                        style: textTheme.titleLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (scrapeResult.recipe.description != null) ...[
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          scrapeResult.recipe.description!,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.inkSoft,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (tags.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: [
                  for (final tag in tags)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                        vertical: HoomiSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surfaceAlt,
                        borderRadius:
                            BorderRadius.circular(HoomiSpacing.radiusFull),
                      ),
                      child: Text(
                        tag,
                        style: textTheme.bodySmall,
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
