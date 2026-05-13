import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemAttachmentRow extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SizedBox(
      height: 72,
      child: Row(
        children: [
          const Icon(Icons.attach_file),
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
                ),
                Text(
                  attachment.mimeType ?? attachment.type,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.previewAttachment,
            onPressed: onPreview,
            icon: const Icon(Icons.visibility_outlined),
          ),
          IconButton(
            tooltip: l10n.downloadAttachment,
            onPressed: onDownload,
            icon: const Icon(Icons.download_outlined),
          ),
          IconButton(
            tooltip: l10n.deleteAttachment,
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}
