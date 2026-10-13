import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';
import 'item_attachment_row.dart';

class ItemAttachmentSheet extends StatelessWidget {
  const ItemAttachmentSheet({
    super.key,
    required this.attachments,
    this.onPreview,
    this.onDownload,
    this.onDelete,
  });

  final List<ItemAttachment> attachments;
  final ValueChanged<ItemAttachment>? onPreview;
  final ValueChanged<ItemAttachment>? onDownload;
  final ValueChanged<ItemAttachment>? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.attachmentsTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              IconButton(
                tooltip: l10n.closeAttachments,
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (attachments.isEmpty)
            EmptyStateView(
              icon: Icons.attach_file_outlined,
              title: l10n.noAttachments,
              subtitle: l10n.attachmentsEmptyBody,
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 360),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: attachments.length,
                separatorBuilder: (_, separatorIndex) =>
                    const Divider(height: 1),
                itemBuilder: (context, index) {
                  final attachment = attachments[index];
                  return ItemAttachmentRow(
                    attachment: attachment,
                    onPreview: onPreview == null
                        ? null
                        : () => onPreview!(attachment),
                    onDownload: onDownload == null
                        ? null
                        : () => onDownload!(attachment),
                    onDelete: onDelete == null
                        ? null
                        : () => onDelete!(attachment),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
