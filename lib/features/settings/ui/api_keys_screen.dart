import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/api_keys_controller.dart';
import '../models/settings_models.dart';
import 'widgets/settings_choice_chips.dart';
import 'widgets/settings_error_text.dart';

class ApiKeysScreen extends ConsumerWidget {
  const ApiKeysScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(apiKeysControllerProvider);
    final notifier = ref.read(apiKeysControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    // A key can only grant what its creator holds; inventory read is the
    // least a useful key needs.
    // Revoking a key needs api_keys:create too (PUT/DELETE /api-keys).
    final canManage = user?.can('api_keys:create') ?? false;
    final canCreate = canManage && (user?.can('items:view') ?? false);

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.apiKeyScreenTitle)),
      floatingActionButton: canCreate
          ? FloatingActionButton.extended(
              label: Text(l10n.apiKeyCreate),
              icon: state.isSubmitting
                  ? const SizedBox.square(
                      dimension: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add),
              onPressed: state.isSubmitting
                  ? null
                  : () => _create(context, ref, user!),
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
              onRefresh: notifier.load,
              child: state.apiKeys.when(
                loading: () => const LoadingView(),
                error: (e, _) => ErrorView(
                  message: settingsErrorText(
                    l10n,
                    e,
                    fallback: l10n.apiKeyLoadError,
                  ),
                  onRetry: notifier.load,
                ),
                data: (keys) => keys.isEmpty
                    ? EmptyStateView(
                        icon: Icons.key_off_outlined,
                        title: l10n.apiKeyEmptyTitle,
                        subtitle: l10n.apiKeyEmptyBody,
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 96),
                        itemCount: keys.length,
                        itemBuilder: (context, i) => _ApiKeyTile(
                          apiKey: keys[i],
                          isDeleting: state.deletingId == keys[i].id,
                          onDelete: canManage
                              ? () => _confirmDelete(context, ref, keys[i])
                              : null,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _create(
    BuildContext context,
    WidgetRef ref,
    AuthUser user,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showModalBottomSheet<_KeyRequest>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _CreateKeySheet(user: user),
    );
    if (request == null || !context.mounted) return;

    final newKey = await ref
        .read(apiKeysControllerProvider.notifier)
        .createKey(
          request.name,
          permissions: request.permissions,
          expiresAt: request.expiresAt,
        );
    if (!context.mounted || newKey == null) return;
    final secret = newKey.value;
    if (secret == null || secret.isEmpty) return;

    // Shown once: the server never returns the secret again.
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.apiKeyCreatedTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.apiKeyCreatedBody),
            const SizedBox(height: HoomiSpacing.sm),
            Container(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              decoration: BoxDecoration(
                color: Theme.of(ctx).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: SelectableText(
                  secret,
                  style: Theme.of(
                    ctx,
                  ).textTheme.bodyMedium?.copyWith(fontFamily: 'monospace'),
                ),
              ),
            ),
          ],
        ),
        actions: [
          FilledButton.icon(
            icon: const Icon(Icons.copy_outlined),
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              await Clipboard.setData(ClipboardData(text: secret));
              if (ctx.mounted) Navigator.of(ctx).pop();
              messenger.showSnackBar(
                SnackBar(content: Text(l10n.apiKeyCopiedHint)),
              );
            },
            label: Text(l10n.apiKeyCopyAndClose),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    ApiKey key,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.key_off_outlined,
        title: l10n.apiKeyDeleteTitle,
        description: l10n.apiKeyDeleteBody,
        destructiveLabel: l10n.apiKeyDeleteConfirm,
        keepLabel: l10n.cancel,
        onConfirm: () =>
            ref.read(apiKeysControllerProvider.notifier).deleteKey(key.id),
      ),
    );
  }
}

class _KeyRequest {
  const _KeyRequest(this.name, this.permissions, this.expiresAt);
  final String name;
  final Map<String, String> permissions;
  final DateTime? expiresAt;
}

/// Name, module access and expiry for a new key. Only access levels the
/// user holds are offered (the backend refuses anything more).
class _CreateKeySheet extends StatefulWidget {
  const _CreateKeySheet({required this.user});

  final AuthUser user;

  @override
  State<_CreateKeySheet> createState() => _CreateKeySheetState();
}

