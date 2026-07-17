import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemAttachmentRow extends ConsumerWidget {
  const ItemAttachmentRow({
    super.key,
    required this.attachment,
    this.onPreview,
    this.onDownload,
    this.onDelete,
  });

  final ItemAttachment attachment;
  final VoidCallback? onPreview;
  final VoidCallback? onDownload;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Container(
      margin: const EdgeInsets.only(bottom: HoomiSpacing.xs),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      child: Row(
        children: [
          Icon(Icons.attach_file, color: colors.onSurfaceVariant),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attachment.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                  ),
                ),
                Text(
                  attachment.mimeType ?? attachment.type,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.previewAttachment,
            onPressed: onPreview,
            icon: Icon(
              Icons.visibility_outlined,
              color: colors.onSurfaceVariant,
            ),
          ),
          IconButton(
            tooltip: l10n.downloadAttachment,
            onPressed: onDownload,
            icon: Icon(Icons.download_outlined, color: colors.onSurfaceVariant),
          ),
          IconButton(
            tooltip: l10n.deleteAttachment,
            onPressed: onDelete,
            icon: Icon(Icons.delete_outline, color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
