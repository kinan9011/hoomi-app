import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../data/templates_providers.dart';
import '../../data/templates_repository.dart';
import 'template_create_item_sheet.dart';
import 'template_form_sheet.dart';

// Template actions shared by the list card and the detail screen. Each
// captures the container/messenger before awaiting, because the card that
// started it may be rebuilt away meanwhile.

/// Loads the full template (the list only has summaries), then runs [open].
Future<void> _withTemplate(
  BuildContext context,
  String id,
  Future<void> Function(ItemTemplateOut template) open,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context)!;
  final repo = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(templatesRepositoryProvider);
  final ItemTemplateOut template;
  try {
    template = await repo.fetchTemplate(id);
  } catch (_) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.itemTemplatesDetailLoadError)),
    );
    return;
  }
  if (!context.mounted) return;
  await open(template);
}

Future<void> editTemplateById(BuildContext context, String id) => _withTemplate(
  context,
  id,
  (t) => TemplateFormSheet.show(context, template: t),
);

Future<void> createItemFromTemplateById(BuildContext context, String id) =>
    _withTemplate(context, id, (t) => TemplateCreateItemSheet.show(context, t));

Future<void> duplicateTemplateWithFeedback(
  BuildContext context, {
  required String id,
  required String name,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context)!;
  final container = ProviderScope.containerOf(context, listen: false);
  try {
    await container
        .read(templatesRepositoryProvider)
        .duplicateTemplate(id, name: l10n.templatesCopyName(name));
  } catch (_) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.templatesDuplicateError)),
    );
    return;
  }
  refreshTemplateViews(container);
  messenger.showSnackBar(
    SnackBar(content: Text(l10n.templatesDuplicatedSnackbar)),
  );
}

/// Asks, deletes and reports. Returns whether the template is gone (or its
/// delete is queued offline).
Future<bool> deleteTemplateWithConfirm(
  BuildContext context, {
  required String id,
  required String name,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context)!;
  final container = ProviderScope.containerOf(context, listen: false);
  final danger =
      Theme.of(context).extension<HoomiColors>()?.danger ??
      Theme.of(context).colorScheme.error;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.templatesDeleteConfirmTitle),
      content: Text(l10n.templatesDeleteConfirmBody(name)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(l10n.templatesDeleteConfirmCancel),
        ),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: danger),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(l10n.templatesDeleteConfirmAction),
        ),
      ],
    ),
  );
  if (confirmed != true) return false;

  String message;
  try {
    await container.read(templatesRepositoryProvider).deleteTemplate(id);
    message = l10n.templatesDeletedSnackbar;
  } on QueuedOfflineException {
    message = l10n.savedOfflineWillSync;
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.templatesDeleteError)));
    return false;
  }
  // Only the list: refetching the deleted detail would flash "not found".
  refreshTemplateViews(container);
  messenger.showSnackBar(SnackBar(content: Text(message)));
  return true;
}
