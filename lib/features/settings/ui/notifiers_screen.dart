import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/notifiers_controller.dart';
import '../models/settings_models.dart';
import 'widgets/notifier_list_tile.dart';
import 'widgets/settings_error_text.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class NotifiersScreen extends ConsumerWidget {
  const NotifiersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(notifiersControllerProvider);
    final controller = ref.read(notifiersControllerProvider.notifier);
    final canManage =
        ref.watch(authControllerProvider).user?.can('notifications:manage') ??
        false;

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.notifiersTitle)),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              onPressed: () => _showNotifierDialog(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.notifierCreate),
            )
          : null,
      body: Column(
        children: [
          if (state.sectionError != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                0,
              ),
              child: AuthErrorBanner(
                message: settingsErrorText(l10n, state.sectionError),
              ),
            ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.load,
              child: state.notifiers.when(
                loading: () => const LoadingView(),
                error: (error, _) => ErrorView(
                  message: settingsErrorText(
                    l10n,
                    error,
                    fallback: l10n.notifiersLoadError,
                  ),
                  onRetry: controller.load,
                ),
                data: (notifiers) {
                  if (notifiers.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.webhook_outlined,
                      title: l10n.notifiersEmpty,
                      subtitle: canManage ? l10n.notifiersEmptyHint : null,
                    );
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 96),
                    itemCount: notifiers.length,
                    itemBuilder: (_, i) => NotifierListTile(
                      notifier: notifiers[i],
                      canManage: canManage,
                      onEdit: () => _showNotifierDialog(
                        context,
                        ref,
                        existing: notifiers[i],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showNotifierDialog(
    BuildContext context,
    WidgetRef ref, {
    GroupNotifier? existing,
  }) {
    final l10n = AppLocalizations.of(context)!;

    // Infer type from existing URL.
    final existingType = existing != null
        ? _inferType(existing.url)
        : NotifierType.generic;

    // Seed controllers based on inferred type.
    String existingToken = '';
    String existingChatId = '';
    String existingChannel = '';
    String existingHost = '';
    String existingUrl = '';

    if (existing != null) {
      switch (existingType) {
        case NotifierType.telegram:
          // telegram://TOKEN@telegram/?chats=CHAT_ID
          final uri = Uri.tryParse(existing.url);
          existingToken = uri?.userInfo ?? '';
          existingChatId = uri?.queryParameters['chats'] ?? '';
        case NotifierType.discord:
          // discord://TOKEN@CHANNEL_ID
          final uri = Uri.tryParse(existing.url);
          existingToken = uri?.userInfo ?? '';
          existingChannel = uri?.host ?? '';
        case NotifierType.gotify:
          // gotify://TOKEN@HOST
          final uri = Uri.tryParse(existing.url);
          existingToken = uri?.userInfo ?? '';
          existingHost = uri?.host ?? '';
        case NotifierType.generic:
        case NotifierType.slack:
          existingUrl = existing.url;
      }
    }

    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final urlCtrl = TextEditingController(text: existingUrl);
    final tokenCtrl = TextEditingController(text: existingToken);
    final chatIdCtrl = TextEditingController(text: existingChatId);
    final channelCtrl = TextEditingController(text: existingChannel);
    final hostCtrl = TextEditingController(text: existingHost);
    bool isActive = existing?.isActive ?? true;
    var selectedType = existingType;

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateLocal) {
          bool isEmpty() {
            if (nameCtrl.text.trim().isEmpty) return true;
            return switch (selectedType) {
              NotifierType.generic => urlCtrl.text.trim().isEmpty,
              NotifierType.discord =>
                tokenCtrl.text.trim().isEmpty ||
                    channelCtrl.text.trim().isEmpty,
              NotifierType.slack => urlCtrl.text.trim().isEmpty,
              NotifierType.telegram =>
                tokenCtrl.text.trim().isEmpty || chatIdCtrl.text.trim().isEmpty,
              NotifierType.gotify =>
                hostCtrl.text.trim().isEmpty || tokenCtrl.text.trim().isEmpty,
            };
          }

          String buildUrl() {
            return switch (selectedType) {
              NotifierType.generic => urlCtrl.text.trim(),
              NotifierType.discord =>
                'discord://${tokenCtrl.text.trim()}@${channelCtrl.text.trim()}',
              NotifierType.slack => urlCtrl.text.trim(),
              NotifierType.telegram =>
                'telegram://${tokenCtrl.text.trim()}@telegram/?chats=${chatIdCtrl.text.trim()}',
              NotifierType.gotify =>
                'gotify://${tokenCtrl.text.trim()}@${hostCtrl.text.trim()}',
            };
          }

          return AlertDialog(
            title: Text(
              existing == null
                  ? l10n.notifierCreateTitle
                  : l10n.notifierEditTitle,
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: InputDecoration(labelText: l10n.notifierName),
                    onChanged: (_) => setStateLocal(() {}),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  // Type selector
                  DropdownButtonFormField<NotifierType>(
                    initialValue: selectedType,
                    decoration: InputDecoration(labelText: l10n.notifierType),
                    items: [
                      DropdownMenuItem(
                        value: NotifierType.generic,
                        child: _TypeLabel(
                          Icons.webhook_outlined,
                          l10n.notifierTypeGeneric,
                        ),
                      ),
                      DropdownMenuItem(
                        value: NotifierType.discord,
                        child: _TypeLabel(
                          Icons.forum_outlined,
                          l10n.notifierTypeDiscord,
                        ),
                      ),
                      DropdownMenuItem(
                        value: NotifierType.slack,
                        child: _TypeLabel(
                          Icons.tag_outlined,
                          l10n.notifierTypeSlack,
                        ),
                      ),
                      DropdownMenuItem(
                        value: NotifierType.telegram,
                        child: _TypeLabel(
                          Icons.telegram,
                          l10n.notifierTypeTelegram,
                        ),
                      ),
                      DropdownMenuItem(
                        value: NotifierType.gotify,
                        child: _TypeLabel(
                          Icons.notifications_active_outlined,
                          l10n.notifierTypeGotify,
                        ),
                      ),
                    ],
                    onChanged: (t) {
                      if (t == null) return;
                      setStateLocal(() {
                        selectedType = t;
                        // Clear type-specific fields on type switch.
                        urlCtrl.clear();
                        tokenCtrl.clear();
                        chatIdCtrl.clear();
                        channelCtrl.clear();
                        hostCtrl.clear();
                      });
                    },
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  // Per-type fields
                  if (selectedType == NotifierType.generic) ...[
                    TextField(
                      controller: urlCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.notifierUrl,
                        helperText: l10n.notifierGenericUrlHelp,
                        helperMaxLines: 2,
                      ),
                      keyboardType: TextInputType.url,
                      onChanged: (_) => setStateLocal(() {}),
                    ),
                  ] else if (selectedType == NotifierType.discord) ...[
                    TextField(
                      controller: tokenCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.notifierWebhookToken,
                        helperText: l10n.notifierDiscordTokenHelp,
                      ),
                      onChanged: (_) => setStateLocal(() {}),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextField(
                      controller: channelCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.notifierChannelId,
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setStateLocal(() {}),
                    ),
                  ] else if (selectedType == NotifierType.slack) ...[
                    TextField(
                      controller: urlCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.notifierSlackWebhookUrl,
                        helperText: l10n.notifierSlackWebhookHelp,
                        helperMaxLines: 2,
                      ),
                      keyboardType: TextInputType.url,
                      onChanged: (_) => setStateLocal(() {}),
                    ),
                  ] else if (selectedType == NotifierType.telegram) ...[
                    TextField(
                      controller: tokenCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.notifierBotToken,
                        helperText: l10n.notifierTelegramTokenHelp,
                      ),
                      onChanged: (_) => setStateLocal(() {}),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextField(
                      controller: chatIdCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.notifierChatId,
                        helperText: l10n.notifierChatIdHelp,
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setStateLocal(() {}),
                    ),
                  ] else if (selectedType == NotifierType.gotify) ...[
                    TextField(
                      controller: hostCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.notifierHost,
                        helperText: l10n.notifierHostHelp,
                      ),
                      keyboardType: TextInputType.url,
                      onChanged: (_) => setStateLocal(() {}),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextField(
                      controller: tokenCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.notifierAppToken,
                      ),
                      onChanged: (_) => setStateLocal(() {}),
                    ),
                  ],
                  const SizedBox(height: HoomiSpacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.notifierIsActive),
                    value: isActive,
                    onChanged: (v) => setStateLocal(() => isActive = v),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.cancel),
              ),
              Consumer(
                builder: (context, ref, _) {
                  final isSubmitting = ref
                      .watch(notifiersControllerProvider)
                      .isSubmitting;
                  return FilledButton(
                    onPressed: isSubmitting || isEmpty()
                        ? null
                        : () async {
                            final url = buildUrl();
                            if (existing == null) {
                              await ref
                                  .read(notifiersControllerProvider.notifier)
                                  .createNotifier(
                                    nameCtrl.text.trim(),
                                    url,
                                    isActive,
                                  );
                            } else {
                              await ref
                                  .read(notifiersControllerProvider.notifier)
                                  .updateNotifier(
                                    existing.id,
                                    name: nameCtrl.text.trim(),
                                    url: url,
                                    isActive: isActive,
                                  );
                            }
                            if (!context.mounted) return;
                            final error = ref
                                .read(notifiersControllerProvider)
                                .sectionError;
                            if (error == null) {
                              Navigator.pop(context);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(settingsErrorText(l10n, error)),
                                ),
                              );
                            }
                          },
                    child: isSubmitting
                        ? const SizedBox.square(
                            dimension: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            existing == null
                                ? l10n.notifierCreate
                                : l10n.notifierSave,
                          ),
                  );
                },
              ),
            ],
          );
        },
      ),
    ).then((_) {
      nameCtrl.dispose();
      urlCtrl.dispose();
      tokenCtrl.dispose();
      chatIdCtrl.dispose();
      channelCtrl.dispose();
      hostCtrl.dispose();
    });
  }
}

/// Infer [NotifierType] from a shoutrrr URL scheme prefix.
NotifierType _inferType(String url) {
  if (url.startsWith('telegram://')) return NotifierType.telegram;
  if (url.startsWith('discord://')) return NotifierType.discord;
  if (url.startsWith('slack://')) return NotifierType.slack;
  if (url.startsWith('gotify://')) return NotifierType.gotify;
  return NotifierType.generic;
}

/// Small icon + label row used inside [DropdownMenuItem] for type selection.
class _TypeLabel extends StatelessWidget {
  const _TypeLabel(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