class _CreateKeySheetState extends State<_CreateKeySheet> {
  static const _none = '';
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  String _inventory = 'read_only';
  String _notifications = _none;
  int _days = 0; // 0 = never

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  List<(String, String)> _levels(
    AppLocalizations l10n, {
    required String read,
    required String write,
    bool allowNone = false,
  }) => [
    if (allowNone) (_none, l10n.apiKeyAccessNone),
    if (widget.user.can(read)) ('read_only', l10n.apiKeyAccessRead),
    if (widget.user.can(read) && widget.user.can(write))
      ('read_write', l10n.apiKeyAccessReadWrite),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final notificationLevels = _levels(
      l10n,
      read: 'notifications:view',
      write: 'notifications:manage',
      allowNone: true,
    );

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.lg + MediaQuery.viewPaddingOf(context).bottom,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.apiKeyCreateTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _name,
                autofocus: true,
                maxLength: 64,
                decoration: InputDecoration(
                  labelText: l10n.apiKeyNameLabel,
                  hintText: l10n.apiKeyNameHint,
                ),
                textInputAction: TextInputAction.done,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.apiKeyNameRequired
                    : null,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.apiKeyAccessInventory,
                style: theme.textTheme.labelLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              SettingsChoiceChips<String>(
                options: _levels(l10n, read: 'items:view', write: 'items:edit'),
                selected: _inventory,
                onSelected: (v) => setState(() => _inventory = v),
              ),
              if (notificationLevels.length > 1) ...[
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.apiKeyAccessNotifications,
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                SettingsChoiceChips<String>(
                  options: notificationLevels,
                  selected: _notifications,
                  onSelected: (v) => setState(() => _notifications = v),
                ),
              ],
              const SizedBox(height: HoomiSpacing.md),
              Text(l10n.apiKeyExpiryLabel, style: theme.textTheme.labelLarge),
              const SizedBox(height: HoomiSpacing.sm),
              SettingsChoiceChips<int>(
                options: [
                  (0, l10n.apiKeyExpiryNever),
                  for (final d in const [30, 90, 365])
                    (d, l10n.inviteValidDays(d)),
                ],
                selected: _days,
                onSelected: (v) => setState(() => _days = v),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton(
                onPressed: () {
                  if (!(_formKey.currentState?.validate() ?? false)) return;
                  Navigator.of(context).pop(
                    _KeyRequest(
                      _name.text.trim(),
                      {
                        'inventory': _inventory,
                        if (_notifications != _none)
                          'notifications': _notifications,
                      },
                      _days == 0
                          ? null
                          : DateTime.now().add(Duration(days: _days)),
                    ),
                  );
                },
                child: Text(l10n.apiKeyCreate),
              ),
            ],
          ),
        ),
      ),
    );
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final format = DateFormat.yMMMd(l10n.localeName);
    final lastUsedText = apiKey.lastUsedAt != null
        ? l10n.apiKeyLastUsed(format.format(apiKey.lastUsedAt!.toLocal()))
        : l10n.apiKeyLastUsedNever;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return ListTile(
      leading: Icon(
        apiKey.isExpired ? Icons.key_off_outlined : Icons.key_outlined,
        color: apiKey.isExpired
            ? colorScheme.error
            : colorScheme.onSurfaceVariant,
      ),
      title: Text(apiKey.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (apiKey.keyPrefix.isNotEmpty)
            Text(
              '${apiKey.keyPrefix}…',
              textDirection: TextDirection.ltr,
              style: muted?.copyWith(fontFamily: 'monospace'),
            ),
          Text(
            l10n.apiKeyCreatedMetadata(
              format.format(apiKey.createdAt.toLocal()),
              lastUsedText,
            ),
            style: muted,
          ),
          if (apiKey.expiresAt != null)
            Text(
              apiKey.isExpired
                  ? l10n.apiKeyExpired
                  : l10n.shareExpiresOn(
                      format.format(apiKey.expiresAt!.toLocal()),
                    ),
              style: apiKey.isExpired
                  ? theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.error,
                    )
                  : muted,
            ),
        ],
      ),
      trailing: isDeleting
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : onDelete == null
          ? null
          : IconButton(
              icon: const Icon(Icons.delete_outline),
              color: colorScheme.error,
              onPressed: onDelete,
              tooltip: l10n.apiKeyDeleteTitle,
            ),
    );
  }
}
