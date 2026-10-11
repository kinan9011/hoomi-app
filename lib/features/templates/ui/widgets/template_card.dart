import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/routing/app_router.dart';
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
    // A queued offline save is announced by TemplatesScreen's listener.
    final queued =
        ref.read(templatesControllerProvider).mutationError
            is QueuedOfflineException;
    if (result == true && !queued) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.templatesUpdatedSnackbar),
        ),
      );
    }
  }

  Future<void> _showLocationPicker(BuildContext context, WidgetRef ref) async {
    await TemplateLocationPickerSheet.show(context, template.id);
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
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
            style: TextButton.styleFrom(foregroundColor: colors.danger),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Semantics(
      label: l10n.semanticsOpenTemplate,
      button: true,
      child: GestureDetector(
        onTap: () => context.push(Routes.templateDetail_(id: template.id)),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 48dp icon circle
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colors.accentSoft,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusFull,
                        ),
                      ),
                      child: Icon(
                        Icons.copy_all,
                        size: 24,
                        color: colors.accent,
                      ),
                    ),
                    const Spacer(),
                    // Popup menu — preserved unchanged
                    PopupMenuButton<_TemplateAction>(
                      icon: Icon(
                        Icons.more_vert,
                        size: 20,
                        color: colors.inkMuted,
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
                const SizedBox(height: HoomiSpacing.sm),
                // Template name
                Text(
                  template.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                // Meta: itemCount if available
                if (template.itemCount != null && template.itemCount! > 0) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    l10n.templatesItemCount(template.itemCount!),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: colors.inkMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
