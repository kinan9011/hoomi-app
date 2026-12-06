import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/notifiers_controller.dart';
import '../../models/settings_models.dart';
import 'settings_error_text.dart';
import 'settings_row_icon.dart';

enum _NotifierAction { test, edit, delete }

/// One webhook notifier: name, service and state, an on/off switch and an
/// overflow menu. Before, a switch and two icon buttons squeezed the name
/// into a few letters per line on a phone.
class NotifierListTile extends ConsumerWidget {
  const NotifierListTile({
    super.key,
    required this.notifier,
    required this.onEdit,
    this.canManage = false,
  });

  final GroupNotifier notifier;
  final VoidCallback onEdit;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final state = ref.watch(notifiersControllerProvider);
    final controller = ref.read(notifiersControllerProvider.notifier);
    final busy =
        state.testingId == notifier.id || state.deletingId == notifier.id;

    return HRow(
      leading: SettingsRowIcon(_iconForUrl(notifier.url)),
      title: Text(notifier.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Wrap(
        spacing: 8,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(_serviceLabel(l10n, notifier.url)),
          HPill(
            label: notifier.isActive
                ? l10n.notifierIsActive
                : l10n.notifierIsInactive,
            tone: notifier.isActive ? HTone.ok : HTone.info,
          ),
        ],
      ),
      onTap: canManage ? onEdit : null,
      trailing: !canManage
          ? null
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                HToggle(
                  value: notifier.isActive,
                  semanticLabel: l10n.notifierIsActive,
                  onChanged: (v) => controller.toggleActive(notifier.id, v),
                ),
                if (busy)
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox.square(
                      dimension: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                else
                  PopupMenuButton<_NotifierAction>(
                    tooltip: l10n.settingsActionsFor(notifier.name),
                    icon: Icon(Icons.more_horiz_rounded, color: g.inkMuted),
                    onSelected: (action) => switch (action) {
                      _NotifierAction.test => _test(context, ref),
                      _NotifierAction.edit => onEdit(),
                      _NotifierAction.delete => _confirmDelete(context, ref),
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(
                        value: _NotifierAction.test,
                        child: ListTile(
                          leading: const Icon(Icons.send_outlined),
                          title: Text(l10n.notifierTestAction),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                      PopupMenuItem(
                        value: _NotifierAction.edit,
                        child: ListTile(
                          leading: const Icon(Icons.edit_outlined),
                          title: Text(l10n.notifierEditTitle),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                      PopupMenuItem(
                        value: _NotifierAction.delete,
                        child: ListTile(
                          leading: Icon(
                            Icons.delete_outline,
                            color: g.danger.fg,
                          ),
                          title: Text(
                            l10n.notifierDelete,
                            style: TextStyle(color: g.danger.fg),
                          ),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
    );
  }

  Future<void> _test(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(notifiersControllerProvider.notifier)
        .testNotifier(notifier.id);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? l10n.notifierTestSuccess
              : settingsErrorText(
                  l10n,
                  ref.read(notifiersControllerProvider).sectionError,
                  fallback: l10n.notifierTestFailed,
                ),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    await ConfirmDeleteSheet.show(
      context,
      icon: Icons.webhook_outlined,
      title: l10n.notifierDeleteTitle(notifier.name),
      description: l10n.notifierDeleteBody,
      destructiveLabel: l10n.notifierDelete,
      keepLabel: l10n.cancel,
      onConfirm: () => ref
          .read(notifiersControllerProvider.notifier)
          .deleteNotifier(notifier.id),
    );
  }
}

IconData _iconForUrl(String url) {
  if (url.startsWith('telegram://')) return Icons.telegram;
  if (url.startsWith('discord://')) return Icons.forum_outlined;
  if (url.startsWith('slack://') || url.contains('hooks.slack.com')) {
    return Icons.tag_outlined;
  }
  if (url.startsWith('gotify://')) return Icons.notifications_active_outlined;
  return Icons.webhook_outlined;
}

/// Service name; the URL itself can hold a token, so it is never shown.
String _serviceLabel(AppLocalizations l10n, String url) {
  if (url.startsWith('telegram://')) return l10n.notifierTypeTelegram;
  if (url.startsWith('discord://')) return l10n.notifierTypeDiscord;
  if (url.startsWith('slack://') || url.contains('hooks.slack.com')) {
    return l10n.notifierTypeSlack;
  }
  if (url.startsWith('gotify://')) return l10n.notifierTypeGotify;
  return l10n.notifierTypeGeneric;
}
