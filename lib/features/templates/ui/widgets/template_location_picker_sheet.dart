import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../data/templates_controller.dart';

class TemplateLocationPickerSheet extends ConsumerStatefulWidget {
  const TemplateLocationPickerSheet({
    super.key,
    required this.templateId,
  });

  final String templateId;

  /// Shows the location picker sheet for creating an item from a template.
  static Future<void> show(BuildContext context, String templateId) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => TemplateLocationPickerSheet(templateId: templateId),
    );
  }

  @override
  ConsumerState<TemplateLocationPickerSheet> createState() =>
      _TemplateLocationPickerSheetState();
}

class _TemplateLocationPickerSheetState
    extends ConsumerState<TemplateLocationPickerSheet> {
  bool _isSubmitting = false;

  Future<void> _createItem(BuildContext context, String? locationId) async {
    // T-18-09 mitigation: guard prevents double-tap race.
    if (_isSubmitting) return;

    setState(() => _isSubmitting = true);

    final item = await ref
        .read(templatesControllerProvider.notifier)
        .createItemFromTemplate(widget.templateId, locationId);

    if (!context.mounted) return;

    setState(() => _isSubmitting = false);

    if (item != null) {
      final l10n = AppLocalizations.of(context)!;
      Navigator.of(context).pop();
      if (!context.mounted) return;
      context.push(Routes.itemsDetail_(id: item.id));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.templatesItemCreatedSnackbar)),
      );
    }
    // On failure: mutationError is set on controller state; TemplatesScreen's
    // ref.listenManual listener shows the snackbar automatically. Sheet stays
    // open so the user can retry.
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.templatesLocationPickerTitle,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.templatesLocationPickerBody,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          LocationSingleSelectPicker(
            initialSelectedId: null,
            onApply: _isSubmitting
                ? (_) {}
                : (locationId) => _createItem(context, locationId),
            title: l10n.templatesLocationPickerTitle,
            applyLabel: l10n.templatesCreateItemAction,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          OutlinedButton(
            onPressed:
                _isSubmitting ? null : () => _createItem(context, null),
            child: Text(l10n.templatesLocationPickerSkip),
          ),
        ],
      ),
    );
  }
}
