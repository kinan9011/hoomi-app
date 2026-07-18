import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/notifiers_controller.dart';
import '../models/settings_models.dart';
import 'widgets/notifier_list_tile.dart';

class NotifiersScreen extends ConsumerWidget {
  const NotifiersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(notifiersControllerProvider);
    final controller = ref.read(notifiersControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.notifiersTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNotifierDialog(context, ref),
        tooltip: l10n.notifierCreate,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => controller.load(),
                child: state.notifiers.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, _) =>
                      Center(child: AuthErrorBanner(message: e.toString())),
                  data: (notifiers) {
                    if (notifiers.isEmpty) {
                      return _buildEmpty(context, theme, colorScheme);
                    }
                    return ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 80),
                      itemCount: notifiers.length,
                      itemBuilder: (_, i) => NotifierListTile(
                        notifier: notifiers[i],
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
      ),
    );
  }

  Widget _buildEmpty(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.webhook_outlined,
            size: 48,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.notifiersEmpty,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            l10n.notifiersEmptyHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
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
          nameCtrl.addListener(() => setStateLocal(() {}));
          urlCtrl.addListener(() => setStateLocal(() {}));
          tokenCtrl.addListener(() => setStateLocal(() {}));
          chatIdCtrl.addListener(() => setStateLocal(() {}));
          channelCtrl.addListener(() => setStateLocal(() {}));
          hostCtrl.addListener(() => setStateLocal(() {}));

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
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  // Type selector
                  DropdownButtonFormField<NotifierType>(
                    initialValue: selectedType,
                    decoration: const InputDecoration(labelText: 'Type'),
                    items: const [
                      DropdownMenuItem(
                        value: NotifierType.generic,
                        child: _TypeLabel(Icons.webhook_outlined, 'Generic'),
                      ),
                      DropdownMenuItem(
                        value: NotifierType.discord,
                        child: _TypeLabel(Icons.forum_outlined, 'Discord'),
                      ),
                      DropdownMenuItem(
                        value: NotifierType.slack,
                        child: _TypeLabel(Icons.tag_outlined, 'Slack'),
                      ),
                      DropdownMenuItem(
                        value: NotifierType.telegram,
                        child: _TypeLabel(Icons.telegram, 'Telegram'),
                      ),
                      DropdownMenuItem(
                        value: NotifierType.gotify,
                        child: _TypeLabel(
                          Icons.notifications_active_outlined,
                          'Gotify',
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
                      decoration: const InputDecoration(
                        labelText: 'Shoutrrr URL',
                        helperText:
                            'Format: generic://https://your-endpoint?template=...',
                        helperMaxLines: 2,
                      ),
                      keyboardType: TextInputType.url,
                    ),
                  ] else if (selectedType == NotifierType.discord) ...[
                    TextField(
                      controller: tokenCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Webhook Token',
                        helperText: 'From Discord webhook URL',
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextField(
                      controller: channelCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Channel ID',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ] else if (selectedType == NotifierType.slack) ...[
                    TextField(
                      controller: urlCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Slack Webhook URL',
                        helperText:
                            'Paste the full https://hooks.slack.com/... URL',
                        helperMaxLines: 2,
                      ),
                      keyboardType: TextInputType.url,
                    ),
                  ] else if (selectedType == NotifierType.telegram) ...[
                    TextField(
                      controller: tokenCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Bot Token',
                        helperText: 'From @BotFather',
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextField(
                      controller: chatIdCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Chat ID',
                        helperText: 'User, group, or @channel',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ] else if (selectedType == NotifierType.gotify) ...[
                    TextField(
                      controller: hostCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Host',
                        helperText: 'e.g. gotify.example.com',
                      ),
                      keyboardType: TextInputType.url,
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextField(
                      controller: tokenCtrl,
                      decoration: const InputDecoration(labelText: 'App Token'),
                    ),
                  ],
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.notifierIsActive),
                      Switch(
                        value: isActive,
                        onChanged: (v) => setStateLocal(() => isActive = v),
                      ),
                    ],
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
                            if (context.mounted) Navigator.pop(context);
                          },
                    child: isSubmitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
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
      children: [Icon(icon, size: 16), const SizedBox(width: 4), Text(label)],
    );
  }
}
