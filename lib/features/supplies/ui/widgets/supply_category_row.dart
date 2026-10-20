import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../models/supplies_models.dart';

/// One supply category on a glass card: icon, name, description, item count
/// (so a category in use is recognisable before deleting) and edit/delete
/// (inline on wide rows, a menu otherwise).
class SupplyCategoryRow extends StatelessWidget {
  const SupplyCategoryRow({
    super.key,
    required this.category,
    required this.onEdit,
    required this.onDelete,
    this.onTap,
  });

  final SupplyCategoryOut category;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 4, 10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showInlineActions =
              constraints.maxWidth >= 720 && !HoomiOneUi.isLargeText(context);
          final thumb = HThumb(
            icon: Icons.category_rounded,
            hue: HoomiModule.supplies.hue,
            size: 46,
          );
          final texts = Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                category.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 16, weight: FontWeight.w700),
              ),
              if (category.description.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  category.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 13.5, color: g.inkSoft),
                ),
              ],
              const SizedBox(height: 2),
              Text(
                l10n.suppliesCatItemCount(category.itemCount),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 12.5, color: g.inkMuted),
              ),
            ],
          );
          final actions = showInlineActions
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: l10n.pantryCategoryEdit,
                      onPressed: onEdit,
                      color: g.accentText,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton(
                      tooltip: l10n.pantryCategoryDeleteTitle,
                      onPressed: onDelete,
                      color: g.danger.fg,
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                )
              : PopupMenuButton<_CategoryAction>(
                  tooltip: l10n.actions,
                  icon: Icon(Icons.more_horiz_rounded, color: g.inkSoft),
                  onSelected: (action) => switch (action) {
                    _CategoryAction.edit => onEdit(),
                    _CategoryAction.delete => onDelete(),
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: _CategoryAction.edit,
                      child: _MenuRow(
                        icon: Icons.edit_outlined,
                        label: l10n.pantryCategoryEdit,
                      ),
                    ),
                    PopupMenuItem(
                      value: _CategoryAction.delete,
                      child: _MenuRow(
                        icon: Icons.delete_outline,
                        label: l10n.pantryCategoryDeleteTitle,
                        color: g.danger.fg,
                      ),
                    ),
                  ],
                );

          // Phone width + large text: thumb and actions on top, the name gets
          // the full card width instead of breaking letter by letter.
          final textScale = MediaQuery.textScalerOf(context).scale(1);
          if (constraints.maxWidth - (showInlineActions ? 160 : 126) <
              100 * textScale) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [thumb, const Spacer(), actions]),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 10),
                  child: texts,
                ),
              ],
            );
          }
          return Row(
            children: [
              thumb,
              const SizedBox(width: 14),
              Expanded(child: texts),
              actions,
            ],
          );
        },
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final foreground = color ?? context.glass.ink;
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: HoomiOneUi.minimumTouchTarget,
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: 8),
          Expanded(
            child: Text(label, style: hText(context, 15, color: foreground)),
          ),
        ],
      ),
    );
  }
}

enum _CategoryAction { edit, delete }
