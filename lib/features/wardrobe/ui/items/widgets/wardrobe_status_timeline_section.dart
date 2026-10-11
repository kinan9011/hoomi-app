// Status/timeline section (task 4/8). `validNextStatuses` from the backend
// drives the only selectable options in the change-status dialog — never a
// hardcoded status list (see status_timeline.md).

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../models/wardrobe_core_models.dart';
import '../wardrobe_item_format.dart';

class WardrobeStatusTimelineSection extends StatelessWidget {
  const WardrobeStatusTimelineSection({
    super.key,
    required this.timeline,
    required this.canManage,
    required this.onChangeStatus,
  });

  final WardrobeTimeline? timeline;
  final bool canManage;
  final Future<bool> Function(String newStatus, String? reason) onChangeStatus;

  Future<void> _openChangeStatusDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final options = timeline?.validNextStatuses ?? const <String>[];
    if (options.isEmpty) return;

    final result = await showDialog<(String, String?)>(
      context: context,
      builder: (dialogContext) =>
          _ChangeStatusDialog(options: options, l10n: l10n),
    );
    if (result == null || !context.mounted) return;

    final ok = await onChangeStatus(result.$1, result.$2);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? l10n.wardrobeDetailStatusChangeSuccess
                : l10n.wardrobeDetailStatusChangeError,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final currentStatus = timeline?.currentStatus;
    final events = timeline?.events ?? const <WardrobeStatusEvent>[];
    final locale = Localizations.localeOf(context).toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (currentStatus != null)
              Chip(label: Text(formatWardrobeEnumValue(currentStatus))),
            const Spacer(),
            if (canManage && (timeline?.validNextStatuses.isNotEmpty ?? false))
              TextButton.icon(
                onPressed: () => _openChangeStatusDialog(context),
                icon: const Icon(Icons.sync_alt_outlined),
                label: Text(l10n.wardrobeDetailChangeStatusAction),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (events.isEmpty)
          Text(
            l10n.wardrobeDetailNoTimelineEvents,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          )
        else
          Column(
            children: [
              for (final event in events)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.xs,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.circle, size: 8, color: colors.accent),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              formatWardrobeEnumValue(event.status),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              DateFormat.yMMMd(
                                locale,
                              ).add_Hm().format(event.transitionedAt.toLocal()),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.inkSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

class _ChangeStatusDialog extends StatefulWidget {
  const _ChangeStatusDialog({required this.options, required this.l10n});

  final List<String> options;
  final AppLocalizations l10n;

  @override
  State<_ChangeStatusDialog> createState() => _ChangeStatusDialogState();
}

class _ChangeStatusDialogState extends State<_ChangeStatusDialog> {
  late String _selected;
  final _reasonController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selected = widget.options.first;
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return AlertDialog(
      title: Text(l10n.wardrobeDetailChangeStatusAction),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _selected,
            items: [
              for (final option in widget.options)
                DropdownMenuItem(
                  value: option,
                  child: Text(formatWardrobeEnumValue(option)),
                ),
            ],
            onChanged: (value) =>
                setState(() => _selected = value ?? _selected),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _reasonController,
            decoration: InputDecoration(
              labelText: l10n.wardrobeDetailLocationNote,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop((
            _selected,
            _reasonController.text.trim().isEmpty
                ? null
                : _reasonController.text.trim(),
          )),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
