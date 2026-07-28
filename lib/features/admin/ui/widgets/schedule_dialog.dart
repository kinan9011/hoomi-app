import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/backup_controller.dart';
import '../../models/admin_models.dart';

class ScheduleDialog extends ConsumerStatefulWidget {
  const ScheduleDialog({super.key, this.existing});

  final BackupSchedule? existing;

  @override
  ConsumerState<ScheduleDialog> createState() => _ScheduleDialogState();
}

class _ScheduleDialogState extends ConsumerState<ScheduleDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _labelCtrl;
  late final TextEditingController _cronCtrl;

  @override
  void initState() {
    super.initState();
    _labelCtrl = TextEditingController(text: widget.existing?.label ?? '');
    _cronCtrl = TextEditingController(text: widget.existing?.cron ?? '');
  }

  @override
  void dispose() {
    _labelCtrl.dispose();
    _cronCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;

    final input = BackupScheduleInput(
      label: _labelCtrl.text.trim(),
      cron: _cronCtrl.text.trim(),
    );

    final notifier = ref.read(backupControllerProvider.notifier);
    if (widget.existing != null) {
      await notifier.updateSchedule(widget.existing!.id, input);
    } else {
      await notifier.createSchedule(input);
    }

    if (!mounted) return;
    final error = ref.read(backupControllerProvider).sectionError;
    if (error == null && context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(backupControllerProvider);
    final isSubmitting = state.isSubmitting;
    final isEdit = widget.existing != null;

    return AlertDialog(
      title: Text(
        isEdit ? l10n.adminBackupEditSchedule : l10n.adminBackupAddSchedule,
      ),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width - 48 < 480
              ? MediaQuery.sizeOf(context).width - 48
              : 480,
        ),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _labelCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.adminBackupScheduleLabel,
                  ),
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.requiredFieldError
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _cronCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.adminBackupCronExpression,
                    hintText: l10n.adminBackupCronHint,
                  ),
                  textInputAction: TextInputAction.done,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.requiredFieldError
                      : null,
                  onFieldSubmitted: (_) {
                    if (!isSubmitting) _save();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: isSubmitting ? null : () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: isSubmitting ? null : _save,
          child: isSubmitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.adminSave),
        ),
      ],
    );
  }
}
