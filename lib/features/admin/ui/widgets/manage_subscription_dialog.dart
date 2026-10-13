import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/user_subscriptions_controller.dart';
import '../../models/admin_models.dart';
import 'admin_feedback.dart';

/// Edits one user's tier, expiry and notes. Resolves true when saved.
Future<bool> showManageSubscriptionDialog(
  BuildContext context, {
  required UserSubscription user,
  required List<AdminSubscriptionTier> assignableTiers,
}) async {
  final saved = await showDialog<bool>(
    context: context,
    builder: (_) =>
        ManageSubscriptionDialog(user: user, assignableTiers: assignableTiers),
  );
  return saved ?? false;
}

class ManageSubscriptionDialog extends ConsumerStatefulWidget {
  const ManageSubscriptionDialog({
    super.key,
    required this.user,
    required this.assignableTiers,
  });

  final UserSubscription user;
  final List<AdminSubscriptionTier> assignableTiers;

  @override
  ConsumerState<ManageSubscriptionDialog> createState() =>
      _ManageSubscriptionDialogState();
}

class _ManageSubscriptionDialogState
    extends ConsumerState<ManageSubscriptionDialog> {
  late final AdminUserSubscriptionDetail? _sub = widget.user.subscription;
  late String? _tierId = widget.assignableTiers.any((t) => t.id == _sub?.tierId)
      ? _sub?.tierId
      : null;
  late DateTime? _expiresAt = _sub?.expiresAt?.toLocal();
  late final _notes = TextEditingController(text: _sub?.notes ?? '');
  bool _saving = false;

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  void _extend({int days = 0, int months = 0, int years = 0}) {
    final now = DateTime.now();
    final base = _expiresAt != null && _expiresAt!.isAfter(now)
        ? _expiresAt!
        : now;
    setState(
      () => _expiresAt = DateTime(
        base.year + years,
        base.month + months,
        base.day + days,
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expiresAt != null && _expiresAt!.isAfter(now)
          ? _expiresAt!
          : now.add(const Duration(days: 30)),
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 20),
    );
    if (picked != null && mounted) setState(() => _expiresAt = picked);
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final tierId = _tierId;
    if (tierId == null || _saving) return;
    if (_sub?.assignedBy == 'stripe') {
      final go = await confirmAdminAction(
        context,
        title: l10n.adminStripeManagedTitle,
        body: l10n.adminStripeManagedBody,
        confirmLabel: l10n.adminChangeAnyway,
      );
      if (!go || !mounted) return;
    }
    setState(() => _saving = true);
    final expires = _expiresAt;
    final ok = await ref
        .read(userSubscriptionsControllerProvider.notifier)
        .assignTier(
          widget.user.userId,
          tierId,
          // End of the chosen day, local time.
          expiresAt: expires == null
              ? null
              : DateTime(expires.year, expires.month, expires.day, 23, 59, 59),
          notes: _notes.text,
        );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) {
      Navigator.pop(context, true);
    } else {
      showAdminSnackBar(context, l10n.adminUserSubscriptionActionError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final user = widget.user;
    final name = user.userName.trim().isEmpty ? user.userEmail : user.userName;
    final expires = _expiresAt;
    final canClearExpiry = _sub?.expiresAt == null;

    return AlertDialog(
      title: Text(l10n.adminManageSubscription),
      scrollable: true,
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(name, style: theme.textTheme.titleSmall),
            if (name != user.userEmail)
              Text(
                user.userEmail,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<String>(
              initialValue: _tierId,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.adminAssignTier),
              items: [
                for (final tier in widget.assignableTiers)
                  DropdownMenuItem(
                    value: tier.id,
                    child: Text(tier.name, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: _saving
                  ? null
                  : (value) => setState(() => _tierId = value),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.adminNoExpiration),
              // The backend keeps an existing expiry when none is sent, so
              // it can't be removed from here.
              subtitle: canClearExpiry
                  ? null
                  : Text(l10n.adminNoExpirationUnsupported),
              value: expires == null,
              onChanged: _saving || !canClearExpiry
                  ? null
                  : (noExpiry) => setState(
                      () => _expiresAt = noExpiry
                          ? null
                          : DateTime.now().add(const Duration(days: 30)),
                    ),
            ),
            if (expires != null) ...[
              OutlinedButton.icon(
                onPressed: _saving ? null : _pickDate,
                icon: const Icon(Icons.event_outlined),
                label: Text(
                  '${l10n.adminExpiryDate}: '
                  '${DateFormat.yMMMd(l10n.localeName).format(expires)}',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                children: [
                  ActionChip(
                    label: Text(l10n.adminQuickAdd30Days),
                    onPressed: _saving ? null : () => _extend(days: 30),
                  ),
                  ActionChip(
                    label: Text(l10n.adminQuickAdd3Months),
                    onPressed: _saving ? null : () => _extend(months: 3),
                  ),
                  ActionChip(
                    label: Text(l10n.adminQuickAdd1Year),
                    onPressed: _saving ? null : () => _extend(years: 1),
                  ),
                ],
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _notes,
              enabled: !_saving,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.adminSubscriptionNotes,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _saving || _tierId == null ? null : _save,
          child: _saving
              ? const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.adminSaveChanges),
        ),
      ],
    );
  }
}
