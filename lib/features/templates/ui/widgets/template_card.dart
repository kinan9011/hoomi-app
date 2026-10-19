import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../data/templates_providers.dart';
import 'template_actions.dart';

enum _TemplateAction { edit, duplicate, createItem, delete }

/// One row of the templates list: tap opens the detail, the menu offers the
/// actions the user is allowed to run.
class TemplateCard extends ConsumerWidget {
  const TemplateCard({super.key, required this.template});

  final ItemTemplateSummary template;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final can = ref.watch(templatePermissionsProvider);
    final description = template.description?.trim() ?? '';

    final actions = [
      if (can.edit)
        (_TemplateAction.edit, Icons.edit_outlined, l10n.templatesEditAction),
      if (can.create) ...[
        (
          _TemplateAction.createItem,
          Icons.add_box_outlined,
          l10n.templatesCreateItemAction,
        ),
        (
          _TemplateAction.duplicate,
          Icons.content_copy_outlined,
          l10n.templatesDuplicateAction,
        ),
      ],
      if (can.delete)
        (
          _TemplateAction.delete,
          Icons.delete_outline,
          l10n.templatesDeleteAction,
        ),
    ];

    return Card(
      elevation: 0,
      color: colors.surfaceAlt,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsetsDirectional.only(
          start: HoomiSpacing.md,
          end: HoomiSpacing.xs,
          top: HoomiSpacing.xs,
          bottom: HoomiSpacing.xs,
        ),
        onTap: () => context.push(Routes.templateDetail_(id: template.id)),
        leading: CircleAvatar(
          backgroundColor: colors.accentSoft,
          foregroundColor: colors.accent,
          child: const Icon(Icons.copy_all_outlined),
        ),
        title: Text(
          template.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontWeight: FontWeight.w700, color: colors.ink),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (description.isNotEmpty)
              Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: colors.inkMuted),
              ),
            Text(
              l10n.templatesUsageCount(template.usageCount),
              style: TextStyle(color: colors.inkMuted),
            ),
          ],
        ),
        trailing: actions.isEmpty
            ? null
            : PopupMenuButton<_TemplateAction>(
                tooltip: l10n.itemTemplatesMoreActions(template.name),
                icon: Icon(Icons.more_vert, color: colors.inkMuted),
                onSelected: (action) => _run(context, action),
                itemBuilder: (_) => [
                  for (final (value, icon, label) in actions)
                    PopupMenuItem(
                      value: value,
                      child: _MenuRow(
                        icon: icon,
                        label: label,
                        color: value == _TemplateAction.delete
                            ? colors.danger
                            : null,
                      ),
                    ),
                ],
              ),
      ),
    );
  }

  void _run(BuildContext context, _TemplateAction action) {
    switch (action) {
      case _TemplateAction.edit:
        editTemplateById(context, template.id);
      case _TemplateAction.duplicate:
        duplicateTemplateWithFeedback(
          context,
          id: template.id,
          name: template.name,
        );
      case _TemplateAction.createItem:
        createItemFromTemplateById(context, template.id);
      case _TemplateAction.delete:
        deleteTemplateWithConfirm(
          context,
          id: template.id,
          name: template.name,
        );
    }
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: HoomiSpacing.sm),
        Flexible(
          child: Text(label, style: TextStyle(color: color)),
        ),
      ],
    );
  }
}
