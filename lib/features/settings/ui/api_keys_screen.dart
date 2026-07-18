import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../controllers/api_keys_controller.dart';
import '../models/settings_models.dart';

class ApiKeysScreen extends ConsumerStatefulWidget {
  const ApiKeysScreen({super.key});

  @override
  ConsumerState<ApiKeysScreen> createState() => _ApiKeysScreenState();
}

class _ApiKeysScreenState extends ConsumerState<ApiKeysScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(apiKeysControllerProvider);
    final user = ref.watch(authControllerProvider).user;
    final canWrite = user?.can('api-keys:write') ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.apiKeyScreenTitle)),
      floatingActionButton: canWrite
          ? FloatingActionButton.extended(
              label: Text(l10n.apiKeyCreate),
              icon: state.isSubmitting
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add),
              onPressed: state.isSubmitting
                  ? null
                  : () => _showCreateDialog(context),
            )
          : null,
      body: SafeArea(
        child: state.apiKeys.when(
          loading: () =>
              const Center(child: CircularProgressIndicator.adaptive()),
          error: (e, _) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.apiKeyLoadError),
                TextButton(
                  onPressed: () =>
                      ref.read(apiKeysControllerProvider.notifier).load(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
          data: (keys) => keys.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.lg),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.key_off_outlined, size: 48),
                        const SizedBox(height: HoomiSpacing.md),
                        Text(
                          l10n.apiKeyEmptyTitle,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          l10n.apiKeyEmptyBody,
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: keys.length,
                  itemBuilder: (context, i) => _ApiKeyTile(
                    apiKey: keys[i],
                    isDeleting: state.deletingId == keys[i].id,
                    onDelete: canWrite
                        ? () => _confirmDelete(context, keys[i])
                        : null,
                  ),
                ),
        ),
      ),
    );
  }

  Future<void> _showCreateDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final nameController = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.apiKeyCreateTitle),
        content: TextField(
          controller: nameController,
          decoration: InputDecoration(
            labelText: l10n.apiKeyNameLabel,
            hintText: l10n.apiKeyNameHint,
          ),
          autofocus: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => Navigator.of(ctx).pop(true),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.apiKeyCreate),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    final name = nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.apiKeyNameRequired)));
      return;
    }

    final newKey = await ref
        .read(apiKeysControllerProvider.notifier)
        .createKey(name);

    if (!mounted) return;

    if (newKey == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.apiKeyCreateError)));
      return;
    }

    if (newKey.value == null) return;

    // Show key value ONCE -- barrierDismissible: false
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.apiKeyCreatedTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.apiKeyCreatedBody),
            const SizedBox(height: HoomiSpacing.sm),
            Container(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              decoration: BoxDecoration(
                color: Theme.of(ctx).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: SelectableText(
                newKey.value!,
                style: Theme.of(
                  ctx,
                ).textTheme.bodyMedium?.copyWith(fontFamily: 'monospace'),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: newKey.value!));
              Navigator.of(ctx).pop();
              if (mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(l10n.apiKeyCopiedHint)));
              }
            },
            child: Text(l10n.apiKeyCopyAndClose),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, ApiKey key) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.apiKeyDeleteTitle),
        content: Text(l10n.apiKeyDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: Text(l10n.apiKeyDeleteConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await ref.read(apiKeysControllerProvider.notifier).deleteKey(key.id);
    } catch (e) {
      printLog('[ApiKeysScreen] _confirmDelete: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.apiKeyDeleteError)));
      }
    }
  }
}

class _ApiKeyTile extends StatelessWidget {
  const _ApiKeyTile({
    required this.apiKey,
    required this.isDeleting,
    required this.onDelete,
  });

  final ApiKey apiKey;
  final bool isDeleting;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final lastUsedText = apiKey.lastUsedAt != null
        ? l10n.apiKeyLastUsed(_formatDate(apiKey.lastUsedAt!))
        : l10n.apiKeyLastUsedNever;

    return ListTile(
      leading: Icon(Icons.key_outlined, color: colorScheme.onSurfaceVariant),
      title: Text(apiKey.name, style: textTheme.bodyLarge),
      subtitle: Text(
        'Created ${_formatDate(apiKey.createdAt)} · $lastUsedText',
        style: textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: isDeleting
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : IconButton(
              icon: const Icon(Icons.delete_outline),
              color: colorScheme.error,
              onPressed: onDelete,
              tooltip: l10n.apiKeyDeleteTitle,
            ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
