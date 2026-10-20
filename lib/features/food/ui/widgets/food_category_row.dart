import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart' show foodCardShouldStack;

/// One category in the categories list: icon, name, description, item
/// count and edit/delete actions (inline on wide rows, a menu on phones),
/// on a glass card.
///
/// Built from a plain Row rather than a ListTile so the name always keeps
/// the remaining width and wraps by word, never letter by letter.
class FoodCategoryRow extends StatelessWidget {
  const FoodCategoryRow({
    super.key,
    required this.category,
    required this.onEdit,
    required this.onDelete,
    this.onTap,
  });

  final FoodCategoryOut category;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
    final hasDescription = category.description.trim().isNotEmpty;

    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 4, 10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final inlineActions = constraints.maxWidth > 600 * scale;
          final thumb = HThumb(
            icon: Icons.category_rounded,
            hue: HoomiModule.food.hue,
            size: 46,
          );
          final texts = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                category.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 16, weight: FontWeight.w700),
              ),
              if (hasDescription) ...[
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
                l10n.foodByLocationItemCount(category.itemCount),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 12.5, color: g.inkMuted),
              ),
            ],
          );
          final actions = inlineActions
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: l10n.foodCategoryEdit,
                      onPressed: onEdit,
                      color: g.accentText,
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: l10n.foodCategoryDelete,
                      onPressed: onDelete,
                      color: g.danger.fg,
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
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.edit_outlined),
                        title: Text(l10n.foodCategoryEdit),
                      ),
                    ),
                    PopupMenuItem(
                      value: _CategoryAction.delete,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(Icons.delete_outline, color: g.danger.fg),
                        title: Text(
                          l10n.foodCategoryDelete,
                          style: TextStyle(color: g.danger.fg),
                        ),
                      ),
                    ),
                  ],
                );

          // Phone width + large text: thumb and actions on top, the name gets
          // the full card width instead of breaking letter by letter.
          if (foodCardShouldStack(
            context,
            constraints.maxWidth - (inlineActions ? 160 : 126),
          )) {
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

enum _CategoryAction { edit, delete }
