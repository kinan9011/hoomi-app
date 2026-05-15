import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../data/templates_controller.dart';
import 'template_form_sheet.dart';
import 'template_location_picker_sheet.dart';

enum _TemplateAction { edit, duplicate, createItem, delete }

class TemplateCard extends ConsumerWidget {
  const TemplateCard({super.key, required this.template});

  final ItemTemplateSummary template;

  Future<void> _showEditSheet(BuildContext context, WidgetRef ref) async {
    final result = await TemplateFormSheet.show(context, template: template);
    if (!context.mounted) return;
    if (result == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.templatesUpdatedSnackbar)),
      );
    }
  }

  Future<void> _showLocationPicker(BuildContext context, WidgetRef ref) async {
    await TemplateLocationPickerSheet.show(context, template.id);
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.templatesDeleteConfirmTitle),
        content: Text(l10n.templatesDeleteConfirmBody(template.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.templatesDeleteConfirmCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: colors.danger,
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              ref
                  .read(templatesControllerProvider.notifier)
                  .deleteTemplate(template.id);
            },
            child: Text(l10n.templatesDeleteConfirmAction),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;

    return GestureDetector(
      onTap: () => _showEditSheet(context, ref),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          side: BorderSide(color: colors.outlineVariant),
        ),
        elevation: 0,
        color: colors.surfaceVariant,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 32),
                  Icon(
                    Icons.copy_all_outlined,
                    size: 40,
                    color: colors.onSurfaceVariant,
                  ),
                  PopupMenuButton<_TemplateAction>(
                    icon: Icon(
                      Icons.more_vert,
                      size: 20,
                      color: colors.onSurfaceVariant,
                    ),
                    onSelected: (action) {
                      switch (action) {
                        case _TemplateAction.edit:
                          _showEditSheet(context, ref);
                        case _TemplateAction.duplicate:
                          ref
                              .read(templatesControllerProvider.notifier)
                              .duplicateTemplate(template.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.templatesDuplicatedSnackbar),
                            ),
                          );
                        case _TemplateAction.createItem:
                          _showLocationPicker(context, ref);
                        case _TemplateAction.delete:
                          _confirmDelete(context, ref);
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem<_TemplateAction>(
                        value: _TemplateAction.edit,
                        child: Row(
                          children: [
                            const Icon(Icons.edit_outlined, size: 18),
                            const SizedBox(width: 8),
                            Text(l10n.templatesEditAction),
                          ],
                        ),
                      ),
                      PopupMenuItem<_TemplateAction>(
                        value: _TemplateAction.duplicate,
                        child: Row(
                          children: [
                            const Icon(Icons.content_copy_outlined, size: 18),
                            const SizedBox(width: 8),
                            Text(l10n.templatesDuplicateAction),
                          ],
                        ),
                      ),
                      PopupMenuItem<_TemplateAction>(
                        value: _TemplateAction.createItem,
                        child: Row(
                          children: [
                            const Icon(Icons.add_box_outlined, size: 18),
                            const SizedBox(width: 8),
                            Text(l10n.templatesCreateItemAction),
                          ],
                        ),
                      ),
                      PopupMenuItem<_TemplateAction>(
                        value: _TemplateAction.delete,
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete_outlined,
                              size: 18,
                              color: colors.danger,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.templatesDeleteAction,
                              style: TextStyle(color: colors.danger),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                template.name,
                style: theme.textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              if (template.itemCount != null && template.itemCount! > 0)
                _ItemCountBadge(
                  count: template.itemCount!,
                  colors: colors,
                  theme: theme,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemCountBadge extends StatelessWidget {
  const _ItemCountBadge({
    required this.count,
    required this.colors,
    required this.theme,
  });

  final int count;
  final HoomiColors colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Text(
        l10n.templatesItemCount(count),
        style: theme.textTheme.bodySmall?.copyWith(
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
