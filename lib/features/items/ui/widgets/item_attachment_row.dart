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
    final actions = <(String, IconData, VoidCallback?)>[
      (l10n.previewAttachment, Icons.visibility_outlined, onPreview),
      (l10n.downloadAttachment, Icons.download_outlined, onDownload),
      (l10n.deleteAttachment, Icons.delete_outline, onDelete),
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: HoomiSpacing.xs),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Three icon buttons take 144dp; on narrow rows (or big text)
          // they would crush the title, so fold them into a menu.
          final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
          final compact =
              constraints.maxWidth - actions.length * 48 < 180 * scale;
          return Row(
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
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (compact)
                PopupMenuButton<int>(
                  tooltip: l10n.commonMore,
                  icon: Icon(Icons.more_vert, color: colors.onSurfaceVariant),
                  onSelected: (index) => actions[index].$3?.call(),
                  itemBuilder: (context) => [
                    for (var i = 0; i < actions.length; i++)
                      PopupMenuItem<int>(
                        value: i,
                        enabled: actions[i].$3 != null,
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(actions[i].$2),
                          title: Text(actions[i].$1),
                        ),
                      ),
                  ],
                )
              else
                for (final (label, icon, onTap) in actions)
                  IconButton(
                    tooltip: label,
                    onPressed: onTap,
                    icon: Icon(icon, color: colors.onSurfaceVariant),
                  ),
            ],
          );
        },
      ),
    );
  }
}
