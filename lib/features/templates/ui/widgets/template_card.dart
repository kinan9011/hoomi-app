import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../items/models/item_models.dart';
import '../../data/templates_providers.dart';
import 'template_actions.dart';

enum _TemplateAction { edit, duplicate, delete }

/// One templates row (`TemplatesScreen`, `hoomi-screens3.jsx:325`): hue-215
/// thumb, name, description, usage, a tonal "Use" and a menu with the other
/// actions.
class TemplateCard extends ConsumerWidget {
  const TemplateCard({super.key, required this.template});

  final ItemTemplateSummary template;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final can = ref.watch(templatePermissionsProvider);
    // The list model has no defaults (backend handoff: add them to
    // ItemTemplateSummary), so the row shows the description.
    final line = template.description?.trim() ?? '';
    // Narrow or large text: "Use" goes under the text, not beside it.
    final stacked =
        MediaQuery.sizeOf(context).width < 360 ||
        MediaQuery.textScalerOf(context).scale(1) > 1.3;

    final actions = [
      if (can.edit)
        (_TemplateAction.edit, Icons.edit_outlined, l10n.templatesEditAction),
      if (can.create)
        (
          _TemplateAction.duplicate,
          Icons.content_copy_outlined,
          l10n.templatesDuplicateAction,
        ),
      if (can.delete)
        (
          _TemplateAction.delete,
          Icons.delete_outline,
          l10n.templatesDeleteAction,
        ),
    ];

    final use = can.create
        ? HButton.tonal(
            label: l10n.templatesUse,
            tooltip: l10n.itemTemplatesCreateItemTitle,
            onPressed: () => createItemFromTemplateById(context, template.id),
          )
        : null;
    final menu = actions.isEmpty
        ? null
        : PopupMenuButton<_TemplateAction>(
            tooltip: l10n.itemTemplatesMoreActions(template.name),
            icon: Icon(Icons.more_vert, color: g.inkSoft),
            onSelected: (action) => _run(context, action),
            itemBuilder: (_) => [
              for (final (value, icon, label) in actions)
                PopupMenuItem(
                  value: value,
                  child: _MenuRow(
                    icon: icon,
                    label: label,
                    color: value == _TemplateAction.delete ? g.danger.fg : null,
                  ),
                ),
            ],
          );

    return HRow(
      leading: HThumb(
        icon: Icons.copy_all_rounded,
        hue: HoomiModule.templates.hue,
        size: 44,
      ),
      title: Text(template.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (line.isNotEmpty)
            Text(line, maxLines: 2, overflow: TextOverflow.ellipsis),
          Text(
            l10n.templatesUsageCount(template.usageCount),
            style: TextStyle(color: g.inkMuted),
          ),
          if (stacked && use != null)
            Padding(padding: const EdgeInsets.only(top: 8), child: use),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [if (!stacked && use != null) use, ?menu],
      ),
      onTap: () => context.push(Routes.templateDetail_(id: template.id)),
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
        const SizedBox(width: 8),
        Flexible(
          child: Text(label, style: TextStyle(color: color)),
        ),
      ],
    );
  }
}
